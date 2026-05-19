class PoseAnalysisResult {
  final String exerciseName;
  final int repCount;
  final double formScore;
  final Map<String, double> jointAngles;
  final List<String> feedbackMessages;
  final String? voiceFeedback;
  final double confidenceScore;

  const PoseAnalysisResult({
    required this.exerciseName,
    required this.repCount,
    required this.formScore,
    required this.jointAngles,
    required this.feedbackMessages,
    this.voiceFeedback,
    this.confidenceScore = 1.0,
  });

  PoseAnalysisResult copyWith({
    String? exerciseName,
    int? repCount,
    double? formScore,
    Map<String, double>? jointAngles,
    List<String>? feedbackMessages,
    String? voiceFeedback,
    double? confidenceScore,
  }) =>
      PoseAnalysisResult(
        exerciseName: exerciseName ?? this.exerciseName,
        repCount: repCount ?? this.repCount,
        formScore: formScore ?? this.formScore,
        jointAngles: jointAngles ?? this.jointAngles,
        feedbackMessages: feedbackMessages ?? this.feedbackMessages,
        voiceFeedback: voiceFeedback ?? this.voiceFeedback,
        confidenceScore: confidenceScore ?? this.confidenceScore,
      );
}
