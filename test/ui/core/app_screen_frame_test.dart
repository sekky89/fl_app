import 'dart:ui' show SemanticsAction;

import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('keyboard dismiss area does not add a semantic tap action', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: AppScreenFrame(
          semanticId: ScreenSemanticIds.inventoryList,
          title: const Text('Fixture'),
          child: Center(
            child: ElevatedButton(onPressed: () {}, child: const Text('Child action')),
          ),
        ),
      ),
    );

    final screenSemantics = tester.getSemantics(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value));
    expect(screenSemantics.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
    expect(tester.getSemantics(find.byType(ElevatedButton)).getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
  });

  testWidgets('keeps content mounted while loading blocks screen actions', (tester) async {
    AppScreenLoading? loading = const AppScreenLoading(
      semanticId: FeedbackSemanticIds.loading,
      semanticsLabel: 'Loading records',
    );
    late StateSetter setState;
    var actions = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, update) {
            setState = update;
            return AppScreenFrame(
              semanticId: ScreenSemanticIds.inventoryList,
              title: const Text('Fixture'),
              loading: loading,
              bottomNavigationBar: TextButton(onPressed: () => actions++, child: const Text('Bottom action')),
              child: TextButton(onPressed: () => actions++, child: const Text('Ready content')),
            );
          },
        ),
      ),
    );
    final contentElement = tester.element(find.text('Ready content'));
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.loading.value), findsOneWidget);
    await tester.tap(find.text('Ready content'), warnIfMissed: false);
    await tester.tap(find.text('Bottom action'), warnIfMissed: false);
    expect(actions, 0);
    setState(() => loading = null);
    await tester.pump();
    expect(tester.element(find.text('Ready content')), same(contentElement));
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.loading.value), findsNothing);
    await tester.tap(find.text('Ready content'));
    await tester.tap(find.text('Bottom action'));
    expect(actions, 2);
  });
}
