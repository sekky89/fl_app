import 'package:design_system/design_system.dart' as ds;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('exposes determinate progress through semantics', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: ds.AppTheme.lightVariant(),
        home: const Scaffold(
          body: ds.ProgressIndicator(
            automationId: ds.AutomationId('test.list-progress'),
            percent: 37,
            semanticsLabel: 'Progress',
          ),
        ),
      ),
    );

    final indicator = tester.widget<CircularProgressIndicator>(find.byType(CircularProgressIndicator));
    expect(indicator.value, 0.37);

    final semanticsData = tester.getSemantics(find.byType(ds.ProgressIndicator)).getSemanticsData();
    expect(semanticsData.identifier, 'test.list-progress');
    expect(semanticsData.label, 'Progress');
    expect(semanticsData.value, '37%');
    semantics.dispose();
  });

  test('rejects percentages outside zero through one hundred', () {
    expect(
      () => ds.ProgressIndicator(
        automationId: const ds.AutomationId('test.negative'),
        percent: -1,
        semanticsLabel: 'Progress',
      ),
      throwsAssertionError,
    );
    expect(
      () => ds.ProgressIndicator(
        automationId: const ds.AutomationId('test.over-one-hundred'),
        percent: 101,
        semanticsLabel: 'Progress',
      ),
      throwsAssertionError,
    );
  });
}
