import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../../core/constants/app_colors.dart';
import '../../domain/entities/exercise.dart';

class SkeletonPainter extends CustomPainter {
  final Pose pose;
  final Exercise exercise;
  final Map<String, double> jointAngles;
  final Size imageSize; // display-space size (portrait-corrected)
  final bool isFrontCamera;
  // Normalized (0..1) ghost keyframe: PoseLandmarkType.index → [x, y]
  final Map<int, List<double>>? ghostKeyframe;
  final bool showGhost;

  const SkeletonPainter({
    required this.pose,
    required this.exercise,
    required this.jointAngles,
    required this.imageSize,
    required this.isFrontCamera,
    this.ghostKeyframe,
    this.showGhost = false,
  });

  static const _connections = [
    (PoseLandmarkType.leftShoulder,  PoseLandmarkType.rightShoulder),
    (PoseLandmarkType.leftShoulder,  PoseLandmarkType.leftHip),
    (PoseLandmarkType.rightShoulder, PoseLandmarkType.rightHip),
    (PoseLandmarkType.leftHip,       PoseLandmarkType.rightHip),
    (PoseLandmarkType.leftShoulder,  PoseLandmarkType.leftElbow),
    (PoseLandmarkType.leftElbow,     PoseLandmarkType.leftWrist),
    (PoseLandmarkType.rightShoulder, PoseLandmarkType.rightElbow),
    (PoseLandmarkType.rightElbow,    PoseLandmarkType.rightWrist),
    (PoseLandmarkType.leftHip,       PoseLandmarkType.leftKnee),
    (PoseLandmarkType.leftKnee,      PoseLandmarkType.leftAnkle),
    (PoseLandmarkType.rightHip,      PoseLandmarkType.rightKnee),
    (PoseLandmarkType.rightKnee,     PoseLandmarkType.rightAnkle),
    (PoseLandmarkType.nose,          PoseLandmarkType.leftShoulder),
    (PoseLandmarkType.nose,          PoseLandmarkType.rightShoulder),
  ];

  static const _keypoints = [
    PoseLandmarkType.nose,
    PoseLandmarkType.leftShoulder,
    PoseLandmarkType.rightShoulder,
    PoseLandmarkType.leftElbow,
    PoseLandmarkType.rightElbow,
    PoseLandmarkType.leftWrist,
    PoseLandmarkType.rightWrist,
    PoseLandmarkType.leftHip,
    PoseLandmarkType.rightHip,
    PoseLandmarkType.leftKnee,
    PoseLandmarkType.rightKnee,
    PoseLandmarkType.leftAnkle,
    PoseLandmarkType.rightAnkle,
  ];

  // Joint name → landmark types for color-coding
  static const _jointMap = <String, List<PoseLandmarkType>>{
    'knee':     [PoseLandmarkType.leftKnee, PoseLandmarkType.rightKnee],
    'hip':      [PoseLandmarkType.leftHip, PoseLandmarkType.rightHip],
    'shoulder': [PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder],
    'elbow':    [PoseLandmarkType.leftElbow, PoseLandmarkType.rightElbow],
    'ankle':    [PoseLandmarkType.leftAnkle, PoseLandmarkType.rightAnkle],
    'spine':    [
      PoseLandmarkType.leftHip, PoseLandmarkType.rightHip,
      PoseLandmarkType.leftShoulder, PoseLandmarkType.rightShoulder,
    ],
  };

