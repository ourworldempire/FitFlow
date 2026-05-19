import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../../data/models/workout_session_model.dart';
import '../../domain/entities/exercise.dart';
import '../../services/aria_message_bank.dart';
import '../../services/exercise_config_loader.dart';
import '../../services/ghost_keyframe_service.dart';
import '../../services/pose_analysis_service.dart';
import '../../services/tflite_model_service.dart';
import '../../services/tts_service.dart';
import 'ai_trainer_state.dart';
import 'app_providers.dart';

final exercisesProvider = FutureProvider<List<Exercise>>(
    (_) => ExerciseConfigLoader.loadAll());

final ttsServiceProvider = Provider<TtsService>((_) {
  final svc = TtsService();
  svc.init();
  return svc;
});

final aiTrainerProvider =
    StateNotifierProvider<AiTrainerNotifier, AiTrainerState>((ref) {
  return AiTrainerNotifier(ref.read(ttsServiceProvider), ref);
});

class AiTrainerNotifier extends StateNotifier<AiTrainerState> {
  final TtsService _tts;
  final Ref _ref;
  PoseAnalysisService? _poseService;
  final TFLiteModelService _tfliteService = TFLiteModelService();
  Timer? _timer;
  int _lastRepCount = 0;
  DateTime? _sessionStartTime;
  String? _lastVoice;
  DateTime? _lastVoiceTime;
  double _bestRepFormScore = 0;
  Map<int, List<double>>? _candidateKeyframe;
  // Per-joint accuracy accumulator: joint name → list of accuracy samples (0..1)
  final Map<String, List<double>> _jointAccumulator = {};

  static const Set<String> _kYogaCatchAlls = {
    'backbend', 'inversion', 'twisted_pose', 'rest_pose', 'seated_fold',
  };

  AiTrainerNotifier(this._tts, this._ref) : super(const AiTrainerState()) {
    _tfliteService.loadModel().ignore();
  }

  void selectExercise(Exercise exercise) {
    _poseService = PoseAnalysisService(exercise: exercise);
    final prefs = _ref.read(sharedPrefsProvider);
    final kf = GhostKeyframeService.load(prefs, exercise.id);
    state = state.copyWith(selectedExercise: exercise, ghostKeyframe: kf);
  }

