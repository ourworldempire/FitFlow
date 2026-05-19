import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../providers/ai_trainer_provider.dart';
import '../../providers/ai_trainer_state.dart';
import '../../providers/app_providers.dart';
import '../../widgets/camera_view.dart';
import 'exercise_picker.dart';

class AiTrainerScreen extends ConsumerStatefulWidget {
  const AiTrainerScreen({super.key});

  @override
  ConsumerState<AiTrainerScreen> createState() => _AiTrainerScreenState();
}

class _AiTrainerScreenState extends ConsumerState<AiTrainerScreen> {
  Pose? _currentPose;
  bool _pickerShown = false;
  bool _showHealthDisclaimer = false;

  static const _disclaimerKey = 'health_disclaimer_shown';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkHealthDisclaimer();
      _showPicker();
    });
  }

  void _checkHealthDisclaimer() {
    final prefs = ref.read(sharedPrefsProvider);
    if (!(prefs.getBool(_disclaimerKey) ?? false)) {
      setState(() => _showHealthDisclaimer = true);
    }
  }

  Future<void> _dismissHealthDisclaimer() async {
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setBool(_disclaimerKey, true);
    if (mounted) setState(() => _showHealthDisclaimer = false);
  }

  void _showPicker() {
    if (_pickerShown) { return; }
    _pickerShown = true;
    ExercisePicker.show(context, ref, (exercise) {
      ref.read(aiTrainerProvider.notifier).selectExercise(exercise);
    });
  }

  void _onPoseDetected(Pose pose, Size imageSize) {
    setState(() => _currentPose = pose);
    ref.read(aiTrainerProvider.notifier).processPose(pose, imageSize);
  }

  void _startSession() {
    ref.read(aiTrainerProvider.notifier).startSession();
  }

  void _endSession() {
    final summary = ref.read(aiTrainerProvider.notifier).endSession();
    if (mounted) {
      context.go(AppRoutes.sessionSummary, extra: summary);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(aiTrainerProvider);
    final exercise = state.selectedExercise;

    if (exercise == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: TextButton(
            onPressed: _showPicker,
            child: Text('Pick an exercise',
                style: TextStyle(color: AppColors.primary, fontFamily: AppFonts.body)),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── Camera + Skeleton ──────────────────────────────────────────
          CameraView(
            exercise: exercise,
            jointAngles: state.lastResult?.jointAngles ?? {},
            isFrontCamera: state.isFrontCamera,
            currentPose: _currentPose,
            onPoseDetected: _onPoseDetected,
            ghostKeyframe: state.ghostKeyframe,
            showGhost: state.ghostMode,
          ),

          // ── Top bar ───────────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                _TopBar(
                  state: state,
                  onBack: () {
                    ref.read(aiTrainerProvider.notifier).reset();
                    context.go(AppRoutes.home);
                  },
                  onToggleGhost: () =>
                      ref.read(aiTrainerProvider.notifier).toggleGhost(),
                  onToggleCamera: () =>
                      ref.read(aiTrainerProvider.notifier).toggleCamera(),
                ),
              ],
            ),
          ),

          // ── Rep counter badge ─────────────────────────────────────────
          if (state.status == SessionStatus.active)
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: _RepBadge(repCount: state.lastResult?.repCount ?? 0),
            ),

          // ── Yoga catch-all: low-confidence fallback notice ───────────
          if (state.useRuleBasedFallback)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: IgnorePointer(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 32),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: AppColors.amber.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: AppColors.amber.withValues(alpha: 0.45),
                              width: 1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.info_outline_rounded,
                                color: AppColors.amber, size: 14),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                'Switch to a more specific pose for better guidance',
                                style: TextStyle(
                                    color: AppColors.amber,
                                    fontFamily: AppFonts.body,
                                    fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // ── Ghost mode: no skeleton keyframe yet ─────────────────────
          if (state.ghostMode && state.ghostKeyframe == null)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: IgnorePointer(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Complete a session to unlock Ghost',
                          style: TextStyle(
                              color: AppColors.accent.withValues(alpha: 0.8),
                              fontFamily: AppFonts.body,
                              fontSize: 13),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

          // ── Health disclaimer (one-time, dismissible) ─────────────
          if (_showHealthDisclaimer)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.cardDark,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: AppColors.amber.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.health_and_safety_outlined,
                          color: AppColors.amber, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'FitFlow provides movement guidance only and is not a substitute for professional medical advice.',
                          style: TextStyle(
                              fontFamily: AppFonts.body,
                              fontSize: 12,
                              color: Colors.white
                                  .withValues(alpha: 0.85)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _dismissHealthDisclaimer,
                        child: Icon(Icons.close_rounded,
                            color: AppColors.textDarkSecondary,
                            size: 18),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // ── Bottom panel ──────────────────────────────────────────────
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _BottomPanel(
              state: state,
              onStart: _startSession,
              onEnd: _endSession,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Top bar ─────────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  final AiTrainerState state;
  final VoidCallback onBack;
  final VoidCallback onToggleGhost;
  final VoidCallback onToggleCamera;

  const _TopBar({
    required this.state,
    required this.onBack,
    required this.onToggleGhost,
    required this.onToggleCamera,
  });

  String _formatElapsed(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withValues(alpha: 0.7),
            Colors.transparent,
          ],
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 20),
            onPressed: onBack,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  state.selectedExercise?.name ?? '',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white),
                ),
                if (state.status == SessionStatus.active)
                  Text(
                    _formatElapsed(state.elapsed),
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.7)),
                  ),
              ],
            ),
          ),
          // Ghost toggle
          _IconToggle(
            icon: Icons.person_outline_rounded,
            active: state.ghostMode,
            onTap: onToggleGhost,
          ),
          const SizedBox(width: 4),
          // Camera flip
          IconButton(
            icon: const Icon(Icons.flip_camera_ios_rounded,
                color: Colors.white, size: 22),
            onPressed: onToggleCamera,
          ),
        ],
      ),
    );
  }
}

