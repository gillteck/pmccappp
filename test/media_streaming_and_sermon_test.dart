import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pmccapp2/core/theme/pmcc_theme.dart';
import 'package:pmccapp2/features/radio/presentation/providers/radio_providers.dart';
import 'package:pmccapp2/features/radio/presentation/web_radio_screen.dart';
import 'package:pmccapp2/shared/widgets/mini_player.dart';
import 'package:pmccapp2/features/live_tv/presentation/live_tv_screen.dart';
import 'package:pmccapp2/features/sermons/domain/models/sermon_model.dart';
import 'package:pmccapp2/features/sermons/presentation/sermon_library_screen.dart';
import 'package:pmccapp2/features/sermons/presentation/sermon_detail_screen.dart';

void main() {
  group('Web Radio Unit & State Tests', () {
    test('Initial RadioState has default program and full volume', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final state = container.read(radioStateProvider);
      expect(state.isPlaying, isFalse);
      expect(state.volume, equals(1.0));
      expect(state.currentProgram.title, contains('Voice of Truth'));
      expect(state.sleepTimerMinutes, isNull);
    });

    test('RadioNotifier volume slider updates state correctly', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(radioStateProvider.notifier);
      notifier.setVolume(0.5);

      final state = container.read(radioStateProvider);
      expect(state.volume, equals(0.5));
    });

    test('Sleep timer setting updates sleepTimerMinutes state', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final notifier = container.read(radioStateProvider.notifier);
      notifier.setSleepTimer(15);

      final state = container.read(radioStateProvider);
      expect(state.sleepTimerMinutes, equals(15));
      expect(state.remainingSleepTimerSeconds, equals(900));
    });

    test('Weekly schedule provider returns valid list of radio shows', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final schedule = container.read(weeklyScheduleProvider);
      expect(schedule.length, greaterThanOrEqualTo(5));
      expect(schedule.first.title, contains('Dawn Watch'));
    });
  });

  group('Web Radio Screen Widget Tests', () {
    Widget createWebRadioWidget() {
      return MaterialApp(
        theme: PMCCTheme.darkTheme,
        home: const ProviderScope(
          child: WebRadioScreen(),
        ),
      );
    }

    testWidgets('WebRadioScreen renders headers, visualizer, volume and schedule', (WidgetTester tester) async {
      await tester.pumpWidget(createWebRadioWidget());
      await tester.pump();

      expect(find.text('PMCC Web Radio'), findsOneWidget);
      expect(find.text('24/7 Voice of Truth Web Radio'), findsOneWidget);
      expect(find.text('Bishop Arsenio T. Ferriol & PMCC Global Ministry'), findsOneWidget);
      expect(find.text('Weekly Programme Schedule'), findsOneWidget);
      expect(find.text('Dawn Watch Prayer & Praise'), findsOneWidget);
    });

    testWidgets('Tapping sleep timer icon opens sleep timer modal', (WidgetTester tester) async {
      await tester.pumpWidget(createWebRadioWidget());
      await tester.pump();

      await tester.tap(find.byIcon(Icons.bedtime_rounded));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Sleep Timer'), findsOneWidget);
      expect(find.text('15 Minutes'), findsOneWidget);
      expect(find.text('30 Minutes'), findsOneWidget);

      await tester.tap(find.text('15 Minutes'));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Sleep Timer'), findsNothing);
    });
  });

  group('Mini Player Widget Tests', () {
    Widget createMiniPlayerWidget() {
      return MaterialApp(
        theme: PMCCTheme.lightTheme,
        home: const Scaffold(
          body: ProviderScope(
            child: Column(
              children: [
                Spacer(),
                MiniPlayerWidget(),
              ],
            ),
          ),
        ),
      );
    }

    testWidgets('MiniPlayerWidget renders title and controls when active', (WidgetTester tester) async {
      await tester.pumpWidget(createMiniPlayerWidget());
      await tester.pump();

      expect(find.text('24/7 Voice of Truth Web Radio'), findsOneWidget);
      expect(find.byIcon(Icons.play_circle_fill_rounded), findsOneWidget);
      expect(find.byIcon(Icons.close_rounded), findsOneWidget);
    });
  });

  group('Live TV Screen Widget Tests', () {
    Widget createLiveTvWidget() {
      return MaterialApp(
        theme: PMCCTheme.darkTheme,
        home: const ProviderScope(
          child: LiveTvScreen(),
        ),
      );
    }

    testWidgets('LiveTvScreen renders header, LIVE badge, and broadcast details card', (WidgetTester tester) async {
      await tester.pumpWidget(createLiveTvWidget());
      await tester.pump();

      expect(find.text('PMCC Live TV'), findsOneWidget);
      expect(find.text('LIVE BROADCAST'), findsOneWidget);
      expect(find.text('The Great End-Time Harvest & Spiritual Readiness'), findsOneWidget);
      expect(find.text('Upcoming Live Broadcasts'), findsOneWidget);
      expect(find.text('Midweek Power & Deliverance Revival'), findsOneWidget);
    });

    testWidgets('Tapping sensors button toggles offline fallback banner state', (WidgetTester tester) async {
      await tester.pumpWidget(createLiveTvWidget());
      await tester.pump();

      await tester.tap(find.byIcon(Icons.sensors_rounded));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('OFFLINE'), findsOneWidget);
      expect(find.text('PMCC Live TV is Currently Offline'), findsOneWidget);
      expect(find.text('Next Live Service Broadcast'), findsOneWidget);
    });
  });

  group('Sermon Library & Detail Widget Tests', () {
    Widget createSermonLibraryWidget() {
      return MaterialApp(
        theme: PMCCTheme.lightTheme,
        home: const ProviderScope(
          child: SermonLibraryScreen(),
        ),
      );
    }

    testWidgets('SermonLibraryScreen renders featured sermon hero card and categories', (WidgetTester tester) async {
      await tester.pumpWidget(createSermonLibraryWidget());
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Sermon Library'), findsOneWidget);
      expect(find.text('FEATURED SERMON'), findsOneWidget);
      expect(find.text('Walking in End-Time Revival & Anointing'), findsWidgets);
      expect(find.text('Deliverance'), findsWidgets);
      expect(find.text('Faith'), findsWidgets);
      expect(find.text('Healing'), findsWidgets);
    });

    testWidgets('Filtering sermon category by Faith updates sermon list', (WidgetTester tester) async {
      await tester.pumpWidget(createSermonLibraryWidget());
      await tester.pump(const Duration(milliseconds: 500));

      await tester.tap(find.text('Faith').first);
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Unshakeable Faith in Times of Trial'), findsOneWidget);
      expect(find.text('FEATURED SERMON'), findsNothing);
    });

    testWidgets('SermonDetailScreen renders title, pastor, transcript, and notes tabs', (WidgetTester tester) async {
      const sermon = Sermon(
        id: 'test_1',
        title: 'Walking in End-Time Revival & Anointing',
        pastor: 'Bishop Arsenio T. Ferriol',
        category: 'Deliverance',
        duration: '48:15',
        date: 'May 12, 2024',
        videoUrl: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
        thumbnailUrl: 'https://picsum.photos/400/225?random=101',
        transcript: 'Sample test transcript text',
        notes: 'Sample test notes',
        viewCount: 18450,
        isFeatured: true,
        series: 'Apostolic End-Time Harvest',
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: PMCCTheme.lightTheme,
          home: const ProviderScope(
            child: SermonDetailScreen(sermon: sermon),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Walking in End-Time Revival & Anointing'), findsWidgets);
      expect(find.text('Bishop Arsenio T. Ferriol'), findsWidgets);
      expect(find.text('Transcript'), findsOneWidget);
      expect(find.text('My Sermon Notes'), findsOneWidget);
      expect(find.text('Sample test transcript text'), findsOneWidget);
    });
  });
}
