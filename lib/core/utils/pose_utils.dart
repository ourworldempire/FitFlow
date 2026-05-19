import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

class PoseUtils {
  PoseUtils._();

  static bool isVisible(PoseLandmark landmark, {double threshold = 0.5}) =>
      landmark.likelihood >= threshold;

  static bool areLandmarksVisible(
          Map<PoseLandmarkType, PoseLandmark> lm, List<PoseLandmarkType> types,
          {double threshold = 0.5}) =>
      types.every((t) =>
          lm.containsKey(t) && isVisible(lm[t]!, threshold: threshold));

  static bool isPoseFullyVisible(Map<PoseLandmarkType, PoseLandmark> lm) =>
      areLandmarksVisible(lm, [
        PoseLandmarkType.leftShoulder,
        PoseLandmarkType.rightShoulder,
        PoseLandmarkType.leftHip,
        PoseLandmarkType.rightHip,
        PoseLandmarkType.leftKnee,
        PoseLandmarkType.rightKnee,
        PoseLandmarkType.leftAnkle,
        PoseLandmarkType.rightAnkle,
      ]);
}
