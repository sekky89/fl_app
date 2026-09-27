import 'dart:async';
import 'dart:ui' show SemanticsAction;

import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    for (final itemCount in [0, 1, 30]) {
      testWidgets('refreshes $itemCount items on $platform and waits without duplicate calls', (tester) async {
        final completion = Completer<void>();
        var calls = 0;
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData(platform: platform),
            home: AppScreenFrame(
              semanticId: ScreenSemanticIds.inventoryList,
              title: const Text('Fixture'),
              onRefresh: () {
                calls++;
                return completion.future;
              },
              child: ListView.builder(
                itemCount: itemCount,
                itemBuilder: (_, index) => SizedBox(height: 80, child: Text('Item $index')),
              ),
            ),
          ),
        );

        await tester.drag(find.byType(ListView), const Offset(0, 400));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(calls, 1);
        expect(find.byType(RefreshProgressIndicator), findsOneWidget);
        await tester.drag(find.byType(ListView), const Offset(0, 400));
        await tester.pump(const Duration(seconds: 1));
        expect(calls, 1);

        completion.complete();
        await tester.pumpAndSettle();
        expect(find.byType(RefreshProgressIndicator), findsNothing);
        await tester.drag(find.byType(ListView), const Offset(0, 400));
        await tester.pumpAndSettle();
        expect(calls, 2);
      });
    }
  }

  testWidgets('does not enable refresh without a callback', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: AppScreenFrame(
          semanticId: ScreenSemanticIds.inventoryList,
          title: const Text('Fixture'),
          child: ListView(children: const [Text('Content')]),
        ),
      ),
    );
    await tester.drag(find.byType(ListView), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(find.byType(RefreshIndicator), findsNothing);
    expect(find.text('Content'), findsOneWidget);
  });

  testWidgets('loading blocks refresh and preserves content when released', (tester) async {
    var isLoading = true;
    var calls = 0;
    late StateSetter setState;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (_, update) {
            setState = update;
            return AppScreenFrame(
              semanticId: ScreenSemanticIds.inventoryList,
              title: const Text('Fixture'),
              loading: isLoading ? const AppScreenLoading(semanticId: FeedbackSemanticIds.loading) : null,
              onRefresh: () async {
                calls++;
              },
              child: ListView(children: const [Text('Content')]),
            );
          },
        ),
      ),
    );
    final content = tester.element(find.text('Content'));
    await tester.drag(find.byType(ListView), const Offset(0, 400), warnIfMissed: false);
    await tester.pump();
    expect(calls, 0);
    setState(() => isLoading = false);
    await tester.pump();
    expect(tester.element(find.text('Content')), same(content));
    await tester.drag(find.byType(ListView), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(calls, 1);
  });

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
