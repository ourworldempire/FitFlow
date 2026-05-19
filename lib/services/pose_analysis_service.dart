import 'dart:math';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../core/utils/angle_calculator.dart';
import '../domain/entities/exercise.dart';
import '../domain/entities/pose_analysis_result.dart';
import 'aria_message_bank.dart';

class PoseAnalysisService {
  final Exercise exercise;
  int _repCount = 0;
  final List<double> _formScoreHistory = [];
  double? _previousKneeAngle;
  bool _repInProgress = false;

  PoseAnalysisService({required this.exercise});

  PoseAnalysisResult analyze(Pose pose) {
    final lm = AngleCalculator.toLandmarkMap(pose);

    final angles = <String, double>{};
    final knee = AngleCalculator.kneeAngle(lm);
    final hip  = AngleCalculator.hipAngle(lm);
    final shoulderA = AngleCalculator.shoulderAngle(lm);
    final elbow = AngleCalculator.elbowAngle(lm);
    final spine = AngleCalculator.spineDeviation(lm);
    final ankle = AngleCalculator.ankleAngle(lm);

    if (knee != null) angles['knee'] = knee;
    if (hip != null)  angles['hip']  = hip;
    if (shoulderA != null) angles['shoulder'] = shoulderA;
    if (elbow != null) angles['elbow'] = elbow;
    if (spine != null) angles['spine'] = spine;
    if (ankle != null) angles['ankle'] = ankle;

    _checkRepTrigger(angles);

    final feedback = _evaluateFeedback(angles);
    final score    = _calculateFormScore(angles);
    _formScoreHistory.add(score);
    if (_formScoreHistory.length > 60) _formScoreHistory.removeAt(0);

    final voice = feedback.isNotEmpty
        ? AriaMessageBank.correction(feedback.first)
        : (score > 85 ? AriaMessageBank.correct() : null);

    return PoseAnalysisResult(
      exerciseName: exercise.name,
      repCount: _repCount,
      formScore: score,
      jointAngles: angles,
      feedbackMessages: feedback,
      voiceFeedback: voice,
    );
  }

  void _checkRepTrigger(Map<String, double> angles) {
    final trigger = exercise.repTrigger;
    final current = angles[trigger.joint];
    if (current == null) return;

    if (trigger.direction == 'up_cross') {
      if (_previousKneeAngle != null &&
          _previousKneeAngle! < trigger.threshold &&
          current >= trigger.threshold) {
        if (_repInProgress) {
          _repCount++;
          _repInProgress = false;
        }
      }
      if (current < trigger.threshold - 20) _repInProgress = true;
    }
    _previousKneeAngle = current;
  }

  List<String> _evaluateFeedback(Map<String, double> angles) {
    final messages = <String>[];
    for (final rule in exercise.feedbackRules) {
      final angle = angles[rule.joint];
      if (angle == null) continue;
      final range = exercise.targetAngles[rule.joint];
      if (range == null) continue;

      final triggered = switch (rule.condition) {
        'below_min'  => angle < range.min,
        'above_max'  => angle > range.max,
        'above_deviation' => (range.maxDeviation != null && angle > range.maxDeviation!),
        _ => false,
      };
      if (triggered) messages.add(rule.message);
    }
    return messages;
  }

  double _calculateFormScore(Map<String, double> angles) {
    if (exercise.targetAngles.isEmpty) return 100;
    double total = 0;
    int count = 0;
    for (final entry in exercise.targetAngles.entries) {
      final angle = angles[entry.key];
      if (angle == null) continue;
      final range = entry.value;
      if (range.maxDeviation != null) {
        total += max(0, 100 - (angle / range.maxDeviation! * 100));
      } else {
        final deviation = (angle - range.ideal).abs();
        final maxDev = max((range.ideal - range.min).abs(),
            (range.max - range.ideal).abs());
        total += max(0, 100 - (deviation / maxDev * 100));
      }
      count++;
    }
    return count == 0 ? 100 : total / count;
  }

  double get averageFormScore => _formScoreHistory.isEmpty
      ? 0
      : _formScoreHistory.reduce((a, b) => a + b) / _formScoreHistory.length;

  // AI_INTEGRATION: Replace with TFLiteModelService.detectExercise() output.
  String? detectExercise(Map<String, double> angles) => null;

  void reset() {
    _repCount = 0;
    _formScoreHistory.clear();
    _previousKneeAngle = null;
    _repInProgress = false;
  }
}