  void startSession() {
    _poseService?.reset();
    _tfliteService.reset();
    _lastRepCount = 0;
    _bestRepFormScore = 0;
    _candidateKeyframe = null;
    _jointAccumulator.clear();
    _lastVoice = null;
    _lastVoiceTime = null;
    _sessionStartTime = DateTime.now();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      state = state.copyWith(
          elapsed: state.elapsed + const Duration(seconds: 1));
    });
    state = state.copyWith(
      status: SessionStatus.active,
      elapsed: Duration.zero,
      formScoreLog: [],
      useRuleBasedFallback: false,
    );
    _tts.speak(AriaMessageBank.sessionStart());
  }

  void processPose(Pose pose, Size imageSize) {
    if (state.status != SessionStatus.active || _poseService == null) { return; }

    final result = _poseService!.analyze(pose);
    final exercise = state.selectedExercise;

    if (result.repCount > _lastRepCount) {
      _lastRepCount = result.repCount;
      HapticFeedback.lightImpact();
      _tts.speak(AriaMessageBank.rep());
      if (result.formScore > _bestRepFormScore && imageSize != Size.zero) {
        _bestRepFormScore = result.formScore;
        _candidateKeyframe = _normalizeKeyframe(pose, imageSize);
      }
    } else if (result.voiceFeedback != null) {
      _maybeSpeak(result.voiceFeedback!);
    }

    // Accumulate per-joint accuracy for heatmap
    if (exercise != null) {
      for (final entry in result.jointAngles.entries) {
        final range = exercise.targetAngles[entry.key];
        if (range == null) { continue; }
        final accuracy = _jointAccuracy(entry.value, range);
        _jointAccumulator.putIfAbsent(entry.key, () => []).add(accuracy);
      }
    }

    final log = List<double>.from(state.formScoreLog)..add(result.formScore);
    if (log.length > 300) { log.removeAt(0); }
    state = state.copyWith(lastResult: result, formScoreLog: log);

    _checkYogaFallback(pose);
  }

  void _checkYogaFallback(Pose pose) {
    if (state.useRuleBasedFallback) return;
    if (!_kYogaCatchAlls.contains(state.selectedExercise?.id)) return;
    _tfliteService
        .runInference(pose.landmarks.values.toList())
        .then((out) {
          if (!mounted) return;
          if (out.confidence < 0.75) {
            state = state.copyWith(useRuleBasedFallback: true);
          }
        });
  }

  SessionSummaryData endSession() {
    _timer?.cancel();
    _tts.speak(AriaMessageBank.sessionEnd());
    HapticFeedback.mediumImpact();

    final now = DateTime.now();
    final summary = SessionSummaryData(
      exerciseName: state.selectedExercise?.name ?? '',
      formScore: state.avgFormScore,
      repCount: state.lastResult?.repCount ?? 0,
      durationSeconds: state.elapsed.inSeconds,
      jointAngles: state.lastResult?.jointAngles ?? {},
    );

    _persistSession(now, summary);
    _persistGhostKeyframe();

    state = state.copyWith(
      status: SessionStatus.ended,
      ghostKeyframe: _candidateKeyframe ?? state.ghostKeyframe,
    );
    return summary;
  }

  void _persistSession(DateTime endTime, SessionSummaryData summary) {
    final exercise = state.selectedExercise;
    if (exercise == null) { return; }
    final repo = _ref.read(sessionRepositoryProvider);

    // Compute average per-joint accuracy for the heatmap
    final avgAccuracies = <String, double>{};
    for (final entry in _jointAccumulator.entries) {
      if (entry.value.isEmpty) { continue; }
      avgAccuracies[entry.key] =
          entry.value.reduce((a, b) => a + b) / entry.value.length;
    }

    final session = WorkoutSessionModel()
      ..uid = 'local'
      ..userId = 'local'
      ..exerciseId = exercise.id
      ..startTime = _sessionStartTime ?? endTime.subtract(state.elapsed)
      ..endTime = endTime
      ..reps = summary.repCount
      ..holdDurationSeconds = summary.durationSeconds
      ..formScore = summary.formScore
      ..feedbackLog = state.lastResult?.feedbackMessages ?? []
      ..angleLog = avgAccuracies.isNotEmpty
          ? [
              JointAngleFrameModel()
                ..timestamp = endTime
                ..anglesJson = jsonEncode(avgAccuracies),
            ]
          : [];
    repo.save(session).ignore();
  }

  void _persistGhostKeyframe() {
    final kf = _candidateKeyframe;
    final exerciseId = state.selectedExercise?.id;
    if (kf == null || exerciseId == null) { return; }
    final prefs = _ref.read(sharedPrefsProvider);
    GhostKeyframeService.save(prefs, exerciseId, kf).ignore();
  }

  static double _jointAccuracy(double angle, AngleRange range) {
    if (range.maxDeviation != null) {
      if (angle <= range.maxDeviation!) { return 1.0; }
      return max(0.0,
          1.0 - (angle - range.maxDeviation!) / (range.maxDeviation! * 2));
    } else {
      final tolerance = max(range.max - range.ideal, range.ideal - range.min);
      if (tolerance <= 0) { return 1.0; }
      return max(0.0, 1.0 - (angle - range.ideal).abs() / tolerance);
    }
  }

  Map<int, List<double>> _normalizeKeyframe(Pose pose, Size imageSize) {
    return Map.fromEntries(
      pose.landmarks.entries.map((e) => MapEntry(
        e.key.index,
        [e.value.x / imageSize.width, e.value.y / imageSize.height],
      )),
    );
  }

  void toggleCamera() =>
      state = state.copyWith(isFrontCamera: !state.isFrontCamera);

  void toggleGhost() =>
      state = state.copyWith(ghostMode: !state.ghostMode);

  void reset() {
    _timer?.cancel();
    _poseService?.reset();
    _tfliteService.reset();
    _lastRepCount = 0;
    _sessionStartTime = null;
    _bestRepFormScore = 0;
    _candidateKeyframe = null;
    _jointAccumulator.clear();
    state = const AiTrainerState();
  }

  void _maybeSpeak(String message) {
    final now = DateTime.now();
    if (_lastVoice == message &&
        _lastVoiceTime != null &&
        now.difference(_lastVoiceTime!).inSeconds < 3) { return; }
    _lastVoice = message;
    _lastVoiceTime = now;
    _tts.speak(message);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _tfliteService.dispose();
    super.dispose();
  }
}
