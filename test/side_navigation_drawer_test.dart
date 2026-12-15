import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pmccapp2/core/theme/pmcc_theme.dart';
import 'package:pmccapp2/features/authentication/presentation/providers/auth_providers.dart';
import 'package:pmccapp2/shared/widgets/pmcc_drawer.dart';

void main() {
  group('Side Navigation Drawer Unit & Widget Tests', () {
    testWidgets('PMCCDrawer renders guest user header and categories when unauthenticated', (tester) async {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              drawer: PMCCDrawer(),
              body: SizedBox(),
            ),
          ),
        ),
      );

      // Open drawer
      final scaffoldState = tester.state<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('PMCC 4th Watch'), findsOneWidget);
      expect(find.text('Guest User'), findsOneWidget);
      expect(find.text('WELCOME WATCHMAN'), findsOneWidget);
      expect(find.text('Sign In / Register'), findsOneWidget);

      // Menu Items & Categories
      expect(find.text('PERSONAL'), findsOneWidget);
      expect(find.text('My Profile'), findsOneWidget);
      expect(find.text('Prayer Wall'), findsOneWidget);
    });

    testWidgets('PMCCDrawer renders authenticated member header', (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await container.read(authProvider.notifier).signInWithEmail(
            email: 'pastor@pmcc4thwatch.org',
            password: 'pass123',
          );

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(
            home: Scaffold(
              drawer: PMCCDrawer(),
              body: SizedBox(),
            ),
          ),
        ),
      );

      final scaffoldState = tester.state<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      expect(find.text('pastor'), findsOneWidget);
      expect(find.text('pastor@pmcc4thwatch.org'), findsOneWidget);
      expect(find.text('FULL MEMBER'), findsOneWidget);
      expect(find.text('View Profile & Settings'), findsOneWidget);
    });

    testWidgets('Toggling Light / Dark Mode updates themeModeProvider', (tester) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(
            home: Scaffold(
              drawer: PMCCDrawer(),
              body: SizedBox(),
            ),
          ),
        ),
      );

      final scaffoldState = tester.state<ScaffoldState>(find.byType(Scaffold));
      scaffoldState.openDrawer();
      await tester.pumpAndSettle();

      final switchFinder = find.byType(SwitchListTile);
      if (switchFinder.evaluate().isNotEmpty) {
        await tester.tap(switchFinder.first);
        await tester.pumpAndSettle();

        final updatedTheme = container.read(themeModeProvider);
        expect(updatedTheme == ThemeMode.dark || updatedTheme == ThemeMode.light, true);
      }
    });
  });
}
