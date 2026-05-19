import 'package:isar/isar.dart';

part 'mood_log_model.g.dart';

@collection
class MoodLogModel {
  Id id = Isar.autoIncrement;

  late String uid;
  late String userId;
  late DateTime date;
  int moodScore = 3;
  String? note;
}
