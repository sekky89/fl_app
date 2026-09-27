import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/routing/scopes/workflow_scope_lifecycle.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/business_app_test_harness.dart';

void main() {
  testWidgets('route pop disposes page scope before flow scope', (tester) async {
    final lifecycle = _RecordingLifecycleObserver();
    await pumpBusinessApp(
      tester,
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
        workflowScopeLifecycleObserverProvider.overrideWithValue(lifecycle),
      ],
    );

    await loginBusinessApp(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);

    await openFirstWorkflow(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);

    await openFirstInventoryItem(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);
    expect(lifecycle.disposals, isEmpty);

    await tester.enterText(find.byType(TextFormField).first, '1');
    await tester.pump();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.dialog.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogConfirm.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);

    final pageDisposalsAfterCountPop = lifecycle.disposals.whereType<PageScopeDisposed>().toList();
    expect(pageDisposalsAfterCountPop, hasLength(1));
    expect(pageDisposalsAfterCountPop.single.pageInstanceId.value, 'count-shelf-a-01');
    expect(lifecycle.disposals.whereType<FlowScopeDisposed>(), isEmpty);

    final flowInstanceId = pageDisposalsAfterCountPop.single.pageInstanceId.flowInstanceId;
    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isTrue);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    await container.pump();
    expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isFalse);

    expect(
      lifecycle.disposals.whereType<PageScopeDisposed>().map((event) => event.pageInstanceId.value),
      containsAll(<String>['count-shelf-a-01', 'shelf-list']),
    );
    expect(lifecycle.disposals.whereType<FlowScopeDisposed>().map((event) => event.flowInstanceId), [flowInstanceId]);
  });

  for (final teardown in _ForcedSessionTeardown.values) {
    testWidgets('${teardown.name} bypasses a dirty page dialog and disposes page and flow scopes', (tester) async {
      final lifecycle = _RecordingLifecycleObserver();
      await pumpBusinessApp(
        tester,
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
          workflowScopeLifecycleObserverProvider.overrideWithValue(lifecycle),
        ],
      );
      await loginBusinessApp(tester);
      await openFirstWorkflow(tester);
      await openFirstInventoryItem(tester);
      await tester.enterText(find.byType(TextFormField).first, '1');
      await tester.pump();

      final container = ProviderScope.containerOf(tester.element(find.byType(App)));
      final controller = container.read(bootstrapStoreProvider.notifier);
      switch (teardown) {
        case _ForcedSessionTeardown.logout:
          await controller.logout();
        case _ForcedSessionTeardown.authenticationExpiry:
          await controller.authenticationExpired();
      }
      await tester.pumpAndSettle();

      expect(find.bySemanticsIdentifier('screen.login'), findsOneWidget);
      expect(find.bySemanticsIdentifier(FeedbackSemanticIds.dialog.value), findsNothing);
      expect(lifecycle.disposals.whereType<PageScopeDisposed>(), isNotEmpty);
      final flowDisposals = lifecycle.disposals.whereType<FlowScopeDisposed>().toList();
      expect(flowDisposals, hasLength(1));
      final flowInstanceId = flowDisposals.single.flowInstanceId;
      await container.pump();
      expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isFalse);
    });
  }
}

enum _ForcedSessionTeardown { logout, authenticationExpiry }

final class _RecordingLifecycleObserver implements WorkflowScopeLifecycleObserver {
  final disposals = <WorkflowScopeDisposal>[];

  @override
  void didDispose(WorkflowScopeDisposal disposal) {
    disposals.add(disposal);
  }
}
