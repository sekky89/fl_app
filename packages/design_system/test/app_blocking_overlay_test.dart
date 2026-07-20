import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('exposes blocking content and typed action slots', (tester) async {
    var primaryCalls = 0;
    var secondaryCalls = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppBlockingOverlay(
            automationId: 'test.overlay',
            title: 'Update required',
            message: 'Install the latest version.',
            primaryActionLabel: 'Update',
            onPrimaryAction: () => primaryCalls++,
            secondaryActionLabel: 'Later',
            onSecondaryAction: () => secondaryCalls++,
          ),
        ),
      ),
    );

    expect(find.bySemanticsIdentifier('test.overlay'), findsOneWidget);
    expect(find.bySemanticsIdentifier('test.overlay.primary'), findsOneWidget);
    expect(find.bySemanticsIdentifier('test.overlay.secondary'), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier('test.overlay.secondary'));
    await tester.tap(find.bySemanticsIdentifier('test.overlay.primary'));

    expect(primaryCalls, 1);
    expect(secondaryCalls, 1);
  });
}
