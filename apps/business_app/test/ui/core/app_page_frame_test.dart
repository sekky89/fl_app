import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/ui/core/ui/app_page_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders typed loading, ready, and failure states under one screen contract', (tester) async {
    AppPageBodyState bodyState = const AppPageLoading(
      automationId: FeedbackAutomationIds.loading,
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
              automationId: ScreenAutomationIds.inventoryList,
              title: const Text('Fixture'),
              state: bodyState,
            );
          },
        ),
      ),
    );

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(FeedbackAutomationIds.loading.value), findsOneWidget);

    setState(() => bodyState = const AppPageReady(Text('Ready content')));
    await tester.pump();
    expect(find.text('Ready content'), findsOneWidget);
    expect(find.bySemanticsIdentifier(FeedbackAutomationIds.loading.value), findsNothing);

    setState(
      () => bodyState = AppPageFailure(
        automationId: FeedbackAutomationIds.error,
        title: 'Could not load',
        retryLabel: 'Retry',
        onRetry: () => retries++,
      ),
    );
    await tester.pump();
    expect(find.bySemanticsIdentifier(FeedbackAutomationIds.error.value), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier(FeedbackAutomationIds.errorRetry.value));
    expect(retries, 1);
  });
}
