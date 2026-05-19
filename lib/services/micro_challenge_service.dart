import '../data/models/micro_challenge_model.dart';
import '../domain/entities/exercise.dart';

class MicroChallengeService {
  MicroChallengeService._();

  static MicroChallengeModel generateForToday(List<Exercise> exercises) {
    if (exercises.isEmpty) {
      return MicroChallengeModel()
        ..uid = 'local'
        ..exerciseId = ''
        ..description = 'Complete 10 minutes of movement today'
        ..date = _today()
        ..completed = false;
    }

    final today = DateTime.now();
    final exercise = exercises[today.day % exercises.length];

    final templates = [
      'Hold ${exercise.name} for 45s with form score above 75',
      'Complete 3 quality reps of ${exercise.name} with form above 80',
      'Achieve 90+ form score on ${exercise.name} — even one rep counts',
    ];
    final desc = templates[today.hour % templates.length];

    return MicroChallengeModel()
      ..uid = 'local'
      ..exerciseId = exercise.id
      ..description = desc
      ..date = _today()
      ..completed = false;
  }

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }
}
