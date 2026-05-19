import 'dart:convert';
import 'package:isar/isar.dart';
import '../models/workout_session_model.dart';

class SessionRepository {
  final Isar _db;
  SessionRepository(this._db);

  Future<void> save(WorkoutSessionModel session) =>
      _db.writeTxn(() => _db.workoutSessionModels.put(session));

  Stream<List<WorkoutSessionModel>> watchRecent({int limit = 20}) =>
      _db.workoutSessionModels
          .where()
          .sortByStartTimeDesc()
          .limit(limit)
          .watch(fireImmediately: true);

  Future<List<WorkoutSessionModel>> getRecent({int limit = 20}) =>
      _db.workoutSessionModels
          .where()
          .sortByStartTimeDesc()
          .limit(limit)
          .findAll();

  Future<WorkoutSessionModel?> getBestForExercise(String exerciseId) =>
      _db.workoutSessionModels
          .filter()
          .exerciseIdEqualTo(exerciseId)
          .sortByFormScoreDesc()
          .findFirst();

  Future<List<WorkoutSessionModel>> getForExercise(String exerciseId,
          {int limit = 50}) =>
      _db.workoutSessionModels
          .filter()
          .exerciseIdEqualTo(exerciseId)
          .sortByStartTimeDesc()
          .limit(limit)
          .findAll();

  Future<int> countThisWeek() {
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    return _db.workoutSessionModels
        .filter()
        .startTimeGreaterThan(weekAgo)
        .count();
  }

  Future<int> currentStreak() async {
    final sessions = await _db.workoutSessionModels.where().findAll();
    if (sessions.isEmpty) { return 0; }

    final today = DateTime.now();
    final days = sessions
        .map((s) =>
            DateTime(s.startTime.year, s.startTime.month, s.startTime.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    int streak = 0;
    for (int i = 0; i < 365; i++) {
      final check = DateTime(today.year, today.month, today.day)
          .subtract(Duration(days: i));
      if (days.contains(check)) {
        streak++;
      } else if (i == 0) {
        // No session today yet — continue checking yesterday
        continue;
      } else {
        break;
      }
    }
    return streak;
  }

  // Returns form streak for a specific exercise (consecutive sessions with score > 80)
  Future<int> formStreak(String exerciseId) async {
    final sessions = await getForExercise(exerciseId);
    int streak = 0;
    for (final s in sessions) {
      if (s.formScore >= 80) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  // Aggregates per-joint accuracy (0..1) across recent sessions.
  // Returns map of joint name → average accuracy.
  Future<Map<String, double>> getJointHeatmap({int limit = 20}) async {
    final sessions = await getRecent(limit: limit);
    final totals = <String, List<double>>{};
    for (final session in sessions) {
      if (session.angleLog.isEmpty) { continue; }
      final raw = session.angleLog.first.anglesJson;
      if (raw == '{}' || raw.isEmpty) { continue; }
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      for (final entry in decoded.entries) {
        totals
            .putIfAbsent(entry.key, () => [])
            .add((entry.value as num).toDouble());
      }
    }
    return totals.map(
      (k, v) => MapEntry(k, v.reduce((a, b) => a + b) / v.length),
    );
  }
}
