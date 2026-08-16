import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('exposes determinate progress through semantics', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightVariant(),
        home: const Scaffold(
          body: AppProgressIndicator(
            automationId: AutomationId('test.list-progress'),
            percent: 37,
            semanticsLabel: 'Progress',
          ),
        ),
      ),
    );

    final indicator = tester.widget<CircularProgressIndicator>(find.byType(CircularProgressIndicator));
    expect(indicator.value, 0.37);

    final semanticsData = tester.getSemantics(find.byType(AppProgressIndicator)).getSemanticsData();
    expect(semanticsData.identifier, 'test.list-progress');
    expect(semanticsData.label, 'Progress');
    expect(semanticsData.value, '37%');
    semantics.dispose();
  });

  test('rejects percentages outside zero through one hundred', () {
    expect(
      () => AppProgressIndicator(
        automationId: const AutomationId('test.negative'),
        percent: -1,
        semanticsLabel: 'Progress',
      ),
      throwsAssertionError,
    );
    expect(
      () => AppProgressIndicator(
        automationId: const AutomationId('test.over-one-hundred'),
        percent: 101,
        semanticsLabel: 'Progress',
      ),
      throwsAssertionError,
    );
  });
}
