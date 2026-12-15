import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../core/theme/pmcc_theme.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../authentication/presentation/login_screen.dart';
import '../../authentication/presentation/providers/auth_providers.dart';
import '../../notifications/presentation/notifications_screen.dart';
import 'widgets/about_church_sheet.dart';

final pushNotificationsEnabledProvider = StateProvider<bool>((ref) => true);
final dailyDevotionAlertsProvider = StateProvider<bool>((ref) => true);
final isDarkModeProvider = StateProvider<bool>((ref) => false);

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _showEditProfileDialog(BuildContext context, WidgetRef ref, String currentName, String currentPhone) {
    final nameController = TextEditingController(text: currentName);
    final phoneController = TextEditingController(text: currentPhone);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
        ),
        title: Text('Edit Member Profile', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
              decoration: InputDecoration(
                labelText: 'Full Name',
                labelStyle: TextStyle(color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneController,
              style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
              decoration: InputDecoration(
                labelText: 'Phone Number',
                labelStyle: TextStyle(color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: TextStyle(color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              ref.read(authProvider.notifier).updateProfile(
                    fullName: nameController.text.trim(),
                    phoneNumber: phoneController.text.trim(),
                  );
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated successfully.')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
              foregroundColor: PMCCColors.cleanWhite,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            child: const Text('Save', style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final pushEnabled = ref.watch(pushNotificationsEnabledProvider);
    final devotionAlerts = ref.watch(dailyDevotionAlertsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('Member Profile & Settings', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // User Avatar & Info Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                  borderRadius: BorderRadius.zero,
                  border: Border.all(
                    color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.3 : 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: PMCCColors.warmGold,
                      child: CircleAvatar(
                        radius: 33,
                        backgroundColor: PMCCColors.deepAubergine,
                        child: Text(
                          user.fullName.isNotEmpty ? user.fullName[0].toUpperCase() : 'W',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: PMCCColors.cleanWhite,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      user.fullName.isNotEmpty ? user.fullName : 'Guest Watchman',
                      style: PMCCTypography.inspirational(
                        fontSize: 20,
                        color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.email,
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: user.isGuest
                            ? (isDark ? PMCCColors.darkSurface : PMCCColors.paleLavender)
                            : PMCCColors.warmGold.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.zero,
                      ),
                      child: Text(
                        user.memberRole.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: PMCCColors.deepAubergine,
                        ),
                      ),
                    ),
                    if (user.isGuest) ...[
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                            foregroundColor: PMCCColors.cleanWhite,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                          ),
                          icon: const Icon(Icons.login_rounded, color: PMCCColors.cleanWhite),
                          label: const Text('Sign In / Register Account', style: TextStyle(color: PMCCColors.cleanWhite, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ] else ...[
                      const SizedBox(height: 14),
                      TextButton.icon(
                        onPressed: () => _showEditProfileDialog(
                          context,
                          ref,
                          user.fullName,
                          user.phoneNumber,
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        ),
                        icon: Icon(Icons.edit_outlined, size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                        label: Text('Edit Details', style: TextStyle(color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Notification Settings Section
              _buildSectionHeader('Notification Preferences', isDark),
              SwitchListTile(
                title: Text('Push Notifications', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                subtitle: Text('Service reminders & church announcements', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)),
                value: pushEnabled,
                activeTrackColor: PMCCColors.royalMagenta,
                onChanged: (val) {
                  ref.read(pushNotificationsEnabledProvider.notifier).state = val;
                },
              ),
              SwitchListTile(
                title: Text('Daily Devotion Alerts', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                subtitle: Text('Receive morning devotion at 6:00 AM', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)),
                value: devotionAlerts,
                activeTrackColor: PMCCColors.royalMagenta,
                onChanged: (val) {
                  ref.read(dailyDevotionAlertsProvider.notifier).state = val;
                },
              ),
              ListTile(
                leading: Icon(Icons.notifications_active_outlined, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                title: Text('Notifications Center', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                trailing: Icon(Icons.chevron_right_rounded, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  );
                },
              ),
              const Divider(height: 32, thickness: 1.5),

              // Theme Preferences Section
              _buildSectionHeader('Appearance & Theme', isDark),
              Consumer(
                builder: (context, ref, child) {
                  final themeMode = ref.watch(themeModeProvider);
                  final isDarkModeActive = themeMode == ThemeMode.dark ||
                      (themeMode == ThemeMode.system && isDark);

                  return SwitchListTile(
                    title: Text('Dark Theme Mode', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                    subtitle: Text(isDarkModeActive ? 'Dark Theme active' : 'Light Theme active', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)),
                    secondary: Icon(
                      isDarkModeActive ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                      color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                    ),
                    value: isDarkModeActive,
                    activeTrackColor: PMCCColors.royalMagenta,
                    onChanged: (val) {
                      ref.read(themeModeProvider.notifier).state =
                          val ? ThemeMode.dark : ThemeMode.light;
                    },
                  );
                },
              ),
              const Divider(height: 32, thickness: 1.5),

              // Saved Shortcuts
              _buildSectionHeader('Saved Items Shortcuts', isDark),
              ListTile(
                leading: Icon(Icons.bookmark_outline_rounded, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                title: Text('Bookmarked Scriptures & Sermons', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                trailing: Icon(Icons.chevron_right_rounded, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Viewing saved items...')),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.volunteer_activism_outlined, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
                title: Text('My Intercessions & Prayer Requests', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                trailing: Icon(Icons.chevron_right_rounded, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Viewing your prayer wall posts...')),
                  );
                },
              ),
              const Divider(height: 32, thickness: 1.5),

              // Church Info & Support
              _buildSectionHeader('Church & Support', isDark),
              ListTile(
                leading: Icon(Icons.church_outlined, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
                title: Text('About PMCC 4th Watch Church', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                trailing: Icon(Icons.chevron_right_rounded, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    builder: (_) => const AboutChurchSheet(),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.headset_mic_outlined, color: PMCCColors.red),
                title: Text('Contact Pastoral Support', style: TextStyle(color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary)),
                trailing: Icon(Icons.chevron_right_rounded, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Call Church Helpline: +256 700 000 000')),
                  );
                },
              ),
              const SizedBox(height: 28),

              // Sign Out / Switch Mode Button
              if (!user.isGuest)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ref.read(authProvider.notifier).signOut();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Signed out successfully.')),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: PMCCColors.red, width: 1.5),
                      foregroundColor: PMCCColors.red,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    ),
                    icon: const Icon(Icons.logout_rounded, color: PMCCColors.red),
                    label: const Text('Sign Out', style: TextStyle(color: PMCCColors.red, fontWeight: FontWeight.bold)),
                  ),
                ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
          ),
        ),
      ),
    );
  }
}
