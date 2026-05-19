import '../data/models/workout_session_model.dart';

class ProgressReport {
  final String exerciseId;
  final double currentFormScore;
  final double previousFormScore;
  final double formScoreDelta;
  final int currentReps;
  final int previousReps;
  final Map<String, double> jointImprovements;

  const ProgressReport({
    required this.exerciseId,
    required this.currentFormScore,
    required this.previousFormScore,
    required this.formScoreDelta,
    required this.currentReps,
    required this.previousReps,
    required this.jointImprovements,
  });
}

class ProgressAnalysisService {
  ProgressReport compareSession(
      WorkoutSessionModel current, WorkoutSessionModel previous) {
    final delta = current.formScore - previous.formScore;
    return ProgressReport(
      exerciseId: current.exerciseId,
      currentFormScore: current.formScore,
      previousFormScore: previous.formScore,
      formScoreDelta: delta,
      currentReps: current.reps,
      previousReps: previous.reps,
      jointImprovements: {},
    );
  }

  // AI_INTEGRATION: Replace with LLM API call when ready.
  String generateNLSummary(ProgressReport report) {
    final delta = report.formScoreDelta;
    if (delta > 10) {
      return 'Your ${report.exerciseId} form improved by ${delta.toStringAsFixed(0)} points compared to last session — great consistency!';
    } else if (delta > 0) {
      return 'Slight improvement in ${report.exerciseId} form — keep pushing.';
    } else if (delta == 0) {
      return 'Your ${report.exerciseId} form held steady this session.';
    } else {
      return 'Your ${report.exerciseId} form dipped a little — check your joint angles in the breakdown.';
    }
  }
}
