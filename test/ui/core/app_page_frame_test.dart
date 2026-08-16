import 'dart:ui' show SemanticsAction;

import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_page_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('keyboard dismiss area does not add a semantic tap action', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: AppPageFrame(
          semanticId: ScreenSemanticIds.inventoryList,
          title: const Text('Fixture'),
          state: AppPageReady(
            Center(
              child: ElevatedButton(onPressed: () {}, child: const Text('Child action')),
            ),
          ),
        ),
      ),
    );

    final pageSemantics = tester.getSemantics(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value));
    expect(pageSemantics.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
    expect(tester.getSemantics(find.byType(ElevatedButton)).getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
  });

  testWidgets('renders typed loading, ready, and failure states under one screen contract', (tester) async {
    AppPageBodyState bodyState = const AppPageLoading(
      semanticId: FeedbackSemanticIds.loading,
      semanticsLabel: 'Loading records',
    );
    late StateSetter setState;
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, update) {
            setState = update;
            return AppPageFrame(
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

    setState(() => bodyState = const AppPageReady(Text('Ready content')));
    await tester.pump();
    expect(find.text('Ready content'), findsOneWidget);
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.loading.value), findsNothing);

    setState(
      () => bodyState = AppPageFailure(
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
