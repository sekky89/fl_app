import 'dart:async';
import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:design_system/design_system.dart' as ds;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'test_semantic_ids.dart';

void main() {
  testWidgets('icon action exposes its stable identifier and disabled state', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ds.IconButton(
            semanticId: TestSemanticIds.primary,
            tooltip: 'Logout',
            icon: Icon(Icons.logout),
            onPressed: null,
          ),
        ),
      ),
    );

    final semantics = tester.getSemantics(find.bySemanticsIdentifier(TestSemanticIds.primary.value));
    expect(semantics.label, 'Logout');
    expect(semantics.flagsCollection.isEnabled, ui.Tristate.isFalse);
  });

  testWidgets('confirmation returns the selected typed boolean result', (tester) async {
    bool? result;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => unawaited(() async {
              result = await ds.showConfirmDialog(
                context: context,
                semanticId: TestSemanticIds.dialog,
                cancelSemanticId: TestSemanticIds.dialogCancel,
                confirmSemanticId: TestSemanticIds.dialogConfirm,
                title: 'Discard?',
                message: 'Changes will be lost.',
                cancelLabel: 'Cancel',
                confirmLabel: 'Discard',
                isDestructive: true,
              );
            }()),
            child: const Text('Open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(TestSemanticIds.dialog.value), findsOneWidget);
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
    expect(find.byType(CupertinoDialogAction), findsNWidgets(2));
    expect(find.byType(AlertDialog), findsNothing);

    final confirmAction = tester.widget<CupertinoDialogAction>(
      find.descendant(
        of: find.bySemanticsIdentifier(TestSemanticIds.dialogConfirm.value),
        matching: find.byType(CupertinoDialogAction),
      ),
    );
    expect(confirmAction.isDestructiveAction, isTrue);

    await tester.tap(find.bySemanticsIdentifier(TestSemanticIds.dialogConfirm.value));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('bottom sheet exposes a stable surface identifier', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => ds.showBottomSheet<void>(
              context: context,
              semanticId: TestSemanticIds.sheet,
              builder: (_) => Semantics(identifier: 'sheet.inventory.scan.content', child: const Text('Scanner')),
            ),
            child: const Text('Open sheet'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open sheet'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(TestSemanticIds.sheet.value), findsOneWidget);
    expect(find.bySemanticsIdentifier('sheet.inventory.scan.content'), findsOneWidget);
  });
}