  @override
  void paint(Canvas canvas, Size size) {
    final lm = pose.landmarks;
    if (lm.isEmpty) { return; }

    // ── Ghost skeleton (behind real skeleton) ──────────────────────────────
    if (showGhost && ghostKeyframe != null) {
      _paintGhost(canvas, size, ghostKeyframe!);
    }

    // ── Real skeleton ──────────────────────────────────────────────────────
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..color = Colors.white.withValues(alpha: 0.6);

    for (final conn in _connections) {
      final a = lm[conn.$1];
      final b = lm[conn.$2];
      if (a == null || b == null) { continue; }
      if (a.likelihood < 0.4 || b.likelihood < 0.4) { continue; }
      canvas.drawLine(_toOffset(a, size), _toOffset(b, size), linePaint);
    }

    for (final type in _keypoints) {
      final pt = lm[type];
      if (pt == null || pt.likelihood < 0.4) { continue; }
      final color = _colorForLandmark(type);
      final dot = Paint()
        ..style = PaintingStyle.fill
        ..color = color;
      final ring = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.black.withValues(alpha: 0.4);
      final offset = _toOffset(pt, size);
      canvas.drawCircle(offset, 8, dot);
      canvas.drawCircle(offset, 8, ring);
    }

    _drawAngleLabel(canvas, size, lm, PoseLandmarkType.leftKnee,  'knee');
    _drawAngleLabel(canvas, size, lm, PoseLandmarkType.leftHip,   'hip');
    _drawAngleLabel(canvas, size, lm, PoseLandmarkType.leftElbow, 'elbow');
  }

  void _paintGhost(
      Canvas canvas, Size size, Map<int, List<double>> keyframe) {
    final ghostLine = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = AppColors.accent.withValues(alpha: 0.35);
    final ghostDot = Paint()
      ..style = PaintingStyle.fill
      ..color = AppColors.accent.withValues(alpha: 0.30);

    // Build offset map from normalized positions
    final offsets = <int, Offset>{};
    for (final entry in keyframe.entries) {
      offsets[entry.key] = _ghostOffset(entry.value, size);
    }

    // Draw connections
    for (final conn in _connections) {
      final a = offsets[conn.$1.index];
      final b = offsets[conn.$2.index];
      if (a == null || b == null) { continue; }
      canvas.drawLine(a, b, ghostLine);
    }

    // Draw keypoints
    for (final type in _keypoints) {
      final pt = offsets[type.index];
      if (pt == null) { continue; }
      canvas.drawCircle(pt, 6, ghostDot);
    }
  }

  Offset _ghostOffset(List<double> normalized, Size canvas) {
    double x = normalized[0] * canvas.width;
    double y = normalized[1] * canvas.height;
    if (isFrontCamera) { x = canvas.width - x; }
    return Offset(x, y);
  }

  Offset _toOffset(PoseLandmark lm, Size canvas) {
    double x = lm.x / imageSize.width  * canvas.width;
    double y = lm.y / imageSize.height * canvas.height;
    if (isFrontCamera) { x = canvas.width - x; }
    return Offset(x, y);
  }

  Color _colorForLandmark(PoseLandmarkType type) {
    for (final entry in _jointMap.entries) {
      if (!entry.value.contains(type)) { continue; }
      final angle = jointAngles[entry.key];
      final range = exercise.targetAngles[entry.key];
      if (angle == null || range == null) { break; }

      if (range.maxDeviation != null) {
        if (angle <= range.maxDeviation!) { return AppColors.jointGood; }
        if (angle <= range.maxDeviation! * 1.5) { return AppColors.jointWarning; }
        return AppColors.jointBad;
      } else {
        if (angle >= range.min && angle <= range.max) { return AppColors.jointGood; }
        final distMin = (angle - range.min).abs();
        final distMax = (angle - range.max).abs();
        if (distMin <= 10 || distMax <= 10) { return AppColors.jointWarning; }
        return AppColors.jointBad;
      }
    }
    return Colors.white;
  }

  void _drawAngleLabel(
    Canvas canvas,
    Size size,
    Map<PoseLandmarkType, PoseLandmark> lm,
    PoseLandmarkType type,
    String joint,
  ) {
    final pt    = lm[type];
    final angle = jointAngles[joint];
    if (pt == null || angle == null || pt.likelihood < 0.5) { return; }

    final offset = _toOffset(pt, size);
    final label  = '${angle.round()}°';
    final color  = _colorForLandmark(type);

    final tp = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          shadows: const [Shadow(color: Colors.black, blurRadius: 4)],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(canvas, offset.translate(10, -8));
  }

  @override
  bool shouldRepaint(SkeletonPainter old) =>
      old.pose != pose ||
      old.jointAngles != jointAngles ||
      old.showGhost != showGhost ||
      old.ghostKeyframe != ghostKeyframe;
}
