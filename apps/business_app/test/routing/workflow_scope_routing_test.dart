import 'package:design_system/design_system.dart';
import 'package:fl_app/app.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_scope_lifecycle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('route pop disposes page scope before flow scope', (tester) async {
    final lifecycle = _RecordingLifecycleObserver();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
          workflowScopeLifecycleObserverProvider.overrideWithValue(lifecycle),
        ],
        child: const App(),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.option.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first);
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryEdit.value), findsOneWidget);
    expect(lifecycle.disposals, isEmpty);

    await tester.enterText(find.byType(TextFormField).first, '1');
    await tester.pump();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.tap(find.descendant(of: find.byType(AlertDialog), matching: find.byType(FilledButton)));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);

    final pageDisposalsAfterCountPop = lifecycle.disposals.whereType<PageScopeDisposed>().toList();
    expect(pageDisposalsAfterCountPop, hasLength(1));
    expect(pageDisposalsAfterCountPop.single.pageInstanceId.value, 'count-shelf-a-01');
    expect(lifecycle.disposals.whereType<FlowScopeDisposed>(), isEmpty);

    final flowInstanceId = pageDisposalsAfterCountPop.single.pageInstanceId.flowInstanceId;
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);

    expect(
      lifecycle.disposals.whereType<PageScopeDisposed>().map((event) => event.pageInstanceId.value),
      containsAll(<String>['count-shelf-a-01', 'shelf-list']),
    );
    expect(lifecycle.disposals.whereType<FlowScopeDisposed>().map((event) => event.flowInstanceId), [flowInstanceId]);
  });
}

final class _RecordingLifecycleObserver implements WorkflowScopeLifecycleObserver {
  final disposals = <WorkflowScopeDisposal>[];

  @override
  void didDispose(WorkflowScopeDisposal disposal) {
    disposals.add(disposal);
  }
}
