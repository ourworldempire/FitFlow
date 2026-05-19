import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../../data/models/workout_session_model.dart';
import '../../providers/app_providers.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionsAsync = ref.watch(recentSessionsProvider);

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: const Text('Progress'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
      body: sessionsAsync.when(
        loading: () =>
            const Center(child: CircularProgressIndicator(color: AppColors.primary)),
        error: (e, _) =>
            Center(child: Text('Error loading data', style: TextStyle(color: AppColors.coral))),
        data: (sessions) => _ProgressBody(sessions: sessions),
      ),
    );
  }
}

class _ProgressBody extends StatelessWidget {
  final List<WorkoutSessionModel> sessions;
  const _ProgressBody({required this.sessions});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FormScoreChart(sessions: sessions),
          const SizedBox(height: 24),
          _PersonalRecords(sessions: sessions),
          const SizedBox(height: 24),
          const _PostureHeatmapCard(),
          const SizedBox(height: 24),
          Text('Session History',
              style: TextStyle(
                  fontFamily: AppFonts.heading,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          const SizedBox(height: 16),
          if (sessions.isEmpty)
            _EmptyState()
          else
            ...sessions.take(10).map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _SessionTile(session: s),
                )),
        ],
      ),
    );
  }
}

// ── Form Score Chart ─────────────────────────────────────────────────────────

class _FormScoreChart extends StatelessWidget {
  final List<WorkoutSessionModel> sessions;
  const _FormScoreChart({required this.sessions});

  List<FlSpot> get _spots {
    if (sessions.isEmpty) { return []; }
    final recent = sessions.reversed.take(7).toList();
    return recent.asMap().entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.formScore))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final spots = _spots;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Form Score',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              const Spacer(),
              Text('Last ${spots.length} sessions',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 12,
                      color: AppColors.textDarkSecondary)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 140,
            child: spots.isEmpty
                ? Center(
                    child: Text('Complete sessions to see your chart',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            color: AppColors.textDarkSecondary)))
                : LineChart(LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: spots,
                        isCurved: true,
                        color: AppColors.primary,
                        barWidth: 3,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, pct, bar, idx) =>
                              FlDotCirclePainter(
                                  radius: 4,
                                  color: AppColors.primary,
                                  strokeWidth: 2,
                                  strokeColor: AppColors.bgDark),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: AppColors.primary.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                    minY: 0,
                    maxY: 100,
                  )),
          ),
        ],
      ),
    );
  }
}

// ── Personal Records ─────────────────────────────────────────────────────────

class _PersonalRecords extends StatelessWidget {
  final List<WorkoutSessionModel> sessions;
  const _PersonalRecords({required this.sessions});

  Map<String, double> get _bestByExercise {
    final map = <String, double>{};
    for (final s in sessions) {
      if (!map.containsKey(s.exerciseId) || s.formScore > map[s.exerciseId]!) {
        map[s.exerciseId] = s.formScore;
      }
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final bests = _bestByExercise;
    if (bests.isEmpty) { return const SizedBox.shrink(); }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Personal Records',
            style: TextStyle(
                fontFamily: AppFonts.heading,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white)),
        const SizedBox(height: 16),
        ...bests.entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _RecordRow(exerciseId: e.key, score: e.value),
            )),
      ],
    );
  }
}

class _RecordRow extends StatelessWidget {
  final String exerciseId;
  final double score;
  const _RecordRow({required this.exerciseId, required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const Icon(Icons.emoji_events_rounded,
              color: AppColors.amber, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              exerciseId[0].toUpperCase() + exerciseId.substring(1).replaceAll('_', ' '),
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 14,
                  color: Colors.white),
            ),
          ),
          Text('${score.round()}',
              style: TextStyle(
                  fontFamily: AppFonts.heading,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary)),
          Text('/100',
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 12,
                  color: AppColors.textDarkSecondary)),
        ],
      ),
    );
  }
}

// ── Posture Heatmap ──────────────────────────────────────────────────────────

class _PostureHeatmapCard extends ConsumerWidget {
  const _PostureHeatmapCard();

  static const _joints = [
    ('Knee',     'knee'),
    ('Hip',      'hip'),
    ('Spine',    'spine'),
    ('Shoulder', 'shoulder'),
    ('Elbow',    'elbow'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heatmapAsync = ref.watch(jointHeatmapProvider);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Posture Heatmap',
              style: TextStyle(
                  fontFamily: AppFonts.heading,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          const SizedBox(height: 4),
          Text('Joint accuracy across all sessions',
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 13,
                  color: AppColors.textDarkSecondary)),
          const SizedBox(height: 20),
          heatmapAsync.when(
            loading: () => const SizedBox(
              height: 56,
              child: Center(
                  child: CircularProgressIndicator(
                      color: AppColors.primary, strokeWidth: 2)),
            ),
            error: (e, st) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _joints
                  .map((j) => _JointDot(label: j.$1, score: 0.5))
                  .toList(),
            ),
            data: (heatmap) {
              final hasData = heatmap.isNotEmpty;
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _joints.map((j) {
                      final score = hasData
                          ? (heatmap[j.$2] ?? 0.5)
                          : 0.5;
                      return _JointDot(label: j.$1, score: score);
                    }).toList(),
                  ),
                  if (!hasData) ...[
                    const SizedBox(height: 12),
                    Center(
                      child: Text(
                          'Complete sessions to populate the heatmap',
                          style: TextStyle(
                              fontFamily: AppFonts.body,
                              fontSize: 12,
                              color: AppColors.textDarkSecondary)),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _JointDot extends StatelessWidget {
  final String label;
  final double score;
  const _JointDot({required this.label, required this.score});

  Color get _color {
    if (score >= 0.8) { return AppColors.primary; }
    if (score >= 0.6) { return AppColors.amber; }
    return AppColors.coral;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
              color: _color.withValues(alpha: score * 0.7 + 0.15),
              shape: BoxShape.circle),
          child: Center(
            child: Text('${(score * 100).round()}',
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.white)),
          ),
        ),
        const SizedBox(height: 6),
        Text(label,
            style: TextStyle(
                fontFamily: AppFonts.body,
                fontSize: 10,
                color: AppColors.textDarkSecondary)),
      ],
    );
  }
}

// ── Session Tile ─────────────────────────────────────────────────────────────

class _SessionTile extends StatelessWidget {
  final WorkoutSessionModel session;
  const _SessionTile({required this.session});

  String _label() {
    final id = session.exerciseId;
    return id[0].toUpperCase() + id.substring(1).replaceAll('_', ' ');
  }

  String _dateLabel() {
    final d = session.startTime;
    final now = DateTime.now();
    final diff = now.difference(d).inDays;
    if (diff == 0) { return 'Today'; }
    if (diff == 1) { return 'Yesterday'; }
    return '$diff days ago';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text('${session.formScore.round()}',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_label(),
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
                Text(
                  session.reps > 0
                      ? '${session.reps} reps · ${_dateLabel()}'
                      : _dateLabel(),
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 12,
                      color: AppColors.textDarkSecondary),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded,
              color: AppColors.textDarkSecondary),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
          color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Icon(Icons.bar_chart_rounded,
              color: AppColors.textDarkSecondary.withValues(alpha: 0.4), size: 48),
          const SizedBox(height: 16),
          Text('No sessions yet',
              style: TextStyle(
                  fontFamily: AppFonts.heading,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDarkSecondary)),
          const SizedBox(height: 8),
          Text('Start a session in the AI Trainer to see your progress here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 13,
                  color: AppColors.textDarkSecondary)),
        ],
      ),
    );
  }
}
