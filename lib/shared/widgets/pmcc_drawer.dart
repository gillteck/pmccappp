import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/pmcc_colors.dart';
import '../../core/theme/pmcc_theme.dart';
import '../../features/authentication/presentation/login_screen.dart';
import '../../features/authentication/presentation/providers/auth_providers.dart';
import '../../features/bible/presentation/widgets/my_bible_screen.dart';
import '../../features/devotions/presentation/devotions_screen.dart';
import '../../features/events/presentation/events_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/prayer/presentation/prayer_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/profile/presentation/widgets/about_church_sheet.dart';
import '../../features/testimonies/presentation/testimonies_screen.dart';
import 'pmcc_app_background.dart';
import 'pmcc_logo_widget.dart';

class PMCCDrawer extends ConsumerWidget {
  const PMCCDrawer({super.key});

  void _closeAndNavigate(BuildContext context, Widget targetScreen) {
    Navigator.pop(context); // Auto-close drawer on item tap
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => targetScreen),
    );
  }

  void _closeAndShowBottomSheet(BuildContext context, Widget sheetWidget) {
    Navigator.pop(context); // Auto-close drawer
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      builder: (_) => sheetWidget,
    );
  }

  void _showInfoDialog(BuildContext context, String title, String content) {
    Navigator.pop(context); // Auto-close drawer
    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide.none,
          ),
          title: Row(
            children: [
              Icon(Icons.info_outline_rounded, color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Text(
              content,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Close',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showContactSupportDialog(BuildContext context) {
    Navigator.pop(context);
    showDialog(
      context: context,
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return AlertDialog(
          backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide.none,
          ),
          title: Row(
            children: [
              Icon(Icons.headset_mic_rounded, color: isDark ? PMCCColors.warmGold : PMCCColors.deepAubergine),
              const SizedBox(width: 8),
              Text(
                'Contact PMCC Support',
                style: TextStyle(
                  color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Prayer Miracle Church of Christ (4th Watch)',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.phone_rounded, size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                  const SizedBox(width: 6),
                  Text(
                    '+256 700 000 000 / +256 770 000 000',
                    style: TextStyle(color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.email_rounded, size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                  const SizedBox(width: 6),
                  Text(
                    'support@pmcc4thwatch.org',
                    style: TextStyle(color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.location_on_rounded, size: 16, color: isDark ? PMCCColors.softLavender : PMCCColors.royalMagenta),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Main Sanctuary, Kampala, Uganda',
                      style: TextStyle(color: isDark ? PMCCColors.textDarkSecondary : PMCCColors.textBody),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                foregroundColor: PMCCColors.cleanWhite,
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              ),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final themeMode = ref.watch(themeModeProvider);
    final pushEnabled = ref.watch(pushNotificationsEnabledProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final isDarkModeActive = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system && isDark);

    return Drawer(
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: PMCCAppBackground(
        overlayOpacity: 0.82,
        child: Column(
        children: [
          // Header Section: Deep Aubergine (#240A3C) to Royal Magenta (#9424B5) Gradient
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  PMCCColors.deepAubergine, // Deep Aubergine #240A3C
                  PMCCColors.royalMagenta,  // Royal Magenta #9424B5
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Logo & Close Button
                Row(
                  children: [
                    const PMCCLogoWidget(size: 36),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'PMCC 4th Watch',
                            style: TextStyle(
                              color: PMCCColors.cleanWhite,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Prayer Miracle Church of Christ',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: PMCCColors.warmGold,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: PMCCColors.cleanWhite),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // User Profile Header Info
                if (!user.isGuest) ...[
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: PMCCColors.warmGold,
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: PMCCColors.deepAubergine,
                          child: Text(
                            user.fullName.isNotEmpty ? user.fullName[0].toUpperCase() : 'M',
                            style: const TextStyle(
                              color: PMCCColors.cleanWhite,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: PMCCColors.cleanWhite,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              user.email.isNotEmpty ? user.email : 'ID: PMCC-88421',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: PMCCColors.softLavender,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: PMCCColors.warmGold.withValues(alpha: 0.25),
                                borderRadius: BorderRadius.zero,
                              ),
                              child: Text(
                                user.memberRole.toUpperCase(),
                                style: const TextStyle(
                                  color: PMCCColors.warmGold,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _closeAndNavigate(context, const ProfileScreen()),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: PMCCColors.cleanWhite,
                        side: const BorderSide(color: Colors.transparent, width: 0),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      icon: const Icon(Icons.person_outline_rounded, size: 16, color: PMCCColors.softLavender),
                      label: const Text('View Profile & Settings', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
                    ),
                  ),
                ] else ...[
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: PMCCColors.paleLavender,
                        child: Icon(Icons.person_rounded, size: 30, color: PMCCColors.deepAubergine),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Guest User',
                              style: TextStyle(
                                color: PMCCColors.cleanWhite,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.zero,
                              ),
                              child: const Text(
                                'WELCOME WATCHMAN',
                                style: TextStyle(
                                  color: PMCCColors.warmGold,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _closeAndNavigate(context, const LoginScreen()),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: PMCCColors.warmGold,
                        foregroundColor: PMCCColors.deepAubergine,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                      ),
                      icon: const Icon(Icons.login_rounded, size: 18, color: PMCCColors.deepAubergine),
                      label: const Text('Sign In / Register', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: PMCCColors.deepAubergine)),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Categorized Menu Items List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                // 1. Personal Category
                _buildCategoryHeader('Personal', isDark),
                _buildMenuItem(
                  context,
                  icon: Icons.person_outline_rounded,
                  label: 'My Profile',
                  onTap: () => _closeAndNavigate(context, const ProfileScreen()),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.bookmark_border_rounded,
                  label: 'My Bible Bookmarks',
                  onTap: () => _closeAndNavigate(context, const MyBibleScreen(initialTab: 0)),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.edit_note_rounded,
                  label: 'My Bible Notes',
                  onTap: () => _closeAndNavigate(context, const MyBibleScreen(initialTab: 1)),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.notifications_outlined,
                  label: 'Notifications',
                  onTap: () => _closeAndNavigate(context, const NotificationsScreen()),
                  isDark: isDark,
                ),

                const Divider(indent: 16, endIndent: 16, height: 24, thickness: 1.5),

                // 2. Church & Community Category
                _buildCategoryHeader('Church & Community', isDark),
                _buildMenuItem(
                  context,
                  icon: Icons.volunteer_activism_outlined,
                  label: 'Prayer Wall',
                  onTap: () => _closeAndNavigate(context, const PrayerScreen()),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.auto_awesome_outlined,
                  label: 'Miracle Testimonies',
                  onTap: () => _closeAndNavigate(context, const TestimoniesScreen()),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.event_note_rounded,
                  label: 'Events & Calendar',
                  onTap: () => _closeAndNavigate(context, const EventsScreen()),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.menu_book_outlined,
                  label: 'Daily Devotions',
                  onTap: () => _closeAndNavigate(context, const DevotionsScreen()),
                  isDark: isDark,
                ),

                const Divider(indent: 16, endIndent: 16, height: 24, thickness: 1.5),

                // 3. Preferences Category
                _buildCategoryHeader('Preferences', isDark),
                SwitchListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  secondary: Icon(
                    isDarkModeActive ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                    color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                    size: 22,
                  ),
                  title: Text(
                    'Light / Dark Mode',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    isDarkModeActive ? 'Dark Theme active' : 'Light Theme active',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                    ),
                  ),
                  value: isDarkModeActive,
                  activeTrackColor: PMCCColors.royalMagenta,
                  onChanged: (bool value) {
                    ref.read(themeModeProvider.notifier).state =
                        value ? ThemeMode.dark : ThemeMode.light;
                  },
                ),
                SwitchListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  secondary: Icon(
                    Icons.notifications_active_outlined,
                    color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
                    size: 22,
                  ),
                  title: Text(
                    'Push Notifications',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    pushEnabled ? 'Alerts enabled' : 'Alerts muted',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
                    ),
                  ),
                  value: pushEnabled,
                  activeTrackColor: PMCCColors.royalMagenta,
                  onChanged: (bool value) {
                    ref.read(pushNotificationsEnabledProvider.notifier).state = value;
                  },
                ),

                const Divider(indent: 16, endIndent: 16, height: 24, thickness: 1.5),

                // 4. Information Category
                _buildCategoryHeader('Information', isDark),
                _buildMenuItem(
                  context,
                  icon: Icons.church_outlined,
                  label: 'About PMCC 4th Watch',
                  onTap: () => _closeAndShowBottomSheet(context, const AboutChurchSheet()),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.headset_mic_outlined,
                  label: 'Contact Support',
                  onTap: () => _showContactSupportDialog(context),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.privacy_tip_outlined,
                  label: 'Privacy Policy',
                  onTap: () => _showInfoDialog(
                    context,
                    'Privacy Policy',
                    'PMCC 4th Watch Mobile Application respects your privacy. We store user preferences, notes, and bookmarks securely on device and encrypted database. We do not sell or share personal data with third parties.',
                  ),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.gavel_outlined,
                  label: 'Terms & Conditions',
                  onTap: () => _showInfoDialog(
                    context,
                    'Terms & Conditions',
                    'By using the PMCC 4th Watch app, you agree to engage respectfully on the Prayer Wall and Miracle Testimonies feed, honoring church community guidelines and apostolic watchman values.',
                  ),
                  isDark: isDark,
                ),
                _buildMenuItem(
                  context,
                  icon: Icons.star_rate_rounded,
                  label: 'Rate App',
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Thank you for rating PMCC 4th Watch! 🙏'),
                        backgroundColor: PMCCColors.deepAubergine,
                      ),
                    );
                  },
                  isDark: isDark,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }

  Widget _buildCategoryHeader(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
          color: isDark ? PMCCColors.warmGold : PMCCColors.royalMagenta,
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Icon(
        icon,
        color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary,
        size: 22,
      ),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
        ),
      ),
      trailing: Icon(Icons.chevron_right_rounded, size: 18, color: isDark ? PMCCColors.softLavender : PMCCColors.textSecondary),
      onTap: onTap,
    );
  }
}
