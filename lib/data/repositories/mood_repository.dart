import 'package:isar/isar.dart';
import '../models/mood_log_model.dart';

class MoodRepository {
  final Isar _db;
  MoodRepository(this._db);

  Future<MoodLogModel?> getToday() async {
    final today = DateTime.now();
    final all = await _db.moodLogModels.where().findAll();
    final matches = all.where((m) =>
        m.date.year == today.year &&
        m.date.month == today.month &&
        m.date.day == today.day);
    return matches.isEmpty ? null : matches.first;
  }

  Future<void> logMood(int score, {String? note}) async {
    final today = DateTime.now();
    final existing = await getToday();
    final log = existing ??
        (MoodLogModel()
          ..uid = 'local'
          ..userId = 'local'
          ..date = DateTime(today.year, today.month, today.day));
    log.moodScore = score;
    log.note = note;
    await _db.writeTxn(() => _db.moodLogModels.put(log));
  }

  Future<List<MoodLogModel>> getRecent({int days = 7}) async {
    final cutoff = DateTime.now().subtract(Duration(days: days));
    final all = await _db.moodLogModels.where().findAll();
    return all.where((m) => m.date.isAfter(cutoff)).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }
}
