import 'package:design_system/design_system.dart' as ds;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_automation_ids.dart';

void main() {
  testWidgets('exposes blocking content and typed action slots', (tester) async {
    var primaryCalls = 0;
    var secondaryCalls = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ds.BlockingOverlay(
            automationId: TestAutomationIds.overlay,
            primaryActionAutomationId: TestAutomationIds.overlayPrimary,
            title: 'Update required',
            message: 'Install the latest version.',
            primaryActionLabel: 'Update',
            onPrimaryAction: () => primaryCalls++,
            secondaryActionLabel: 'Later',
            secondaryActionAutomationId: TestAutomationIds.overlaySecondary,
            onSecondaryAction: () => secondaryCalls++,
          ),
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(TestAutomationIds.overlay.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(TestAutomationIds.overlayPrimary.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(TestAutomationIds.overlaySecondary.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(TestAutomationIds.overlaySecondary.value));
    await tester.tap(find.bySemanticsIdentifier(TestAutomationIds.overlayPrimary.value));

    expect(primaryCalls, 1);
    expect(secondaryCalls, 1);
  });
}