class _IconToggle extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _IconToggle(
      {required this.icon, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: active
              ? AppColors.accent.withValues(alpha: 0.8)
              : Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

// ── Rep badge ────────────────────────────────────────────────────────────────

class _RepBadge extends StatelessWidget {
  final int repCount;
  const _RepBadge({required this.repCount});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.6), width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$repCount',
              style: TextStyle(
                  fontFamily: AppFonts.heading,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Colors.white),
            ),
            const SizedBox(width: 8),
            Text('reps',
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.7))),
          ],
        ),
      ),
    );
  }
}

// ── Bottom panel ─────────────────────────────────────────────────────────────

class _BottomPanel extends StatelessWidget {
  final AiTrainerState state;
  final VoidCallback onStart;
  final VoidCallback onEnd;

  const _BottomPanel({
    required this.state,
    required this.onStart,
    required this.onEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Colors.black.withValues(alpha: 0.85),
            Colors.transparent,
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, MediaQuery.of(context).padding.bottom + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (state.status == SessionStatus.active) ...[
            _FeedbackPanel(state: state),
            const SizedBox(height: 16),
          ],
          if (state.status == SessionStatus.idle)
            _ReadyPanel(exercise: state.selectedExercise?.name ?? '', onStart: onStart),
          if (state.status == SessionStatus.active)
            _ActiveControls(onEnd: onEnd),
        ],
      ),
    );
  }
}

class _ReadyPanel extends StatelessWidget {
  final String exercise;
  final VoidCallback onStart;
  const _ReadyPanel({required this.exercise, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Ready to start $exercise?',
            style: TextStyle(
                fontFamily: AppFonts.body,
                fontSize: 15,
                color: Colors.white.withValues(alpha: 0.8))),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: onStart,
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start Session'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ),
      ],
    );
  }
}

class _FeedbackPanel extends StatelessWidget {
  final AiTrainerState state;
  const _FeedbackPanel({required this.state});

  Color _scoreColor(double score) {
    if (score >= 80) { return AppColors.primary; }
    if (score >= 60) { return AppColors.amber; }
    return AppColors.coral;
  }

  @override
  Widget build(BuildContext context) {
    final result = state.lastResult;
    final messages = result?.feedbackMessages ?? [];
    final score = result?.formScore ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Form',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 12,
                      color: Colors.white.withValues(alpha: 0.6))),
              const Spacer(),
              Text('${score.round()}',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: _scoreColor(score))),
              Text('/100',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.5))),
            ],
          ),
          if (messages.isNotEmpty) ...[
            const SizedBox(height: 10),
            ...messages.take(2).map((msg) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.arrow_right_rounded,
                          color: AppColors.amber, size: 18),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(msg,
                            style: TextStyle(
                                fontFamily: AppFonts.body,
                                fontSize: 13,
                                color: Colors.white.withValues(alpha: 0.9))),
                      ),
                    ],
                  ),
                )),
          ] else
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('Perfect form — keep it up!',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 13,
                      color: AppColors.primary.withValues(alpha: 0.9))),
            ),
          if (result?.jointAngles.isNotEmpty ?? false) ...[
            const SizedBox(height: 12),
            _AngleRow(angles: result!.jointAngles),
          ],
        ],
      ),
    );
  }
}

class _AngleRow extends StatelessWidget {
  final Map<String, double> angles;
  const _AngleRow({required this.angles});

  @override
  Widget build(BuildContext context) {
    final entries = angles.entries.take(4).toList();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: entries.map((e) {
        return Column(
          children: [
            Text('${e.value.round()}°',
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.white)),
            Text(e.key,
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 10,
                    color: Colors.white.withValues(alpha: 0.5))),
          ],
        );
      }).toList(),
    );
  }
}

class _ActiveControls extends StatelessWidget {
  final VoidCallback onEnd;
  const _ActiveControls({required this.onEnd});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onEnd,
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: const BorderSide(color: Colors.white38),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: const Text('End Session'),
      ),
    );
  }
}
