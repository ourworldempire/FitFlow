import 'dart:math' as math;
import 'package:flutter/services.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

// ── Output shape constants (must match training config) ──────────────────────
const int _seqLen = 30;
const int _numJoints = 8;

// ── ML Kit landmark index mapping to MediaPipe order ─────────────────────────
// ML Kit PoseLandmarkType indices match MediaPipe 33-point layout directly.
const List<PoseLandmarkType> _lmOrder = [
  PoseLandmarkType.nose,           // 0
  PoseLandmarkType.leftEyeInner,   // 1
  PoseLandmarkType.leftEye,        // 2
  PoseLandmarkType.leftEyeOuter,   // 3
  PoseLandmarkType.rightEyeInner,  // 4
  PoseLandmarkType.rightEye,       // 5
  PoseLandmarkType.rightEyeOuter,  // 6
  PoseLandmarkType.leftEar,        // 7
  PoseLandmarkType.rightEar,       // 8
  PoseLandmarkType.leftMouth,      // 9
  PoseLandmarkType.rightMouth,     // 10
  PoseLandmarkType.leftShoulder,   // 11
  PoseLandmarkType.rightShoulder,  // 12
  PoseLandmarkType.leftElbow,      // 13
  PoseLandmarkType.rightElbow,     // 14
  PoseLandmarkType.leftWrist,      // 15
  PoseLandmarkType.rightWrist,     // 16
  PoseLandmarkType.leftPinky,      // 17
  PoseLandmarkType.rightPinky,     // 18
  PoseLandmarkType.leftIndex,      // 19
  PoseLandmarkType.rightIndex,     // 20
  PoseLandmarkType.leftThumb,      // 21
  PoseLandmarkType.rightThumb,     // 22
  PoseLandmarkType.leftHip,        // 23
  PoseLandmarkType.rightHip,       // 24
  PoseLandmarkType.leftKnee,       // 25
  PoseLandmarkType.rightKnee,      // 26
  PoseLandmarkType.leftAnkle,      // 27
  PoseLandmarkType.rightAnkle,     // 28
  PoseLandmarkType.leftHeel,       // 29
  PoseLandmarkType.rightHeel,      // 30
  PoseLandmarkType.leftFootIndex,  // 31
  PoseLandmarkType.rightFootIndex, // 32
];

class ModelOutput {
  final int classIndex;
  final double confidence;
  final List<double> angleCorrectionVector;
  final double formScore;
  final List<double> asymmetry;

  const ModelOutput({
    required this.classIndex,
    required this.confidence,
    required this.angleCorrectionVector,
    this.formScore = 0.0,
    this.asymmetry = const [],
  });
}

// AI_INTEGRATION: Loads pose_classifier.tflite for on-device inference.
// Falls back to neutral stub output when model file is absent.
// Input tensor: [1, 30, 152]  Output: 4 tensors (class, form, corrections, asymmetry)
class TFLiteModelService {
  Interpreter? _interpreter;
  int _numClasses = 10;

  // 30-frame circular buffer: each entry is a flat List<double> of 152 features
  final List<List<double>> _frameBuffer = [];
  List<double>? _prevRawFrame;

  bool get isLoaded => _interpreter != null;

  Future<void> loadModel() async {
    try {
      // Check model asset exists before loading
      await rootBundle.load('assets/models/pose_classifier.tflite');
      _interpreter = await Interpreter.fromAsset('assets/models/pose_classifier.tflite');
      final outputTensors = _interpreter!.getOutputTensors();
      if (outputTensors.isNotEmpty) {
        _numClasses = outputTensors[0].shape.last;
      }
    } catch (_) {
      // Model not yet deployed — rule-based fallback remains active
      _interpreter = null;
    }
  }

  Future<ModelOutput> runInference(List<PoseLandmark> landmarks) async {
    final rawFrame = _extractRawFrame(landmarks);
    final features = _engineerFeatures(rawFrame, _prevRawFrame);
    _prevRawFrame = rawFrame;

    _frameBuffer.add(features);
    if (_frameBuffer.length > _seqLen) _frameBuffer.removeAt(0);

    if (_interpreter == null || _frameBuffer.length < _seqLen) {
      return const ModelOutput(
        classIndex: 0, confidence: 1.0, angleCorrectionVector: [],
      );
    }

    // Build input tensor [1, 30, 152]
    final input = [_frameBuffer.map((f) => f).toList()];

    final exerciseOut = List.filled(_numClasses, 0.0);
    final formOut = [0.0];
    final corrOut = List.filled(_numJoints * 2, 0.0);
    final asymOut = List.filled(_numJoints, 0.0);

    final outputs = {0: [exerciseOut], 1: [formOut], 2: [corrOut], 3: [asymOut]};

    _interpreter!.runForMultipleInputs([input], outputs);

    int bestClass = 0;
    double bestConf = exerciseOut[0];
    for (int i = 1; i < exerciseOut.length; i++) {
      if (exerciseOut[i] > bestConf) {
        bestConf = exerciseOut[i];
        bestClass = i;
      }
    }

    return ModelOutput(
      classIndex: bestClass,
      confidence: bestConf,
      formScore: formOut[0] * 100,
      angleCorrectionVector: List<double>.from(corrOut),
      asymmetry: List<double>.from(asymOut),
    );
  }

