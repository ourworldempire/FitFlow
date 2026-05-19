import 'dart:math' as math;
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';

class AngleCalculator {
  AngleCalculator._();

  static double calculateAngle(
      PoseLandmark a, PoseLandmark b, PoseLandmark c) {
    final ab = math.sqrt(math.pow(b.x - a.x, 2) + math.pow(b.y - a.y, 2));
    final bc = math.sqrt(math.pow(c.x - b.x, 2) + math.pow(c.y - b.y, 2));
    final ac = math.sqrt(math.pow(c.x - a.x, 2) + math.pow(c.y - a.y, 2));
    if (ab == 0 || bc == 0) { return 0; }
    final cosAngle = (ab * ab + bc * bc - ac * ac) / (2 * ab * bc);
    return math.acos(cosAngle.clamp(-1.0, 1.0)) * 180 / math.pi;
  }

  static double? kneeAngle(Map<PoseLandmarkType, PoseLandmark> lm,
      {bool left = true}) {
    final hip    = lm[left ? PoseLandmarkType.leftHip    : PoseLandmarkType.rightHip];
    final knee   = lm[left ? PoseLandmarkType.leftKnee   : PoseLandmarkType.rightKnee];
    final ankle  = lm[left ? PoseLandmarkType.leftAnkle  : PoseLandmarkType.rightAnkle];
    if (hip == null || knee == null || ankle == null) return null;
    return calculateAngle(hip, knee, ankle);
  }

  static double? hipAngle(Map<PoseLandmarkType, PoseLandmark> lm,
      {bool left = true}) {
    final shoulder = lm[left ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder];
    final hip      = lm[left ? PoseLandmarkType.leftHip      : PoseLandmarkType.rightHip];
    final knee     = lm[left ? PoseLandmarkType.leftKnee     : PoseLandmarkType.rightKnee];
    if (shoulder == null || hip == null || knee == null) return null;
    return calculateAngle(shoulder, hip, knee);
  }

  static double? shoulderAngle(Map<PoseLandmarkType, PoseLandmark> lm,
      {bool left = true}) {
    final elbow    = lm[left ? PoseLandmarkType.leftElbow    : PoseLandmarkType.rightElbow];
    final shoulder = lm[left ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder];
    final hip      = lm[left ? PoseLandmarkType.leftHip      : PoseLandmarkType.rightHip];
    if (elbow == null || shoulder == null || hip == null) return null;
    return calculateAngle(elbow, shoulder, hip);
  }

  static double? elbowAngle(Map<PoseLandmarkType, PoseLandmark> lm,
      {bool left = true}) {
    final shoulder = lm[left ? PoseLandmarkType.leftShoulder : PoseLandmarkType.rightShoulder];
    final elbow    = lm[left ? PoseLandmarkType.leftElbow    : PoseLandmarkType.rightElbow];
    final wrist    = lm[left ? PoseLandmarkType.leftWrist    : PoseLandmarkType.rightWrist];
    if (shoulder == null || elbow == null || wrist == null) return null;
    return calculateAngle(shoulder, elbow, wrist);
  }

  static double? ankleAngle(Map<PoseLandmarkType, PoseLandmark> lm,
      {bool left = true}) {
    final knee     = lm[left ? PoseLandmarkType.leftKnee     : PoseLandmarkType.rightKnee];
    final ankle    = lm[left ? PoseLandmarkType.leftAnkle    : PoseLandmarkType.rightAnkle];
    final heel     = lm[left ? PoseLandmarkType.leftHeel     : PoseLandmarkType.rightHeel];
    if (knee == null || ankle == null || heel == null) return null;
    return calculateAngle(knee, ankle, heel);
  }

  // Returns angular deviation from vertical (0 = perfectly straight)
  static double? spineDeviation(Map<PoseLandmarkType, PoseLandmark> lm) {
    final leftShoulder  = lm[PoseLandmarkType.leftShoulder];
    final rightShoulder = lm[PoseLandmarkType.rightShoulder];
    final leftHip       = lm[PoseLandmarkType.leftHip];
    final rightHip      = lm[PoseLandmarkType.rightHip];
    if (leftShoulder == null || rightShoulder == null ||
        leftHip == null || rightHip == null) { return null; }

    final midShoulderX = (leftShoulder.x + rightShoulder.x) / 2;
    final midShoulderY = (leftShoulder.y + rightShoulder.y) / 2;
    final midHipX      = (leftHip.x + rightHip.x) / 2;
    final midHipY      = (leftHip.y + rightHip.y) / 2;

    final dx = midShoulderX - midHipX;
    final dy = midShoulderY - midHipY;
    final angle = math.atan2(dx.abs(), dy.abs()) * 180 / math.pi;
    return angle;
  }

  static Map<PoseLandmarkType, PoseLandmark> toLandmarkMap(Pose pose) {
    return {for (final e in pose.landmarks.entries) e.key: e.value};
  }
}
