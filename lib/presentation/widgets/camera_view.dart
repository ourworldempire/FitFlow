import 'dart:io';
import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../../domain/entities/exercise.dart';
import 'skeleton_painter.dart';

class CameraView extends StatefulWidget {
  final Exercise exercise;
  final Map<String, double> jointAngles;
  final bool isFrontCamera;
  final Pose? currentPose;
  final void Function(Pose pose, Size imageSize) onPoseDetected;
  final Map<int, List<double>>? ghostKeyframe;
  final bool showGhost;

  const CameraView({
    super.key,
    required this.exercise,
    required this.jointAngles,
    required this.isFrontCamera,
    required this.onPoseDetected,
    this.currentPose,
    this.ghostKeyframe,
    this.showGhost = false,
  });

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView>
    with WidgetsBindingObserver {
  CameraController? _controller;
  PoseDetector?     _detector;
  List<CameraDescription>? _cameras;
  bool _isProcessing = false;
  bool _isInitializing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera(widget.isFrontCamera);
  }

  @override
  void didUpdateWidget(CameraView old) {
    super.didUpdateWidget(old);
    if (old.isFrontCamera != widget.isFrontCamera) {
      _initCamera(widget.isFrontCamera);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_controller == null || !_controller!.value.isInitialized) { return; }
    if (state == AppLifecycleState.inactive) {
      _tearDown();
    } else if (state == AppLifecycleState.resumed) {
      _initCamera(widget.isFrontCamera);
    }
  }

  Future<void> _initCamera(bool useFront) async {
    if (_isInitializing) { return; }
    _isInitializing = true;
    await _tearDown();

    _cameras ??= await availableCameras();
    if (_cameras!.isEmpty) {
      _isInitializing = false;
      return;
    }

    final camera = useFront
        ? _cameras!.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.front,
            orElse: () => _cameras!.first)
        : _cameras!.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.back,
            orElse: () => _cameras!.first);

    _detector = PoseDetector(
      options: PoseDetectorOptions(
        mode: PoseDetectionMode.stream,
        model: PoseDetectionModel.base,
      ),
    );

    final ctrl = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid
          ? ImageFormatGroup.nv21
          : ImageFormatGroup.bgra8888,
    );

    try {
      await ctrl.initialize();
      if (!mounted) {
        await ctrl.dispose();
        _isInitializing = false;
        return;
      }
      _controller = ctrl;
      await ctrl.startImageStream(_onFrame);
      setState(() {});
    } catch (_) {
      await ctrl.dispose();
    } finally {
      _isInitializing = false;
    }
  }

  Future<void> _tearDown() async {
    final ctrl = _controller;
    final det  = _detector;
    _controller = null;
    _detector   = null;
    _isProcessing = false;
    if (ctrl != null) {
      if (ctrl.value.isStreamingImages) { await ctrl.stopImageStream(); }
      await ctrl.dispose();
    }
    await det?.close();
  }

  void _onFrame(CameraImage image) {
    if (_isProcessing || _detector == null) { return; }
    _isProcessing = true;
    _processAsync(image);
  }

  Future<void> _processAsync(CameraImage image) async {
    try {
      final inputImage = _buildInputImage(image);
      if (inputImage == null) { return; }
      final poses = await _detector!.processImage(inputImage);
      if (poses.isNotEmpty && mounted) {
        widget.onPoseDetected(poses.first, _displayImageSize);
      }
    } finally {
      _isProcessing = false;
    }
  }

  InputImage? _buildInputImage(CameraImage image) {
    final camera = _cameras?.firstWhere(
      (c) => c.lensDirection ==
          (widget.isFrontCamera
              ? CameraLensDirection.front
              : CameraLensDirection.back),
      orElse: () => _cameras!.first,
    );
    if (camera == null) { return null; }

    final rotation = _rotationFromSensor(camera.sensorOrientation);
    final format   = InputImageFormatValue.fromRawValue(image.format.raw);
    if (format == null) { return null; }

    // Concatenate all plane bytes (handles NV21 multi-plane + BGRA single-plane)
    final bytes = image.planes.length == 1
        ? image.planes.first.bytes
        : _concatPlanes(image.planes);

    return InputImage.fromBytes(
      bytes: bytes,
      metadata: InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation,
        format: format,
        bytesPerRow: image.planes.first.bytesPerRow,
      ),
    );
  }

  static Uint8List _concatPlanes(List<Plane> planes) {
    final out = <int>[];
    for (final p in planes) {
      out.addAll(p.bytes);
    }
    return Uint8List.fromList(out);
  }

  static InputImageRotation _rotationFromSensor(int sensorOrientation) {
    if (Platform.isIOS) { return InputImageRotation.rotation0deg; }
    switch (sensorOrientation) {
      case 0:   return InputImageRotation.rotation0deg;
      case 90:  return InputImageRotation.rotation90deg;
      case 180: return InputImageRotation.rotation180deg;
      case 270: return InputImageRotation.rotation270deg;
      default:  return InputImageRotation.rotation90deg;
    }
  }

  // Portrait-corrected image size for SkeletonPainter coordinate transform
  Size get _displayImageSize {
    final ps = _controller?.value.previewSize;
    if (ps == null) { return Size.zero; }
    // Android: previewSize is landscape (width > height for portrait capture)
    return Platform.isAndroid && ps.width > ps.height
        ? Size(ps.height, ps.width)
        : ps;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tearDown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(
            child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        CameraPreview(_controller!),
        if (widget.currentPose != null)
          CustomPaint(
            painter: SkeletonPainter(
              pose: widget.currentPose!,
              exercise: widget.exercise,
              jointAngles: widget.jointAngles,
              imageSize: _displayImageSize,
              isFrontCamera: widget.isFrontCamera,
              ghostKeyframe: widget.ghostKeyframe,
              showGhost: widget.showGhost,
            ),
          ),
      ],
    );
  }
}
