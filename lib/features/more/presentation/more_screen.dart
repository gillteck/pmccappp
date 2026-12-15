import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import '../../../shared/widgets/pmcc_logo_widget.dart';
import '../../authentication/presentation/providers/auth_providers.dart';
import '../../devotions/presentation/devotions_screen.dart';
import '../../events/presentation/events_screen.dart';
import '../../giving/presentation/giving_screen.dart';
import '../../notifications/presentation/notifications_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../profile/presentation/widgets/about_church_sheet.dart';
import '../../testimonies/presentation/testimonies_screen.dart';

class MoreScreen extends ConsumerWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Row(
            children: [
              PMCCLogoWidget(size: 28),
              SizedBox(width: 10),
              Text('More & Community', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
            ],
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Member Profile Banner Card
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
              borderRadius: BorderRadius.zero,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [PMCCColors.deepAubergine, PMCCColors.royalMagenta],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.zero,
                  border: Border.all(color: PMCCColors.softLavender, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: PMCCColors.deepAubergine.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const PMCCLogoWidget(size: 48, showBackgroundAura: true),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.fullName.isNotEmpty ? user.fullName : 'Guest Watchman',
                            style: const TextStyle(
                              color: PMCCColors.cleanWhite,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            user.isGuest ? 'Tap to Sign In / Register' : user.memberRole,
                            style: const TextStyle(
                              color: PMCCColors.warmGold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: PMCCColors.cleanWhite,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Option Tiles
            _buildMoreOption(
              context: context,
              icon: Icons.menu_book_rounded,
              color: PMCCColors.deepAubergine,
              title: 'Daily Devotional',
              subtitle: 'Read daily reflection & prayer by Apostle Daniel Emaasit Osuret',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DevotionsScreen()),
                );
              },
            ),
            _buildMoreOption(
              context: context,
              icon: Icons.favorite_rounded,
              color: PMCCColors.royalMagenta,
              title: 'Giving & Tithes Portal',
              subtitle: 'Support tithes, offerings, building fund via Mobile Money & Card',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GivingScreen()),
                );
              },
            ),
            _buildMoreOption(
              context: context,
              icon: Icons.event_rounded,
              color: PMCCColors.deepAubergine,
              title: 'Events & Calendar',
              subtitle: 'View upcoming summits, crusades, and calendar reminders',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const EventsScreen()),
                );
              },
            ),
            _buildMoreOption(
              context: context,
              icon: Icons.auto_awesome_rounded,
              color: PMCCColors.royalMagenta,
              title: 'Miracle Testimonies',
              subtitle: 'Read and share supernatural stories of divine healing & power',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TestimoniesScreen()),
                );
              },
            ),
            _buildMoreOption(
              context: context,
              icon: Icons.notifications_rounded,
              color: PMCCColors.red,
              title: 'Notifications Center',
              subtitle: 'Church announcements, live alerts & devotion notifications',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                );
              },
            ),
            _buildMoreOption(
              context: context,
              icon: Icons.church_rounded,
              color: PMCCColors.deepAubergine,
              title: 'About PMCC 4th Watch',
              subtitle: 'Apostolic vision, mission, doctrine & contacts',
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
            _buildMoreOption(
              context: context,
              icon: Icons.person_rounded,
              color: PMCCColors.royalMagenta,
              title: 'Profile & App Settings',
              subtitle: 'Notification toggles, saved items & theme preferences',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildMoreOption({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: isDark ? const Color(0xEE240A3C) : const Color(0xF0FFFFFF),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(
            color: isDark
                ? PMCCColors.royalMagenta.withValues(alpha: 0.2)
                : PMCCColors.softLavender,
            width: 1.5,
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          title: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary,
            ),
          ),
          trailing: const Icon(Icons.chevron_right_rounded, color: PMCCColors.textSecondary),
          onTap: onTap,
        ),
      ),
    );
  }
}
