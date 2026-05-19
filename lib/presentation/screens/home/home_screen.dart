import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../../services/body_clock_service.dart';
import '../../../services/micro_challenge_service.dart';
import '../../providers/ai_trainer_provider.dart';
import '../../providers/app_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProfileProvider);
    final sessionsAsync = ref.watch(recentSessionsProvider);
    final streakAsync = ref.watch(currentStreakProvider);
    final weeklyAsync = ref.watch(weeklySessionCountProvider);
    final challenge = ref.watch(todayChallengeProvider);
    final exercisesAsync = ref.watch(exercisesProvider);

    // Seed micro-challenge once exercises load if none exists
    ref.listen(exercisesProvider, (prev, next) {
      next.whenData((exercises) {
        if (challenge == null && exercises.isNotEmpty) {
          final generated = MicroChallengeService.generateForToday(exercises);
          ref.read(todayChallengeProvider.notifier).setChallenge(generated);
        }
      });
    });

    final greeting = _greeting();
    final userName = userAsync.when(
      data: (u) => u.name,
      loading: () => '',
      error: (e, st) => 'there',
    );

    final bodyClockNudge = sessionsAsync.when(
      data: (s) => BodyClockService.getNudgeMessage(s),
      loading: () => null,
      error: (e, st) => null,
    );

    final avgForm = sessionsAsync.when(
      data: (s) {
        if (s.isEmpty) { return 0.0; }
        return s.map((e) => e.formScore).reduce((a, b) => a + b) / s.length;
      },
      loading: () => 0.0,
      error: (e, st) => 0.0,
    );

    final challengeDesc = challenge?.description ??
        exercisesAsync.when(
          data: (exercises) => exercises.isEmpty
              ? 'Complete a session to get your challenge'
              : MicroChallengeService.generateForToday(exercises).description,
          loading: () => 'Loading challenge…',
          error: (e, st) => 'Complete a session to get your challenge',
        ) ?? 'Complete a session to get your challenge';

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      bottomNavigationBar: const _BottomNav(currentIndex: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(greeting: greeting, name: userName),
              if (bodyClockNudge != null) ...[
                const SizedBox(height: 12),
                _NudgeBanner(message: bodyClockNudge),
              ],
              const SizedBox(height: 24),
              _StreakRow(
                streakAsync: streakAsync,
                weeklyAsync: weeklyAsync,
                avgForm: avgForm,
              ),
              const SizedBox(height: 24),
              const _AiTrainerCard(),
              const SizedBox(height: 24),
              _MicroChallengeCard(
                description: challengeDesc,
                completed: challenge?.completed ?? false,
                onComplete: challenge != null && !(challenge.completed)
                    ? () => ref
                        .read(todayChallengeProvider.notifier)
                        .complete(80)
                    : null,
              ),
              const SizedBox(height: 24),
              Text('Quick Actions',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              const SizedBox(height: 16),
              const _QuickActionsGrid(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) { return 'Good morning,'; }
    if (hour < 17) { return 'Good afternoon,'; }
    return 'Good evening,';
  }
}

// ── Header ────────────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final String greeting;
  final String name;
  const _Header({required this.greeting, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting,
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 14,
                      color: AppColors.textDarkSecondary)),
              Text(name.isEmpty ? '…' : name,
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
            ],
          ),
        ),
        IconButton(
          onPressed: () => context.go(AppRoutes.settings),
          icon: const Icon(Icons.settings_outlined, color: Colors.white),
        ),
      ],
    );
  }
}

// ── Body Clock Nudge ──────────────────────────────────────────────────────────

class _NudgeBanner extends StatelessWidget {
  final String message;
  const _NudgeBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          const Icon(Icons.schedule_rounded, color: AppColors.accent, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message,
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 13,
                    color: AppColors.accent)),
          ),
        ],
      ),
    );
  }
}

// ── Streak Row ────────────────────────────────────────────────────────────────

class _StreakRow extends StatelessWidget {
  final AsyncValue<int> streakAsync;
  final AsyncValue<int> weeklyAsync;
  final double avgForm;
  const _StreakRow({
    required this.streakAsync,
    required this.weeklyAsync,
    required this.avgForm,
  });

