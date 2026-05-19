import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';

class _OnboardingPage {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  const _OnboardingPage(
      {required this.title,
      required this.subtitle,
      required this.icon,
      required this.iconColor});
}

const _pages = [
  _OnboardingPage(
    title: 'Real-Time AI Coaching',
    subtitle:
        'Your camera becomes a personal trainer. Get instant feedback on your form as you move.',
    icon: Icons.camera_alt_rounded,
    iconColor: AppColors.primary,
  ),
  _OnboardingPage(
    title: 'Track Every Rep',
    subtitle:
        'Invisible rep counting, joint angle analysis, and session history — all automatic.',
    icon: Icons.analytics_rounded,
    iconColor: AppColors.accent,
  ),
  _OnboardingPage(
    title: 'Improve Over Time',
    subtitle:
        'Ghost Mode shows your best-ever form live. See exactly how to beat your personal best.',
    icon: Icons.trending_up_rounded,
    iconColor: AppColors.amber,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  int _page = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < _pages.length - 1) {
      _ctrl.nextPage(
          duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
    } else {
      context.go(AppRoutes.permissions);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _ctrl,
                onPageChanged: (i) => setState(() => _page = i),
                itemCount: _pages.length,
                itemBuilder: (_, i) => _PageContent(page: _pages[i]),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (i) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: _page == i ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _page == i
                              ? AppColors.primary
                              : AppColors.textDarkSecondary.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _next,
                      child: Text(
                          _page < _pages.length - 1 ? 'Next' : 'Get Started'),
                    ),
                  ),
                  if (_page < _pages.length - 1) ...[
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => context.go(AppRoutes.permissions),
                      child: Text('Skip',
                          style: TextStyle(
                              color: AppColors.textDarkSecondary,
                              fontFamily: AppFonts.body)),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PageContent extends StatelessWidget {
  final _OnboardingPage page;
  const _PageContent({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: page.iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(36),
            ),
            child: Icon(page.icon, color: page.iconColor, size: 64),
          ),
          const SizedBox(height: 40),
          Text(page.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.heading,
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              )),
          const SizedBox(height: 16),
          Text(page.subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.body,
                fontSize: 16,
                height: 1.6,
                color: AppColors.textDarkSecondary,
              )),
        ],
      ),
    );
  }
}
