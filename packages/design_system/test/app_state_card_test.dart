import 'package:design_system/design_system.dart' as ds;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_automation_ids.dart';

void main() {
  Widget buildSubject(Widget child, {double textScaleFactor = 1}) {
    return MaterialApp(
      theme: ds.AppTheme.light(),
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScaleFactor)),
        child: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );
  }

  testWidgets('empty state exposes stable empty semantics', (tester) async {
    await tester.pumpWidget(
      buildSubject(
        const ds.StateCard(
          automationId: TestAutomationIds.state,
          variant: ds.StateCardVariant.empty,
          title: 'No results',
          message: 'Change the filter and try again.',
        ),
      ),
    );

    final semantics = tester.getSemantics(find.byKey(ValueKey<String>(TestAutomationIds.state.value)));
    expect(semantics.identifier, TestAutomationIds.state.value);
    expect(semantics.value, 'empty');
    expect(find.text('No results'), findsOneWidget);
  });

  testWidgets('error state exposes an error state and retry action', (tester) async {
    var retries = 0;
    await tester.pumpWidget(
      buildSubject(
        ds.StateCard(
          automationId: TestAutomationIds.state,
          variant: ds.StateCardVariant.error,
          title: 'Could not load',
          message: 'Check the connection and try again.',
          actionLabel: 'Retry',
          actionAutomationId: TestAutomationIds.stateAction,
          onAction: () => retries += 1,
        ),
      ),
    );

    final semantics = tester.getSemantics(find.byKey(ValueKey<String>(TestAutomationIds.state.value)));
    expect(semantics.identifier, TestAutomationIds.state.value);
    expect(semantics.value, 'error');
    expect(find.byKey(ValueKey<String>(TestAutomationIds.stateAction.value)), findsOneWidget);

    await tester.tap(find.text('Retry'));
    expect(retries, 1);
  });

  testWidgets('long error content remains visible at a large text scale', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      buildSubject(
        const ds.StateCard(
          automationId: TestAutomationIds.state,
          variant: ds.StateCardVariant.error,
          title: 'The requested information could not be loaded',
          message: 'Check the network connection, then return here and try this operation one more time.',
        ),
        textScaleFactor: 3,
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('The requested information could not be loaded'), findsOneWidget);
    expect(find.textContaining('Check the network connection'), findsOneWidget);
  });
}
