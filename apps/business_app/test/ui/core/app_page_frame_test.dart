import 'package:fl_app/ui/core/ui/app_page_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders typed loading, ready, and failure states under one screen contract', (tester) async {
    AppPageBodyState bodyState = const AppPageLoading(semanticsLabel: 'Loading records');
    late StateSetter setState;
    var retries = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, update) {
            setState = update;
            return AppPageFrame(automationId: 'screen.fixture', title: const Text('Fixture'), state: bodyState);
          },
        ),
      ),
    );

    expect(find.bySemanticsIdentifier('screen.fixture'), findsOneWidget);
    expect(find.bySemanticsIdentifier('screen.fixture.loading'), findsOneWidget);

    setState(() => bodyState = const AppPageReady(Text('Ready content')));
    await tester.pump();
    expect(find.text('Ready content'), findsOneWidget);
    expect(find.bySemanticsIdentifier('screen.fixture.loading'), findsNothing);

    setState(() => bodyState = AppPageFailure(title: 'Could not load', retryLabel: 'Retry', onRetry: () => retries++));
    await tester.pump();
    expect(find.bySemanticsIdentifier('screen.fixture.error'), findsOneWidget);
    await tester.tap(find.bySemanticsIdentifier('screen.fixture.error.action'));
    expect(retries, 1);
  });
}
