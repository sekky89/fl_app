import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/inventory_repository_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/routing/scopes/workflow_scope_lifecycle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fake_outbox_repository_handle.dart';

void main() {
  testWidgets('route pop disposes page scope before flow scope', (tester) async {
    final lifecycle = _RecordingLifecycleObserver();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          splashDelayProvider.overrideWithValue(Duration.zero),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
          workflowScopeLifecycleObserverProvider.overrideWithValue(lifecycle),
        ],
        child: const App(),
      ),
    );

    await tester.pumpAndSettle();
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

  for (final teardown in _ForcedSessionTeardown.values) {
    testWidgets('${teardown.name} bypasses a dirty page dialog and disposes page and flow scopes', (tester) async {
      final lifecycle = _RecordingLifecycleObserver();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
            splashDelayProvider.overrideWithValue(Duration.zero),
            outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
            inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
            workflowScopeLifecycleObserverProvider.overrideWithValue(lifecycle),
          ],
          child: const App(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.option.value));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).first, '1');
      await tester.pump();

      final container = ProviderScope.containerOf(tester.element(find.byType(App)));
      final controller = container.read(sessionControllerProvider.notifier);
      switch (teardown) {
        case _ForcedSessionTeardown.logout:
          controller.logout();
        case _ForcedSessionTeardown.authenticationExpiry:
          controller.authenticationExpired();
      }
      await tester.pumpAndSettle();

      expect(find.bySemanticsIdentifier('screen.login'), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
      expect(lifecycle.disposals.whereType<PageScopeDisposed>(), isNotEmpty);
      expect(lifecycle.disposals.whereType<FlowScopeDisposed>(), hasLength(1));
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
