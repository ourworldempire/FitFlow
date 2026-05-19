import 'package:isar/isar.dart';

part 'workout_session_model.g.dart';

@embedded
class JointAngleFrameModel {
  late DateTime timestamp;
  // Stored as JSON string since Isar doesn't support Map directly
  String anglesJson = '{}';
}

@embedded
class LandmarkPointModel {
  double x = 0;
  double y = 0;
  double z = 0;
  int landmarkType = 0;
}

@embedded
class PoseKeyframeModel {
  late DateTime timestamp;
  List<LandmarkPointModel> landmarks = [];
}

@collection
class WorkoutSessionModel {
  Id id = Isar.autoIncrement;

  late String uid;
  late String userId;
  late String exerciseId;
  late DateTime startTime;
  DateTime? endTime;
  int reps = 0;
  int holdDurationSeconds = 0;
  double formScore = 0;
  List<JointAngleFrameModel> angleLog = [];
  List<String> feedbackLog = [];
  List<PoseKeyframeModel> bestFormKeyframe = [];
}
