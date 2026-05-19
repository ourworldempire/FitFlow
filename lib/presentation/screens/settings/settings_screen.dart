import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/constants/app_routes.dart';
import '../../../data/datasources/local/isar_service.dart';
import '../../../data/models/user_model.dart';
import '../../providers/app_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userProfileProvider);
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            userAsync.when(
              loading: () => const SizedBox(
                  height: 90,
                  child: Center(
                      child: CircularProgressIndicator(
                          color: AppColors.primary))),
              error: (e, st) => const _ProfileHeader(user: null),
              data: (user) => _ProfileHeader(user: user),
            ),
            const SizedBox(height: 24),
            _SectionLabel('Preferences'),
            _SettingsTile(
              icon: Icons.straighten_rounded,
              label: 'Units',
              trailing: 'Metric',
            ),
            _DarkModeTile(isDark: isDark, ref: ref),
            _SettingsTile(
              icon: Icons.notifications_rounded,
              label: 'Notifications',
              isSwitch: true,
              switchValue: true,
              onToggle: (v) {},
            ),
            const SizedBox(height: 24),
            _SectionLabel('Account'),
            _SettingsTile(
              icon: Icons.person_rounded,
              label: 'Edit Profile',
              onTap: () => userAsync.whenData((user) =>
                  _showEditProfile(context, ref, user)),
            ),
            _SettingsTile(
              icon: Icons.lock_rounded,
              label: 'Change Password',
            ),
            _SettingsTile(
              icon: Icons.delete_forever_rounded,
              label: 'Delete My Account & Data',
              labelColor: AppColors.coral,
              onTap: () => _confirmDelete(context, ref),
            ),
            const SizedBox(height: 24),
            _SectionLabel('About'),
            const _SettingsTile(
              icon: Icons.info_rounded,
              label: 'Version',
              trailing: '1.0.0',
            ),
            const _SettingsTile(
              icon: Icons.privacy_tip_rounded,
              label: 'Privacy Policy',
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.coral,
                      side: const BorderSide(color: AppColors.coral),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14)),
                  onPressed: () => context.go(AppRoutes.login),
                  child: const Text('Sign Out'),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        title: Text('Delete all data?',
            style: TextStyle(
                fontFamily: AppFonts.heading,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white)),
        content: Text(
          'This permanently deletes all your workouts, nutrition logs, mood entries, and preferences. This cannot be undone.',
          style: TextStyle(
              fontFamily: AppFonts.body,
              fontSize: 14,
              color: AppColors.textDarkSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    color: AppColors.textDarkSecondary)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _deleteAllData(context, ref);
            },
            child: Text('Delete Everything',
                style: TextStyle(
                    fontFamily: AppFonts.body,
                    color: AppColors.coral,
                    fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteAllData(BuildContext context, WidgetRef ref) async {
    final prefs = ref.read(sharedPrefsProvider);
    await IsarService.instance
        .writeTxn(() => IsarService.instance.clear());
    await prefs.clear();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All your data has been deleted.')),
      );
      context.go(AppRoutes.onboarding);
    }
  }

  void _showEditProfile(
      BuildContext context, WidgetRef ref, UserModel user) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardDark,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _EditProfileSheet(
        user: user,
        onSave: (name, level) async {
          final repo = ref.read(userRepositoryProvider);
          user.name = name;
          user.fitnessLevel = level;
          await repo.save(user);
          ref.invalidate(userProfileProvider);
          if (ctx.mounted) { Navigator.pop(ctx); }
        },
      ),
    );
  }
}

// ── Profile Header ────────────────────────────────────────────────────────────

class _ProfileHeader extends StatelessWidget {
  final UserModel? user;
  const _ProfileHeader({required this.user});

