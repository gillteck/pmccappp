import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pmccapp2/main.dart';

void main() {
  testWidgets('PMCCApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: PMCCApp(),
      ),
    );

    expect(find.text('PMCC 4th Watch'), findsOneWidget);
  });
}
