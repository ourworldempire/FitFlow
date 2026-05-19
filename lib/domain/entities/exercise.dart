class AngleRange {
  final double min;
  final double max;
  final double ideal;
  final double? maxDeviation;

  const AngleRange({
    required this.min,
    required this.max,
    required this.ideal,
    this.maxDeviation,
  });

  factory AngleRange.fromJson(Map<String, dynamic> json) => AngleRange(
        min: (json['min'] as num?)?.toDouble() ?? 0,
        max: (json['max'] as num?)?.toDouble() ?? 180,
        ideal: (json['ideal'] as num?)?.toDouble() ?? 90,
        maxDeviation: (json['maxDeviation'] as num?)?.toDouble(),
      );
}

class FeedbackRule {
  final String joint;
  final String condition;
  final String message;
  final bool voice;

  const FeedbackRule({
    required this.joint,
    required this.condition,
    required this.message,
    required this.voice,
  });

  factory FeedbackRule.fromJson(Map<String, dynamic> json) => FeedbackRule(
        joint: json['joint'] as String,
        condition: json['condition'] as String,
        message: json['message'] as String,
        voice: json['voice'] as bool? ?? false,
      );
}

class RepTrigger {
  final String joint;
  final String direction;
  final double threshold;

  const RepTrigger({
    required this.joint,
    required this.direction,
    required this.threshold,
  });

  factory RepTrigger.fromJson(Map<String, dynamic> json) => RepTrigger(
        joint: json['joint'] as String,
        direction: json['direction'] as String,
        threshold: (json['threshold'] as num).toDouble(),
      );
}

class Exercise {
  final String id;
  final String name;
  final String category;
  final String difficulty;
  final String description;
  final List<String> targetMuscles;
  final Map<String, AngleRange> targetAngles;
  final List<FeedbackRule> feedbackRules;
  final RepTrigger repTrigger;

  const Exercise({
    required this.id,
    required this.name,
    required this.category,
    required this.difficulty,
    required this.description,
    required this.targetMuscles,
    required this.targetAngles,
    required this.feedbackRules,
    required this.repTrigger,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) => Exercise(
        id: json['id'] as String,
        name: json['name'] as String,
        category: json['category'] as String? ?? 'general',
        difficulty: json['difficulty'] as String? ?? 'beginner',
        description: json['description'] as String? ?? '',
        targetMuscles: List<String>.from(json['targetMuscles'] as List? ?? []),
        targetAngles: (json['targetAngles'] as Map<String, dynamic>? ?? {})
            .map((k, v) => MapEntry(k, AngleRange.fromJson(v as Map<String, dynamic>))),
        feedbackRules: (json['feedbackRules'] as List? ?? [])
            .map((e) => FeedbackRule.fromJson(e as Map<String, dynamic>))
            .toList(),
        repTrigger: RepTrigger.fromJson(
            json['repTrigger'] as Map<String, dynamic>),
      );
}
