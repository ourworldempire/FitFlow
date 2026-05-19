import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../providers/app_providers.dart';

class WellnessScreen extends ConsumerWidget {
  const WellnessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: const Text('Wellness'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _MoodCheckIn(),
            const SizedBox(height: 20),
            _SleepCard(),
            const SizedBox(height: 20),
            const _WellnessTile(
              icon: Icons.air_rounded,
              color: AppColors.accent,
              title: 'Breathing Exercise',
              subtitle: '4-7-8 technique · 5 minutes',
            ),
            const SizedBox(height: 12),
            const _WellnessTile(
              icon: Icons.self_improvement_rounded,
              color: AppColors.primary,
              title: 'Guided Meditation',
              subtitle: 'Focus & clarity · 10 minutes',
            ),
          ],
        ),
      ),
    );
  }
}

// ── Mood Check-In ─────────────────────────────────────────────────────────────

class _MoodCheckIn extends ConsumerWidget {
  static const _emojis = ['😴', '😐', '🙂', '😊', '🔥'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moodLog = ref.watch(todayMoodProvider);
    final selected = moodLog?.moodScore;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("How's your energy today?",
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                      color: Colors.white)),
              const Spacer(),
              if (selected != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12)),
                  child: Text('Logged',
                      style: TextStyle(
                          fontFamily: AppFonts.body,
                          fontSize: 11,
                          color: AppColors.primary)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_emojis.length, (i) {
              final score = i + 1;
              final isSelected = selected == score;
              return GestureDetector(
                onTap: () =>
                    ref.read(todayMoodProvider.notifier).log(score),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary.withValues(alpha: 0.2)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    border: isSelected
                        ? Border.all(color: AppColors.primary, width: 1.5)
                        : null,
                  ),
                  child: Center(
                      child: Text(_emojis[i],
                          style: TextStyle(
                              fontSize: isSelected ? 30 : 26))),
                ),
              );
            }),
          ),
          if (selected != null) ...[
            const SizedBox(height: 12),
            Center(
              child: Text(
                _moodLabel(selected),
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 13,
                    color: AppColors.textDarkSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _moodLabel(int score) {
    const labels = ['Low energy', 'Neutral', 'Good', 'Great', 'On fire!'];
    return labels[(score - 1).clamp(0, 4)];
  }
}

// ── Sleep Card ────────────────────────────────────────────────────────────────

class _SleepCard extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hours = ref.watch(sleepProvider);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          const Icon(Icons.bedtime_rounded, color: AppColors.accent, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Last Night',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 12,
                        color: AppColors.textDarkSecondary)),
                const SizedBox(height: 4),
                hours == null
                    ? Text('Not logged',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            fontSize: 16,
                            color: AppColors.textDarkSecondary))
                    : Text(_formatHours(hours),
                        style: TextStyle(
                            fontFamily: AppFonts.heading,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _showSleepPicker(context, ref, hours),
            child: Text(hours == null ? 'Log' : 'Edit',
                style: TextStyle(
                    fontFamily: AppFonts.body, color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  String _formatHours(double h) {
    final whole = h.floor();
    final mins = ((h - whole) * 60).round();
    return mins == 0 ? '${whole}h' : '${whole}h ${mins}min';
  }

  void _showSleepPicker(BuildContext context, WidgetRef ref, double? current) {
    double selected = current ?? 7.0;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardDark,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.textDarkSecondary.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 20),
              Text('Hours slept',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              const SizedBox(height: 8),
              Text('${selected.toStringAsFixed(1)}h',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accent)),
              Slider(
                value: selected,
                min: 0,
                max: 12,
                divisions: 24,
                activeColor: AppColors.accent,
                inactiveColor: AppColors.surfaceDark,
                onChanged: (v) => setModal(() => selected = v),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(sleepProvider.notifier).log(selected);
                    Navigator.pop(ctx);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: Text('Save',
                      style: TextStyle(
                          fontFamily: AppFonts.body,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Wellness Tile ─────────────────────────────────────────────────────────────

class _WellnessTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  const _WellnessTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
                Text(subtitle,
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 13,
                        color: AppColors.textDarkSecondary)),
              ],
            ),
          ),
          const Icon(Icons.play_arrow_rounded,
              color: AppColors.textDarkSecondary),
        ],
      ),
    );
  }
}
