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
          state: AppScreenReady(
            Center(
              child: ElevatedButton(onPressed: () {}, child: const Text('Child action')),
            ),
          ),
        ),
      ),
    );

    final screenSemantics = tester.getSemantics(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value));
    expect(screenSemantics.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
    expect(tester.getSemantics(find.byType(ElevatedButton)).getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
  });

  testWidgets('keeps ready content mounted beneath loading and renders failure state', (tester) async {
    AppScreenBodyState bodyState = const AppScreenReady(
      Text('Ready content'),
      loading: AppScreenLoading(semanticId: FeedbackSemanticIds.loading, semanticsLabel: 'Loading records'),
    );
    late StateSetter setState;
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, update) {
            setState = update;
            return AppScreenFrame(
              semanticId: ScreenSemanticIds.inventoryList,
              title: const Text('Fixture'),
              state: bodyState,
              semanticsValue: 'Fixture state',
              bottomNavigationBar: const Text('Bottom action'),
            );
          },
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value)).value,
      'Fixture state',
    );
    expect(find.text('Bottom action'), findsOneWidget);
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.loading.value), findsOneWidget);
    expect(find.text('Ready content'), findsOneWidget);
    final contentElement = tester.element(find.text('Ready content'));
    expect(find.byWidgetPredicate((widget) => widget is AbsorbPointer && widget.absorbing), findsWidgets);

    setState(() => bodyState = const AppScreenReady(Text('Ready content')));
    await tester.pump();
    expect(tester.element(find.text('Ready content')), same(contentElement));
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.loading.value), findsNothing);

    setState(
      () => bodyState = AppScreenFailure(
        semanticId: FeedbackSemanticIds.error,
        title: 'Could not load',
        retryLabel: 'Retry',
        onRetry: () => retries++,
      ),
    );
    await tester.pump();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.error.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.errorRetry.value));
    expect(retries, 1);
  });
}