  @override
  Widget build(BuildContext context) {
    final name = user?.name ?? 'User';
    final level = user?.fitnessLevel ?? 'beginner';
    final cap = '${level[0].toUpperCase()}${level.substring(1)}';

    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.primary.withValues(alpha: 0.2),
            child: const Icon(Icons.person_rounded,
                color: AppColors.primary, size: 36),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: TextStyle(
                      fontFamily: AppFonts.heading,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              Text(cap,
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 13,
                      color: AppColors.textDarkSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Dark Mode Tile ────────────────────────────────────────────────────────────

class _DarkModeTile extends StatelessWidget {
  final bool isDark;
  final WidgetRef ref;
  const _DarkModeTile({required this.isDark, required this.ref});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
          isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
          color: AppColors.textDarkSecondary,
          size: 22),
      title: Text('Dark Mode',
          style: TextStyle(
              fontFamily: AppFonts.body, fontSize: 15, color: Colors.white)),
      trailing: Switch(
          value: isDark,
          onChanged: (_) =>
              ref.read(themeModeProvider.notifier).toggle(),
          activeThumbColor: AppColors.primary),
      onTap: () => ref.read(themeModeProvider.notifier).toggle(),
    );
  }
}

// ── Section Label ─────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Text(label,
          style: TextStyle(
              fontFamily: AppFonts.body,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textDarkSecondary,
              letterSpacing: 0.8)),
    );
  }
}

// ── Settings Tile ─────────────────────────────────────────────────────────────

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? labelColor;
  final String? trailing;
  final bool isSwitch;
  final bool switchValue;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onToggle;

  const _SettingsTile({
    required this.icon,
    required this.label,
    this.labelColor,
    this.trailing,
    this.isSwitch = false,
    this.switchValue = false,
    this.onTap,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textDarkSecondary, size: 22),
      title: Text(label,
          style: TextStyle(
              fontFamily: AppFonts.body,
              fontSize: 15,
              color: labelColor ?? Colors.white)),
      trailing: isSwitch
          ? Switch(
              value: switchValue,
              onChanged: onToggle ?? (_) {},
              activeThumbColor: AppColors.primary)
          : trailing != null
              ? Text(trailing!,
                  style: TextStyle(
                      fontFamily: AppFonts.body,
                      fontSize: 14,
                      color: AppColors.textDarkSecondary))
              : const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textDarkSecondary),
      onTap: onTap,
    );
  }
}

// ── Edit Profile Sheet ────────────────────────────────────────────────────────

class _EditProfileSheet extends StatefulWidget {
  final UserModel user;
  final Future<void> Function(String name, String level) onSave;
  const _EditProfileSheet({required this.user, required this.onSave});

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  late final TextEditingController _nameCtrl;
  late String _level;
  bool _saving = false;

  static const _levels = ['beginner', 'intermediate', 'advanced'];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.user.name);
    _level = widget.user.fitnessLevel;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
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
          Text('Edit Profile',
              style: TextStyle(
                  fontFamily: AppFonts.heading,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white)),
          const SizedBox(height: 20),
          TextFormField(
            controller: _nameCtrl,
            style: const TextStyle(color: Colors.white, fontFamily: AppFonts.body),
            decoration: InputDecoration(
              labelText: 'Name',
              labelStyle: TextStyle(
                  fontFamily: AppFonts.body,
                  color: AppColors.textDarkSecondary),
              filled: true,
              fillColor: AppColors.bgDark,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            ),
          ),
          const SizedBox(height: 16),
          Text('Fitness Level',
              style: TextStyle(
                  fontFamily: AppFonts.body,
                  fontSize: 13,
                  color: AppColors.textDarkSecondary)),
          const SizedBox(height: 8),
          Row(
            children: _levels.map((l) {
              final selected = l == _level;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _level = l),
                  child: Container(
                    margin: EdgeInsets.only(
                        right: l == _levels.last ? 0 : 8),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primary
                          : AppColors.bgDark,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        '${l[0].toUpperCase()}${l.substring(1)}',
                        style: TextStyle(
                            fontFamily: AppFonts.body,
                            fontSize: 13,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: selected
                                ? Colors.white
                                : AppColors.textDarkSecondary),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saving
                  ? null
                  : () async {
                      if (_nameCtrl.text.trim().isEmpty) { return; }
                      setState(() => _saving = true);
                      await widget.onSave(
                          _nameCtrl.text.trim(), _level);
                    },
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              child: _saving
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2))
                  : Text('Save',
                      style: TextStyle(
                          fontFamily: AppFonts.body,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
