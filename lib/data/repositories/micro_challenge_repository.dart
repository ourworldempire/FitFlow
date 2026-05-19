import 'package:isar/isar.dart';
import '../models/micro_challenge_model.dart';

class MicroChallengeRepository {
  final Isar _db;
  MicroChallengeRepository(this._db);

  Future<MicroChallengeModel?> getToday() async {
    final today = DateTime.now();
    final all = await _db.microChallengeModels.where().findAll();
    final matches = all.where((c) =>
        c.date.year == today.year &&
        c.date.month == today.month &&
        c.date.day == today.day);
    return matches.isEmpty ? null : matches.first;
  }

  Future<void> save(MicroChallengeModel challenge) =>
      _db.writeTxn(() => _db.microChallengeModels.put(challenge));

  Future<void> markComplete(MicroChallengeModel challenge, double score) async {
    challenge.completed = true;
    challenge.achievedScore = score;
    await _db.writeTxn(() => _db.microChallengeModels.put(challenge));
  }
}
