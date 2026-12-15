import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/pmcc_colors.dart';
import '../../../navigation/main_shell.dart';
import '../../../radio/presentation/web_radio_screen.dart';

class QuickActionsGrid extends ConsumerWidget {
  const QuickActionsGrid({super.key});

  void _onActionTap(BuildContext context, WidgetRef ref, String title) {
    switch (title) {
      case 'Bible':
        ref.read(activeTabProvider.notifier).state = 1;
        break;
      case 'Sermons':
        ref.read(activeTabProvider.notifier).state = 2;
        break;
      case 'Prayer':
        ref.read(activeTabProvider.notifier).state = 3;
        break;
      case 'Devotions':
        _showActionModal(
          context,
          'Daily Devotional',
          Icons.menu_book_rounded,
          PMCCColors.deepAubergine,
          'Access daily spiritual food and meditation passages curated by PMCC leadership.',
        );
        break;
      case 'Web Radio':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WebRadioScreen()),
        );
        break;
      case 'Events':
        _showActionModal(
          context,
          'Church Events & Gathering',
          Icons.event_rounded,
          PMCCColors.royalMagenta,
          'Check upcoming conventions, retreats, crusades, and local church fellowship activities.',
        );
        break;
      case 'Give':
        _showActionModal(
          context,
          'Online Giving & Tithes',
          Icons.volunteer_activism_rounded,
          PMCCColors.warmGold,
          'Support God\'s work and end-time gospel expansion through secure online tithes and offerings.',
        );
        break;
    }
  }

  void _showActionModal(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    String message,
  ) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      builder: (context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          color: isDark ? PMCCColors.darkSurface : PMCCColors.cleanWhite,
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: color.withValues(alpha: 0.15),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isDark ? PMCCColors.textSubtleDark : PMCCColors.textBody,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color == PMCCColors.warmGold ? PMCCColors.deepAubergine : color,
                    foregroundColor: PMCCColors.cleanWhite,
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Open Feature'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final actions = [
      {'title': 'Bible', 'icon': Icons.menu_book_rounded, 'color': PMCCColors.deepAubergine},
      {'title': 'Sermons', 'icon': Icons.ondemand_video_rounded, 'color': PMCCColors.royalMagenta},
      {'title': 'Devotions', 'icon': Icons.auto_stories_rounded, 'color': PMCCColors.deepAubergine},
      {'title': 'Web Radio', 'icon': Icons.radio_rounded, 'color': PMCCColors.royalMagenta},
      {'title': 'Events', 'icon': Icons.calendar_month_rounded, 'color': PMCCColors.red},
      {'title': 'Prayer', 'icon': Icons.volunteer_activism_rounded, 'color': PMCCColors.deepAubergine},
      {'title': 'Give', 'icon': Icons.card_giftcard_rounded, 'color': PMCCColors.warmGold},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                  ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemCount: actions.length,
            itemBuilder: (context, index) {
              final action = actions[index];
              final title = action['title'] as String;
              final icon = action['icon'] as IconData;
              final color = action['color'] as Color;

              return InkWell(
                onTap: () => _onActionTap(context, ref, title),
                borderRadius: BorderRadius.zero,
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite,
                    borderRadius: BorderRadius.zero,
                    border: Border.all(
                      color: Colors.transparent,
                      width: 0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: PMCCColors.deepAubergine.withValues(alpha: isDark ? 0.2 : 0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          color: color == PMCCColors.warmGold ? PMCCColors.deepAubergine : color,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
