import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../providers/ai_trainer_provider.dart';
import '../../providers/ai_trainer_state.dart';

class SessionSummaryScreen extends ConsumerWidget {
  final SessionSummaryData data;
  const SessionSummaryScreen({super.key, required this.data});

  String _formatDuration(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Color _scoreColor(double score) {
    if (score >= 80) { return AppColors.primary; }
    if (score >= 60) { return AppColors.amber; }
    return AppColors.coral;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = _scoreColor(data.formScore);

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text('Session Complete',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
              Text(data.exerciseName,
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 15,
                      color: AppColors.textDarkSecondary)),
              const SizedBox(height: 32),

              // ── Score ring ────────────────────────────────────────────
              _ScoreRing(score: data.formScore, color: color),
              const SizedBox(height: 32),

              // ── Stats row ─────────────────────────────────────────────
              Row(
                children: [
                  _StatCard(
                      label: 'Reps',
                      value: '${data.repCount}',
                      icon: Icons.repeat_rounded,
                      color: AppColors.primary),
                  const SizedBox(width: 12),
                  _StatCard(
                      label: 'Duration',
                      value: _formatDuration(data.durationSeconds),
                      icon: Icons.timer_rounded,
                      color: AppColors.accent),
                ],
              ),
              const SizedBox(height: 24),

              // ── Joint breakdown ───────────────────────────────────────
              if (data.jointAngles.isNotEmpty) ...[
                Text('Joint Breakdown',
                    style: TextStyle(
                        fontFamily: AppFonts.heading,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
                const SizedBox(height: 16),
                _JointBreakdown(angles: data.jointAngles),
                const SizedBox(height: 24),
              ],

              // ── Aria summary ──────────────────────────────────────────
              _AriaSummary(data: data),
              const SizedBox(height: 32),

              // ── Actions ───────────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(aiTrainerProvider.notifier).reset();
                    context.go(AppRoutes.aiTrainer);
                  },
                  child: const Text('Train Again'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    ref.read(aiTrainerProvider.notifier).reset();
                    context.go(AppRoutes.home);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Back to Home'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Score ring ───────────────────────────────────────────────────────────────

class _ScoreRing extends StatelessWidget {
  final double score;
  final Color color;
  const _ScoreRing({required this.score, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            height: 100,
            child: PieChart(
              PieChartData(
                startDegreeOffset: -90,
                sectionsSpace: 0,
                centerSpaceRadius: 32,
                sections: [
                  PieChartSectionData(
                    value: score,
                    color: color,
                    radius: 12,
                    showTitle: false,
                  ),
                  PieChartSectionData(
                    value: 100 - score,
                    color: AppColors.surfaceDark,
                    radius: 12,
                    showTitle: false,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${score.round()}',
                    style: TextStyle(
                        fontFamily: AppFonts.heading,
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        color: color,
                        height: 1)),
                Text('/ 100',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 14,
                        color: AppColors.textDarkSecondary)),
                const SizedBox(height: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _scoreLabel(score),
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: color),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _scoreLabel(double s) {
    if (s >= 85) { return 'Excellent'; }
    if (s >= 70) { return 'Good'; }
    if (s >= 55) { return 'Fair'; }
    return 'Needs Work';
  }
}

// ── Stat card ────────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard(
      {required this.label,
      required this.value,
      required this.icon,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: AppColors.cardDark,
            borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 10),
            Text(value,
                style: TextStyle(
                    fontFamily: AppFonts.heading,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white)),
            Text(label,
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 12,
                    color: AppColors.textDarkSecondary)),
          ],
        ),
      ),
    );
  }
}

// ── Joint breakdown ──────────────────────────────────────────────────────────

class _JointBreakdown extends StatelessWidget {
  final Map<String, double> angles;
  const _JointBreakdown({required this.angles});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: angles.entries.map((e) {
          final pct = (e.value / 180).clamp(0.0, 1.0);
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.key[0].toUpperCase() + e.key.substring(1),
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            fontSize: 13,
                            color: Colors.white)),
                    Text('${e.value.round()}°',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textDarkSecondary)),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: pct,
                    minHeight: 6,
                    backgroundColor: AppColors.surfaceDark,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Aria summary card ────────────────────────────────────────────────────────

class _AriaSummary extends StatelessWidget {
  final SessionSummaryData data;
  const _AriaSummary({required this.data});

  String _buildSummary() {
    if (data.formScore >= 85) {
      return 'Outstanding session. Your ${data.exerciseName.toLowerCase()} form is on point — ${data.repCount} reps logged.';
    }
    if (data.formScore >= 70) {
      return 'Solid work on the ${data.exerciseName.toLowerCase()}. A few joint angles to dial in — check the breakdown above.';
    }
    return 'Every session counts. Focus on the joint feedback and your ${data.exerciseName.toLowerCase()} form will improve fast.';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.auto_awesome_rounded,
                color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Aria says',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 11,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 6),
                Text(_buildSummary(),
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 14,
                        color: Colors.white,
                        height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