  // Converts ML Kit landmarks to flat [x,y,z,vis] × 33 array in MediaPipe order
  List<double> _extractRawFrame(List<PoseLandmark> landmarks) {
    final byType = <PoseLandmarkType, PoseLandmark>{};
    for (final lm in landmarks) {
      byType[lm.type] = lm;
    }
    final out = <double>[];
    for (final type in _lmOrder) {
      final lm = byType[type];
      if (lm != null) {
        out.addAll([lm.x, lm.y, lm.z, lm.likelihood]);
      } else {
        out.addAll([0.0, 0.0, 0.0, 0.0]);
      }
    }
    return out; // 132 values
  }

  // Builds 152-feature vector matching build_features.py exactly
  List<double> _engineerFeatures(List<double> raw, List<double>? prev) {
    // Helpers: get xyz for landmark by index (raw has 4 values per lm)
    List<double> pt(int idx) => [raw[idx*4], raw[idx*4+1], raw[idx*4+2]];

    // Normalize: translate hip midpoint to origin, scale by torso height
    final hipMid = _midpoint(pt(23), pt(24));
    final shoulderMid = _midpoint(pt(11), pt(12));
    final torsoH = _dist3(shoulderMid, hipMid).clamp(0.001, double.infinity);

    final normalized = List<double>.generate(132, (i) {
      final component = i % 4;
      if (component < 3) {
        return (raw[i] - hipMid[component]) / torsoH;
      }
      return raw[i]; // visibility unchanged
    });

    // Joint angles (8)
    final angles = [
      _angle3(pt(23), pt(25), pt(27)), // knee left
      _angle3(pt(24), pt(26), pt(28)), // knee right
      _angle3(pt(11), pt(23), pt(25)), // hip left
      _angle3(pt(12), pt(24), pt(26)), // hip right
      _angle3(pt(13), pt(11), pt(23)), // shoulder left
      _angle3(pt(14), pt(12), pt(24)), // shoulder right
      _angle3(pt(11), pt(13), pt(15)), // elbow left
      _angle3(pt(12), pt(14), pt(16)), // elbow right
    ];

    // Body alignment (4)
    final spineVec = _sub3(shoulderMid, hipMid);
    final spineDeviation = spineVec[0] / torsoH;
    final spineTilt = spineVec[2] / torsoH;
    final hipSym = (pt(23)[1] - pt(24)[1]).abs() / torsoH;
    final shoulderSym = (pt(11)[1] - pt(12)[1]).abs() / torsoH;
    final alignment = [spineDeviation, spineTilt, hipSym, shoulderSym];

    // Velocity (8) — zero if no previous frame
    List<double> velocities;
    if (prev != null) {
      List<double> pPt(int idx) => [prev[idx*4], prev[idx*4+1], prev[idx*4+2]];
      velocities = [
        _dist3(pt(25), pPt(25)), _dist3(pt(26), pPt(26)), // knee L/R
        _dist3(pt(23), pPt(23)), _dist3(pt(11), pPt(11)), // hip, shoulder
        _dist3(pt(15), pPt(15)), _dist3(pt(16), pPt(16)), // wrist L/R
        _dist3(pt(27), pPt(27)), _dist3(pt(28), pPt(28)), // ankle L/R
      ];
    } else {
      velocities = List.filled(8, 0.0);
    }

    return [...normalized, ...angles, ...alignment, ...velocities]; // 152
  }

  static double _angle3(List<double> a, List<double> b, List<double> c) {
    final ba = _sub3(a, b);
    final bc = _sub3(c, b);
    final dot = ba[0]*bc[0] + ba[1]*bc[1] + ba[2]*bc[2];
    final norm = _len3(ba) * _len3(bc) + 1e-8;
    return math.acos((dot / norm).clamp(-1.0, 1.0)) * 180 / math.pi;
  }

  static List<double> _midpoint(List<double> a, List<double> b) =>
      [(a[0]+b[0])/2, (a[1]+b[1])/2, (a[2]+b[2])/2];

  static List<double> _sub3(List<double> a, List<double> b) =>
      [a[0]-b[0], a[1]-b[1], a[2]-b[2]];

  static double _len3(List<double> v) =>
      math.sqrt(v[0]*v[0] + v[1]*v[1] + v[2]*v[2]);

  static double _dist3(List<double> a, List<double> b) =>
      _len3(_sub3(a, b));

  void reset() {
    _frameBuffer.clear();
    _prevRawFrame = null;
  }

  void dispose() {
    _interpreter?.close();
    _interpreter = null;
    reset();
  }
}
