import '../data/models/workout_session_model.dart';

class BodyClockService {
  BodyClockService._();

  static String? getNudgeMessage(List<WorkoutSessionModel> sessions) {
    if (sessions.length < 3) { return null; }

    final hourCounts = <int, int>{};
    for (final s in sessions) {
      final h = s.startTime.hour;
      hourCounts[h] = (hourCounts[h] ?? 0) + 1;
    }
    if (hourCounts.isEmpty) { return null; }

    final modalHour = hourCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    final now = DateTime.now();
    if ((now.hour - modalHour).abs() <= 1) {
      return "It's your usual training time — your session is waiting.";
    }

    final ampm = modalHour >= 12 ? 'PM' : 'AM';
    final h12 = modalHour > 12
        ? modalHour - 12
        : (modalHour == 0 ? 12 : modalHour);
    return "You usually train at $h12 $ampm — stay consistent.";
  }
}
