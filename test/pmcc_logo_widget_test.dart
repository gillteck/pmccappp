import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pmccapp2/shared/widgets/pmcc_logo_widget.dart';

void main() {
  testWidgets('PMCCLogoWidget renders successfully without errors', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: PMCCLogoWidget(
              size: 64,
              showText: true,
              showBackgroundAura: true,
            ),
          ),
        ),
      ),
    );

    expect(find.byType(PMCCLogoWidget), findsOneWidget);
    expect(find.text('PMCC'), findsOneWidget);
    expect(find.text('4th WATCH'), findsOneWidget);
  });
}
