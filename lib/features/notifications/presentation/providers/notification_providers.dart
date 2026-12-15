import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/notification_model.dart';

final selectedNotificationCategoryProvider = StateProvider<String>((ref) => 'All');

class NotificationsNotifier extends StateNotifier<List<NotificationModel>> {
  NotificationsNotifier()
      : super([
          NotificationModel(
            id: 'notif_1',
            title: 'Sunday Celebration Service Live!',
            body: 'Join Apostle Daniel Emaasit Osuret online or in-person for divine worship and Word.',
            category: 'Service',
            timestamp: DateTime.now().subtract(const Duration(minutes: 45)),
            isRead: false,
          ),
          NotificationModel(
            id: 'notif_2',
            title: 'New Daily Devotional Available',
            body: '"The Readiness of the Faithful Watchman" is ready for your morning quiet time.',
            category: 'Devotional',
            timestamp: DateTime.now().subtract(const Duration(hours: 3)),
            isRead: false,
          ),
          NotificationModel(
            id: 'notif_3',
            title: 'Upcoming Global Prayer Summit',
            body: 'Don\'t forget to set your calendar reminder for this Thursday\'s fasting summit.',
            category: 'Event',
            timestamp: DateTime.now().subtract(const Duration(days: 1)),
            isRead: true,
          ),
          NotificationModel(
            id: 'notif_4',
            title: 'Welcome to PMCC 4th Watch App!',
            body: 'Explore offline Bible, live streams, prayer wall, and daily devotions.',
            category: 'General',
            timestamp: DateTime.now().subtract(const Duration(days: 3)),
            isRead: true,
          ),
        ]);

  void markAsRead(String id) {
    state = [
      for (final n in state)
        if (n.id == id) n.copyWith(isRead: true) else n,
    ];
  }

  void markAllAsRead() {
    state = [for (final n in state) n.copyWith(isRead: true)];
  }
}

final notificationsProvider =
    StateNotifierProvider<NotificationsNotifier, List<NotificationModel>>((ref) {
  return NotificationsNotifier();
});

final filteredNotificationsProvider = Provider<List<NotificationModel>>((ref) {
  final category = ref.watch(selectedNotificationCategoryProvider);
  final list = ref.watch(notificationsProvider);

  if (category == 'All') return list;
  return list.where((n) => n.category == category).toList();
});

final unreadNotificationsCountProvider = Provider<int>((ref) {
  final list = ref.watch(notificationsProvider);
  return list.where((n) => !n.isRead).length;
});
