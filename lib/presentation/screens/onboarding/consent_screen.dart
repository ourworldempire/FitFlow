import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../providers/app_providers.dart';

class ConsentScreen extends ConsumerWidget {
  const ConsentScreen({super.key});

  static const _consentKey = 'dpdp_consent_v1';

  // Replace with your real GitHub Pages URLs once live
  static const _privacyUrl =
      'https://ritanjayrana.github.io/fitflow/privacy';
  static const _termsUrl =
      'https://ritanjayrana.github.io/fitflow/terms';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.bolt_rounded,
                      color: Colors.white, size: 32),
                ),
                const SizedBox(height: 24),

                // Title
                Text('Before you start',
                    style: TextStyle(
                        fontFamily: AppFonts.heading,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
                const SizedBox(height: 8),
                Text('FitFlow collects the following data on your device:',
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 14,
                        color: AppColors.textDarkSecondary)),
                const SizedBox(height: 24),

                // Data points
                _DataPoint(
                  icon: Icons.videocam_outlined,
                  title: 'Camera (pose detection)',
                  subtitle:
                      'Processed live on your device — never stored or uploaded.',
                ),
                _DataPoint(
                  icon: Icons.fitness_center_rounded,
                  title: 'Workout & form data',
                  subtitle:
                      'Session history, rep counts, form scores — stored locally only.',
                ),
                _DataPoint(
                  icon: Icons.favorite_outline_rounded,
                  title: 'Wellness & nutrition',
                  subtitle:
                      'Mood, sleep, and meals you choose to log — stored locally only.',
                ),
                _DataPoint(
                  icon: Icons.phone_android_rounded,
                  title: 'App preferences',
                  subtitle:
                      'Theme, favourites, onboarding state — stored locally only.',
                ),

                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.lock_outline_rounded,
                          color: AppColors.primary, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Your data never leaves your device. No account, no cloud, no ads.',
                          style: TextStyle(
                              fontFamily: AppFonts.body,
                              fontSize: 13,
                              color: AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Legal links
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _LegalLink('Privacy Policy', _privacyUrl),
                    Text('  ·  ',
                        style: TextStyle(
                            color: AppColors.textDarkSecondary,
                            fontSize: 13)),
                    _LegalLink('Terms of Service', _termsUrl),
                  ],
                ),
                const SizedBox(height: 20),

                // Agree button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _onAgree(context, ref),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text('I Agree — Continue',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            fontWeight: FontWeight.w600,
                            fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 12),

                // Exit button
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => SystemNavigator.pop(),
                    style: TextButton.styleFrom(
                        foregroundColor: AppColors.textDarkSecondary),
                    child: Text('Exit App',
                        style: TextStyle(
                            fontFamily: AppFonts.body, fontSize: 14)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onAgree(BuildContext context, WidgetRef ref) async {
    final prefs = ref.read(sharedPrefsProvider);
    await prefs.setString(
        _consentKey, DateTime.now().toIso8601String());
    if (context.mounted) context.go(AppRoutes.onboarding);
  }
}

class _DataPoint extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _DataPoint(
      {required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.cardDark,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.textDarkSecondary, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white)),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 12,
                        color: AppColors.textDarkSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LegalLink extends StatelessWidget {
  final String label;
  final String url;
  const _LegalLink(this.label, this.url);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(url),
          mode: LaunchMode.externalApplication),
      child: Text(label,
          style: TextStyle(
              fontFamily: AppFonts.body,
              fontSize: 13,
              color: AppColors.primary,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.primary)),
    );
  }
}
