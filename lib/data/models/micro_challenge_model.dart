import 'package:isar/isar.dart';

part 'micro_challenge_model.g.dart';

@collection
class MicroChallengeModel {
  Id id = Isar.autoIncrement;

  late String uid;
  late String exerciseId;
  late String description;
  late DateTime date;
  bool completed = false;
  double? achievedScore;
}
