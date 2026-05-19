import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/onboarding/consent_screen.dart';
import 'presentation/screens/onboarding/splash_screen.dart';
import 'presentation/screens/onboarding/onboarding_screen.dart';
import 'presentation/screens/onboarding/permissions_screen.dart';
import 'presentation/screens/onboarding/login_screen.dart';
import 'presentation/screens/onboarding/signup_screen.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/ai_trainer/ai_trainer_screen.dart';
import 'presentation/screens/workouts/workouts_screen.dart';
import 'presentation/screens/nutrition/nutrition_screen.dart';
import 'presentation/screens/wellness/wellness_screen.dart';
import 'presentation/screens/progress/progress_screen.dart';
import 'presentation/screens/settings/settings_screen.dart';
import 'presentation/screens/ai_trainer/session_summary_screen.dart';
import 'presentation/providers/ai_trainer_state.dart';
import 'presentation/providers/app_providers.dart';

final _router = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(path: AppRoutes.splash,       builder: (ctx, _) => const SplashScreen()),
    GoRoute(path: AppRoutes.consent,      builder: (ctx, _) => const ConsentScreen()),
    GoRoute(path: AppRoutes.onboarding,   builder: (ctx, _) => const OnboardingScreen()),
    GoRoute(path: AppRoutes.permissions,  builder: (ctx, _) => const PermissionsScreen()),
    GoRoute(path: AppRoutes.login,        builder: (ctx, _) => const LoginScreen()),
    GoRoute(path: AppRoutes.signup,       builder: (ctx, _) => const SignupScreen()),
    GoRoute(path: AppRoutes.home,         builder: (ctx, _) => const HomeScreen()),
    GoRoute(path: AppRoutes.aiTrainer,    builder: (ctx, _) => const AiTrainerScreen()),
    GoRoute(path: AppRoutes.workouts,     builder: (ctx, _) => const WorkoutsScreen()),
    GoRoute(path: AppRoutes.nutrition,    builder: (ctx, _) => const NutritionScreen()),
    GoRoute(path: AppRoutes.wellness,     builder: (ctx, _) => const WellnessScreen()),
    GoRoute(path: AppRoutes.progress,     builder: (ctx, _) => const ProgressScreen()),
    GoRoute(path: AppRoutes.settings,     builder: (ctx, _) => const SettingsScreen()),
    GoRoute(
      path: AppRoutes.sessionSummary,
      builder: (ctx, state) =>
          SessionSummaryScreen(data: state.extra! as SessionSummaryData),
    ),
  ],
);

class FitFlowApp extends ConsumerWidget {
  const FitFlowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'FitFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeProvider),
      routerConfig: _router,
    );
  }
}