  @override
  Widget build(BuildContext context) {
    final streak = streakAsync.when(
        data: (v) => '$v day${v == 1 ? '' : 's'}',
        loading: () => '—',
        error: (e, st) => '0 days');
    final weekly = weeklyAsync.when(
        data: (v) => '$v session${v == 1 ? '' : 's'}',
        loading: () => '—',
        error: (e, st) => '0 sessions');
    final form = avgForm > 0 ? '${avgForm.round()} avg form' : 'No sessions';

    return Row(
      children: [
        _StatChip(label: streak, icon: Icons.local_fire_department_rounded, color: AppColors.amber),
        const SizedBox(width: 12),
        _StatChip(label: weekly, icon: Icons.fitness_center_rounded, color: AppColors.primary),
        const SizedBox(width: 12),
        _StatChip(label: form, icon: Icons.star_rounded, color: AppColors.accent),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  const _StatChip({required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(label,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontSize: 11,
                    color: AppColors.textDarkSecondary)),
          ],
        ),
      ),
    );
  }
}

// ── AI Trainer Card ───────────────────────────────────────────────────────────

class _AiTrainerCard extends StatelessWidget {
  const _AiTrainerCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(AppRoutes.aiTrainer),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, Color(0xFF0D7A5A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('AI Trainer',
                      style: TextStyle(
                          fontFamily: AppFonts.body,
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.8))),
                  const SizedBox(height: 6),
                  Text('Start a session',
                      style: TextStyle(
                          fontFamily: AppFonts.heading,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Colors.white)),
                  const SizedBox(height: 8),
                  Text('Real-time pose analysis with Aria',
                      style: TextStyle(
                          fontFamily: AppFonts.body,
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.8))),
                ],
              ),
            ),
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.camera_alt_rounded,
                  color: Colors.white, size: 28),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Micro-Challenge Card ──────────────────────────────────────────────────────

class _MicroChallengeCard extends StatelessWidget {
  final String description;
  final bool completed;
  final VoidCallback? onComplete;
  const _MicroChallengeCard({
    required this.description,
    required this.completed,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: completed
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.accent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: (completed ? AppColors.primary : AppColors.accent)
                  .withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              completed ? Icons.check_circle_rounded : Icons.bolt_rounded,
              color: completed ? AppColors.primary : AppColors.accent,
              size: 26,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Today's Challenge",
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 12,
                        color: AppColors.textDarkSecondary)),
                const SizedBox(height: 4),
                Text(description,
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: completed
                            ? AppColors.textDarkSecondary
                            : Colors.white)),
              ],
            ),
          ),
          if (completed)
            const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(Icons.verified_rounded,
                  color: AppColors.primary, size: 20),
            )
          else if (onComplete != null)
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textDarkSecondary),
        ],
      ),
    );
  }
}

// ── Quick Actions Grid ────────────────────────────────────────────────────────

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid();

  @override
  Widget build(BuildContext context) {
    const actions = [
      (Icons.fitness_center_rounded, 'Workouts', AppColors.primary, AppRoutes.workouts),
      (Icons.restaurant_menu_rounded, 'Nutrition', AppColors.amber, AppRoutes.nutrition),
      (Icons.spa_rounded, 'Wellness', AppColors.accent, AppRoutes.wellness),
      (Icons.bar_chart_rounded, 'Progress', AppColors.coral, AppRoutes.progress),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: actions
          .map((a) => _ActionTile(icon: a.$1, label: a.$2, color: a.$3, route: a.$4))
          .toList(),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final String route;
  const _ActionTile(
      {required this.icon,
      required this.label,
      required this.color,
      required this.route});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(route),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 26),
            Text(label,
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

// ── Bottom Nav ────────────────────────────────────────────────────────────────

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  const _BottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      backgroundColor: AppColors.cardDark,
      selectedIndex: currentIndex,
      onDestinationSelected: (i) {
        const routes = [
          AppRoutes.home,
          AppRoutes.workouts,
          AppRoutes.aiTrainer,
          AppRoutes.progress,
          AppRoutes.settings,
        ];
        context.go(routes[i]);
      },
      destinations: const [
        NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home'),
        NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center_rounded),
            label: 'Workouts'),
        NavigationDestination(
            icon: Icon(Icons.camera_alt_outlined),
            selectedIcon: Icon(Icons.camera_alt_rounded),
            label: 'Train'),
        NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'Progress'),
        NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile'),
      ],
    );
  }
}
