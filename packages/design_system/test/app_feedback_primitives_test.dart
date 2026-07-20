import 'dart:ui' as ui;

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_automation_ids.dart';

void main() {
  testWidgets('icon action exposes its stable identifier and disabled state', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppIconButton(
            automationId: TestAutomationIds.primary,
            tooltip: 'Logout',
            icon: Icon(Icons.logout),
            onPressed: null,
          ),
        ),
      ),
    );

    final semantics = tester.getSemantics(find.bySemanticsIdentifier(TestAutomationIds.primary.value));
    expect(semantics.label, 'Logout');
    expect(semantics.flagsCollection.isEnabled, ui.Tristate.isFalse);
  });

  testWidgets('confirmation returns the selected typed boolean result', (tester) async {
    bool? result;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              result = await showAppConfirmDialog(
                context: context,
                automationId: TestAutomationIds.dialog,
                cancelAutomationId: TestAutomationIds.dialogCancel,
                confirmAutomationId: TestAutomationIds.dialogConfirm,
                title: 'Discard?',
                message: 'Changes will be lost.',
                cancelLabel: 'Cancel',
                confirmLabel: 'Discard',
                isDestructive: true,
              );
            },
            child: const Text('Open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(TestAutomationIds.dialog.value), findsOneWidget);
    final destructiveButton = tester.widget<FilledButton>(
      find.descendant(
        of: find.bySemanticsIdentifier(TestAutomationIds.dialogConfirm.value),
        matching: find.byType(FilledButton),
      ),
    );
    final context = tester.element(find.byType(AlertDialog));
    expect(destructiveButton.style?.backgroundColor?.resolve({}), Theme.of(context).colorScheme.error);

    await tester.tap(find.bySemanticsIdentifier(TestAutomationIds.dialogConfirm.value));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('bottom sheet exposes a stable surface identifier', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showAppBottomSheet<void>(
              context: context,
              automationId: TestAutomationIds.sheet,
              builder: (_) => Semantics(identifier: 'sheet.inventory.scan.content', child: const Text('Scanner')),
            ),
            child: const Text('Open sheet'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open sheet'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(TestAutomationIds.sheet.value), findsOneWidget);
    expect(find.bySemanticsIdentifier('sheet.inventory.scan.content'), findsOneWidget);
  });
}
