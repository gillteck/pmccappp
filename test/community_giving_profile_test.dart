import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pmccapp2/features/authentication/presentation/providers/auth_providers.dart';
import 'package:pmccapp2/features/devotions/presentation/devotions_screen.dart';
import 'package:pmccapp2/features/devotions/presentation/providers/devotion_providers.dart';
import 'package:pmccapp2/features/events/presentation/events_screen.dart';
import 'package:pmccapp2/features/events/presentation/providers/event_providers.dart';
import 'package:pmccapp2/features/giving/presentation/giving_screen.dart';
import 'package:pmccapp2/features/giving/presentation/providers/giving_providers.dart';
import 'package:pmccapp2/features/notifications/presentation/notifications_screen.dart';
import 'package:pmccapp2/features/notifications/presentation/providers/notification_providers.dart';
import 'package:pmccapp2/features/prayer/presentation/prayer_screen.dart';
import 'package:pmccapp2/features/prayer/presentation/providers/prayer_providers.dart';
import 'package:pmccapp2/features/prayer/presentation/widgets/prayer_card.dart';
import 'package:pmccapp2/features/profile/presentation/profile_screen.dart';
import 'package:pmccapp2/features/testimonies/presentation/providers/testimony_providers.dart';
import 'package:pmccapp2/features/testimonies/presentation/testimonies_screen.dart';

void main() {
  group('Prayer Wall State & Unit Tests', () {
    test('PrayerRequestsNotifier toggles prayed count correctly', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final initialRequests = container.read(prayerRequestsProvider);
      expect(initialRequests.isNotEmpty, true);

      final firstReq = initialRequests.first;
      final initialPrayedCount = firstReq.prayedCount;

      container.read(prayerRequestsProvider.notifier).togglePrayed(firstReq.id);

      final updatedRequests = container.read(prayerRequestsProvider);
      final updatedFirstReq = updatedRequests.firstWhere((r) => r.id == firstReq.id);

      expect(updatedFirstReq.hasUserPrayed, true);
      expect(updatedFirstReq.prayedCount, initialPrayedCount + 1);
    });

    test('PrayerRequestsNotifier adds new prayer request', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(prayerRequestsProvider.notifier).addPrayerRequest(
            authorName: 'Sis. Hannah',
            isAnonymous: false,
            category: 'Healing',
            requestText: 'Please pray for my divine healing.',
          );

      final requests = container.read(prayerRequestsProvider);
      expect(requests.first.authorName, 'Sis. Hannah');
      expect(requests.first.category, 'Healing');
    });
  });

  group('Daily Devotions Unit Tests', () {
    test('Current devotion provider returns today devotion by default', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final devotion = container.read(currentDevotionProvider);
      expect(devotion.author, 'Apostle Daniel Emaasit Osuret');
      expect(devotion.title.isNotEmpty, true);
      expect(devotion.closingPrayer.isNotEmpty, true);
    });
  });

  group('Events & Calendar Unit Tests', () {
    test('Upcoming and Past events are separated properly', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final upcoming = container.read(upcomingEventsListProvider);
      final past = container.read(pastEventsListProvider);

      expect(upcoming.every((e) => !e.isPast), true);
      expect(past.every((e) => e.isPast), true);
    });
  });

  group('Miracle Testimonies Unit Tests', () {
    test('Featured testimony provider returns valid featured testimony', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final featured = container.read(featuredTestimonyProvider);
      expect(featured, isNotNull);
      expect(featured!.isFeatured, true);

      final filtered = container.read(filteredTestimoniesProvider);
      expect(filtered.isNotEmpty, true);
    });
  });

  group('Giving Portal State Tests', () {
    test('GivingNotifier updates purpose, amount, and payment method', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(givingProvider.notifier).setPurpose(GivingPurpose.buildingFund);
      container.read(givingProvider.notifier).setPresetAmount(100.0);
      container.read(givingProvider.notifier).setPaymentMethod(PaymentMethod.airtelMoney);

      final state = container.read(givingProvider);
      expect(state.purpose, GivingPurpose.buildingFund);
      expect(state.totalAmount, 100.0);
      expect(state.paymentMethod, PaymentMethod.airtelMoney);
      expect(state.ussdMerchantCode.contains('*185#'), true);
    });
  });

  group('Auth & Member Profile State Tests', () {
    test('AuthNotifier handles guest mode and email sign in simulation', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final initialUser = container.read(authProvider);
      expect(initialUser.isGuest, true);

      await container.read(authProvider.notifier).signInWithEmail(
            email: 'member@pmcc4thwatch.org',
            password: 'password123',
          );

      final signedInUser = container.read(authProvider);
      expect(signedInUser.isGuest, false);
      expect(signedInUser.email, 'member@pmcc4thwatch.org');

      container.read(authProvider.notifier).signOut();
      final guestUser = container.read(authProvider);
      expect(guestUser.isGuest, true);
    });
  });

  group('Notifications Center State Tests', () {
    test('NotificationsNotifier marks notifications as read', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(unreadNotificationsCountProvider) > 0, true);

      container.read(notificationsProvider.notifier).markAllAsRead();

      expect(container.read(unreadNotificationsCountProvider), 0);
    });
  });

  group('Community & Giving Screen Widget Render Tests', () {
    testWidgets('PrayerScreen renders header and prayer cards', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: PrayerScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Prayer Wall'), findsOneWidget);
      expect(find.text('Ask for Prayer'), findsOneWidget);
      expect(find.byType(PrayerCard), findsAtLeastNWidgets(1));
    });

    testWidgets('DevotionsScreen renders author, title, and closing prayer', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: DevotionsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Daily Devotional'), findsOneWidget);
      expect(find.text('Apostle Daniel Emaasit Osuret'), findsOneWidget);
      expect(find.text('CLOSING PRAYER'), findsOneWidget);
    });

    testWidgets('EventsScreen renders Upcoming and Past tabs', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: EventsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Events & Calendar'), findsOneWidget);
      expect(find.text('Upcoming Events'), findsOneWidget);
      expect(find.text('Past Events'), findsOneWidget);
    });

    testWidgets('TestimoniesScreen renders featured testimony and category chips', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: TestimoniesScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Miracle Testimonies'), findsOneWidget);
      expect(find.text('FEATURED TESTIMONY'), findsOneWidget);
    });

    testWidgets('GivingScreen renders purpose choices, amount selectors, and submit button', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: GivingScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Online Giving & Tithes'), findsOneWidget);
      expect(find.text('1. Select Purpose'), findsOneWidget);
      expect(find.text('Tithe'), findsOneWidget);
      expect(find.text('MTN Mobile Money'), findsOneWidget);
    });

    testWidgets('ProfileScreen renders user details and notification switches', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: ProfileScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Member Profile & Settings'), findsOneWidget);
      expect(find.text('Guest Watchman'), findsOneWidget);
      expect(find.text('Push Notifications'), findsOneWidget);
    });

    testWidgets('NotificationsScreen renders announcements list', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: NotificationsScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Notifications Center'), findsOneWidget);
      expect(find.text('Mark all as read'), findsOneWidget);
    });
  });
}
