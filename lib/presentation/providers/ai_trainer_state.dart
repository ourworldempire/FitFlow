import 'package:flutter/foundation.dart';
import '../../domain/entities/exercise.dart';
import '../../domain/entities/pose_analysis_result.dart';

enum SessionStatus { idle, active, ended }

@immutable
class AiTrainerState {
  final Exercise? selectedExercise;
  final SessionStatus status;
  final PoseAnalysisResult? lastResult;
  final Duration elapsed;
  final bool ghostMode;
  final bool isFrontCamera;
  final List<double> formScoreLog;
  // Normalized (0..1) landmark positions from the best-form rep of the last session.
  // Key = PoseLandmarkType.index, value = [normalizedX, normalizedY].
  final Map<int, List<double>>? ghostKeyframe;
  // True once TFLite confidence < 0.75 for a yoga catch-all exercise.
  final bool useRuleBasedFallback;

  const AiTrainerState({
    this.selectedExercise,
    this.status = SessionStatus.idle,
    this.lastResult,
    this.elapsed = Duration.zero,
    this.ghostMode = false,
    this.isFrontCamera = true,
    this.formScoreLog = const [],
    this.ghostKeyframe,
    this.useRuleBasedFallback = false,
  });

  double get avgFormScore => formScoreLog.isEmpty
      ? 0
      : formScoreLog.reduce((a, b) => a + b) / formScoreLog.length;

  AiTrainerState copyWith({
    Exercise? selectedExercise,
    SessionStatus? status,
    PoseAnalysisResult? lastResult,
    Duration? elapsed,
    bool? ghostMode,
    bool? isFrontCamera,
    List<double>? formScoreLog,
    Map<int, List<double>>? ghostKeyframe,
    bool clearGhostKeyframe = false,
    bool? useRuleBasedFallback,
  }) =>
      AiTrainerState(
        selectedExercise: selectedExercise ?? this.selectedExercise,
        status: status ?? this.status,
        lastResult: lastResult ?? this.lastResult,
        elapsed: elapsed ?? this.elapsed,
        ghostMode: ghostMode ?? this.ghostMode,
        isFrontCamera: isFrontCamera ?? this.isFrontCamera,
        formScoreLog: formScoreLog ?? this.formScoreLog,
        ghostKeyframe: clearGhostKeyframe
            ? null
            : (ghostKeyframe ?? this.ghostKeyframe),
        useRuleBasedFallback: useRuleBasedFallback ?? this.useRuleBasedFallback,
      );
}

class SessionSummaryData {
  final String exerciseName;
  final double formScore;
  final int repCount;
  final int durationSeconds;
  final Map<String, double> jointAngles;

  const SessionSummaryData({
    required this.exerciseName,
    required this.formScore,
    required this.repCount,
    required this.durationSeconds,
    required this.jointAngles,
  });
}
