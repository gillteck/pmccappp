import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/pmcc_colors.dart';
import '../../../shared/widgets/pmcc_app_background.dart';
import 'providers/notification_providers.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedNotificationCategoryProvider);
    final notifications = ref.watch(filteredNotificationsProvider);
    final unreadCount = ref.watch(unreadNotificationsCountProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final categories = ['All', 'Service', 'Devotional', 'Event', 'General'];

    return PMCCAppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: const Color(0xEE240A3C),
          title: const Text('Notifications Center', style: TextStyle(fontWeight: FontWeight.bold, color: PMCCColors.cleanWhite)),
          actions: [
            if (unreadCount > 0)
              TextButton.icon(
                onPressed: () {
                  ref.read(notificationsProvider.notifier).markAllAsRead();
                },
                style: TextButton.styleFrom(
                  foregroundColor: PMCCColors.warmGold,
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                ),
                icon: const Icon(Icons.done_all_rounded, size: 18, color: PMCCColors.warmGold),
                label: const Text('Mark all as read', style: TextStyle(color: PMCCColors.warmGold, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
        body: Column(
          children: [
            // Category filter
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final isSelected = selectedCategory == cat;
                  return FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: isDark ? PMCCColors.royalMagenta : PMCCColors.deepAubergine,
                    checkmarkColor: PMCCColors.cleanWhite,
                    backgroundColor: isDark ? PMCCColors.darkCard : PMCCColors.paleLavender,
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    side: BorderSide(
                      color: isDark ? PMCCColors.borderDark : PMCCColors.borderLight,
                      width: 1.5,
                    ),
                    labelStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? PMCCColors.cleanWhite
                          : (isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary),
                    ),
                    onSelected: (_) {
                      ref.read(selectedNotificationCategoryProvider.notifier).state = cat;
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: notifications.isEmpty
                  ? Center(child: Text('No announcements or notifications.', style: TextStyle(color: isDark ? PMCCColors.textDarkMuted : PMCCColors.textSecondary)))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: notifications.length,
                      itemBuilder: (context, index) {
                        final item = notifications[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          child: Material(
                            color: item.isRead
                                ? (isDark ? PMCCColors.darkCard : PMCCColors.cleanWhite)
                                : (isDark ? PMCCColors.darkBackground : PMCCColors.softLavender.withValues(alpha: 0.5)),
                            clipBehavior: Clip.antiAlias,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                              side: BorderSide(
                                color: item.isRead
                                    ? (isDark ? PMCCColors.borderDark : PMCCColors.borderLight)
                                    : PMCCColors.royalMagenta,
                                width: 1.5,
                              ),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(16),
                              leading: CircleAvatar(
                                backgroundColor: PMCCColors.deepAubergine,
                                child: Icon(
                                  item.category == 'Service'
                                      ? Icons.ondemand_video_rounded
                                      : item.category == 'Devotional'
                                          ? Icons.menu_book_rounded
                                          : item.category == 'Event'
                                              ? Icons.event_rounded
                                              : Icons.notifications_rounded,
                                  color: PMCCColors.warmGold,
                                  size: 22,
                                ),
                              ),
                              title: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: TextStyle(
                                        fontWeight: item.isRead ? FontWeight.w600 : FontWeight.bold,
                                        fontSize: 14,
                                        color: isDark ? PMCCColors.textDarkPrimary : PMCCColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  if (!item.isRead)
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: PMCCColors.red,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Text(
                                  item.body,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: isDark
                                        ? PMCCColors.textDarkSecondary
                                        : PMCCColors.textBody,
                                  ),
                                ),
                              ),
                              onTap: () {
                                ref.read(notificationsProvider.notifier).markAsRead(item.id);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
