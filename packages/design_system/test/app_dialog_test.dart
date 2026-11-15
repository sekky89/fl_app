import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:design_system/design_system.dart' as ds;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('base dialog renders any number of independently styled actions', (tester) async {
    final selected = <int>[];
    const customStyle = TextStyle(fontSize: 19);
    await tester.pumpWidget(
      MaterialApp(
        home: ds.AppDialog(
          semanticId: const ds.SemanticId('dialog.base'),
          title: 'Choose',
          message: 'Select an option',
          actions: [
            for (var index = 0; index < 3; index++)
              ds.AppDialogAction(
                semanticId: ds.SemanticId('dialog.action.$index'),
                label: 'Option $index',
                textStyle: index == 2 ? customStyle : null,
                onPressed: () => selected.add(index),
              ),
          ],
        ),
      ),
    );

    expect(find.byType(CupertinoDialogAction), findsNWidgets(3));
    final thirdAction = tester.widget<CupertinoDialogAction>(
      find.descendant(of: find.bySemanticsIdentifier('dialog.action.2'), matching: find.byType(CupertinoDialogAction)),
    );
    expect(thirdAction.textStyle, customStyle);
    await tester.tap(find.bySemanticsIdentifier('dialog.action.2'));
    expect(selected, [2]);
  });

  testWidgets('notification shows one OK action and closes on acknowledgement', (tester) async {
    var acknowledged = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => unawaited(() async {
              await ds.showNotificationDialog(
                context: context,
                semanticId: const ds.SemanticId('dialog.notice'),
                okSemanticId: const ds.SemanticId('dialog.notice.ok'),
                title: 'Done',
                message: 'Saved',
                okLabel: 'OK',
              );
              acknowledged = true;
            }()),
            child: const Text('Open'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoDialogAction), findsOneWidget);
    expect(find.bySemanticsIdentifier('dialog.notice'), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier('dialog.notice.ok'));
    await tester.pumpAndSettle();
    expect(acknowledged, isTrue);
    expect(find.byType(CupertinoAlertDialog), findsNothing);
  });
}
