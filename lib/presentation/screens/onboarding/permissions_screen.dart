import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({super.key});

  Future<void> _requestAll(BuildContext context) async {
    await [
      Permission.camera,
      Permission.microphone,
      Permission.notification,
    ].request();
    if (context.mounted) context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text('One-time setup',
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white)),
              const SizedBox(height: 12),
              Text('FitFlow needs these to work its magic.',
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 16,
                      color: AppColors.textDarkSecondary)),
              const SizedBox(height: 40),
              _PermissionTile(
                icon: Icons.camera_alt_rounded,
                color: AppColors.primary,
                title: 'Camera',
                subtitle: 'Required for real-time pose analysis',
              ),
              const SizedBox(height: 16),
              _PermissionTile(
                icon: Icons.mic_rounded,
                color: AppColors.accent,
                title: 'Microphone',
                subtitle: 'For future audio coaching features',
              ),
              const SizedBox(height: 16),
              _PermissionTile(
                icon: Icons.notifications_rounded,
                color: AppColors.amber,
                title: 'Notifications',
                subtitle: 'Smart workout reminders based on your schedule',
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _requestAll(context),
                  child: const Text('Enable Permissions'),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: () => context.go(AppRoutes.login),
                  child: Text('Skip for now',
                      style: TextStyle(
                          color: AppColors.textDarkSecondary,
                          fontFamily: AppFonts.body)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PermissionTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const _PermissionTile({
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
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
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
                        color: Colors.white,
                        fontSize: 15)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: TextStyle(
                        fontFamily: AppFonts.body,
                        fontSize: 13,
                        color: AppColors.textDarkSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
