import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pmccapp2/core/theme/pmcc_theme.dart';
import 'package:pmccapp2/features/home/presentation/home_screen.dart';

void main() {
  Widget createTestWidget() {
    return MaterialApp(
      theme: PMCCTheme.lightTheme,
      home: const ProviderScope(
        child: HomeScreen(),
      ),
    );
  }

  testWidgets('HomeScreen renders Hero banner and LIVE badge', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pump();

    expect(find.text('PMCC 4th Watch'), findsWidgets);
    expect(find.text('LIVE NOW'), findsOneWidget);
    expect(find.text('Watch Live Broadcast'), findsOneWidget);
    expect(find.text('Experience the Power of End-Time Worship'), findsOneWidget);
  });

  testWidgets('HomeScreen renders Church Service Schedule verified times', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pump();

    expect(find.text('Church Service Schedule'), findsOneWidget);
    expect(find.text('Sunday Celebration Service'), findsOneWidget);
    expect(find.text('Every Sunday at 9:00 AM'), findsOneWidget);
    expect(find.text('Midweek Prayer & Deliverance'), findsOneWidget);
    expect(find.text('Every Wednesday at 5:00 PM'), findsOneWidget);
    expect(find.text('Friday Overnight Power Service'), findsOneWidget);
    expect(find.text('Every Friday at 10:00 PM'), findsOneWidget);
  });

  testWidgets('HomeScreen renders Quick Actions grid (7 items)', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pump();

    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Bible'), findsOneWidget);
    expect(find.text('Sermons'), findsOneWidget);
    expect(find.text('Devotions'), findsOneWidget);
    expect(find.text('Web Radio'), findsOneWidget);
    expect(find.text('Events'), findsOneWidget);
    expect(find.text('Prayer'), findsOneWidget);
    expect(find.text('Give'), findsOneWidget);
  });

  testWidgets('HomeScreen renders Verse of the Day and Devotion Teaser', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pump();

    expect(find.text('VERSE OF THE DAY'), findsOneWidget);
    expect(find.textContaining('Matthew 24:42'), findsOneWidget);
    expect(find.text('TODAY\'S DEVOTION'), findsOneWidget);
    expect(find.text('The Readiness of the Faithful Watchman'), findsOneWidget);
  });

  testWidgets('HomeScreen renders Featured Sermons & Upcoming Events', (WidgetTester tester) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pump();

    expect(find.text('Featured Sermons'), findsOneWidget);
    expect(find.text('Walking in End-Time Revival & Anointing'), findsOneWidget);
    expect(find.text('Upcoming Events'), findsOneWidget);
    expect(find.text('Global 4th Watch Prayer & Fasting Summit'), findsOneWidget);
  });
}
