import 'package:design_system/design_system.dart' as ds;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_automation_ids.dart';

void main() {
  Widget buildSubject(Widget child, {double textScaleFactor = 1, ThemeData? theme}) {
    return MaterialApp(
      theme: theme ?? ds.AppTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScaleFactor)),
        child: Scaffold(body: Center(child: child)),
      ),
    );
  }

  testWidgets('primary button exposes a stable identifier and invokes its callback', (tester) async {
    var presses = 0;
    await tester.pumpWidget(
      buildSubject(ds.Button(automationId: TestAutomationIds.primary, label: 'Save', onPressed: () => presses += 1)),
    );

    final semantics = tester.getSemantics(find.byKey(ValueKey<String>(TestAutomationIds.primary.value)));
    expect(semantics.identifier, TestAutomationIds.primary.value);
    expect(semantics.value, 'idle');
    expect(semantics.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);

    await tester.tap(find.byType(FilledButton));
    expect(presses, 1);
  });

  testWidgets('disabled button cannot be invoked', (tester) async {
    await tester.pumpWidget(
      buildSubject(const ds.Button(automationId: TestAutomationIds.disabled, label: 'Unavailable', onPressed: null)),
    );

    final semantics = tester.getSemantics(find.byKey(ValueKey<String>(TestAutomationIds.disabled.value)));
    expect(semantics.value, 'disabled');
    expect(semantics.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
  });

  testWidgets('loading button cannot be invoked and exposes its async state', (tester) async {
    var presses = 0;
    await tester.pumpWidget(
      buildSubject(
        ds.Button(
          automationId: TestAutomationIds.loading,
          label: 'Submit',
          isLoading: true,
          onPressed: () => presses += 1,
        ),
      ),
    );

    final semantics = tester.getSemantics(find.byKey(ValueKey<String>(TestAutomationIds.loading.value)));
    expect(semantics.value, 'loading');
    expect(semantics.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    expect(presses, 0);
  });

  testWidgets('long labels remain usable at a large text scale', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      buildSubject(
        ds.Button(
          automationId: TestAutomationIds.primary,
          label: 'Continue with this intentionally long action label',
          expand: true,
          onPressed: () {},
        ),
        textScaleFactor: 3,
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Continue with this intentionally long action label'), findsOneWidget);
    expect(tester.getSize(find.byType(FilledButton)).height, greaterThanOrEqualTo(48));
  });
}
