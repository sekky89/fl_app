import 'dart:ui' as ui;

import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('icon action exposes its stable identifier and disabled state', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppIconButton(
            automationId: 'menu.logout',
            tooltip: 'Logout',
            icon: Icon(Icons.logout),
            onPressed: null,
          ),
        ),
      ),
    );

    final semantics = tester.getSemantics(find.bySemanticsIdentifier('menu.logout'));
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
                automationId: 'dialog.discard',
                cancelAutomationId: 'dialog.discard.cancel',
                confirmAutomationId: 'dialog.discard.confirm',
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
    expect(find.bySemanticsIdentifier('dialog.discard'), findsOneWidget);
    final destructiveButton = tester.widget<FilledButton>(
      find.descendant(of: find.bySemanticsIdentifier('dialog.discard.confirm'), matching: find.byType(FilledButton)),
    );
    final context = tester.element(find.byType(AlertDialog));
    expect(destructiveButton.style?.backgroundColor?.resolve({}), Theme.of(context).colorScheme.error);

    await tester.tap(find.bySemanticsIdentifier('dialog.discard.confirm'));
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
              automationId: 'sheet.inventory.scan',
              builder: (_) => Semantics(identifier: 'sheet.inventory.scan.content', child: const Text('Scanner')),
            ),
            child: const Text('Open sheet'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open sheet'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier('sheet.inventory.scan'), findsOneWidget);
    expect(find.bySemanticsIdentifier('sheet.inventory.scan.content'), findsOneWidget);
  });
}
