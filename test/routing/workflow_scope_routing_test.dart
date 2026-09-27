import 'dart:async';

import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/business_app_test_harness.dart';

void main() {
  testWidgets('route pop disposes screen scope before flow scope', (tester) async {
    await pumpBusinessApp(
      tester,
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
      ],
    );

    await loginBusinessApp(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);

    await openFirstWorkflow(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);

    await openFirstInventoryItem(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);
    const shelfScreenId = WorkflowScreen.shelves;
    const countingScreenId = WorkflowScreen.counting;
    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isTrue);
    expect(container.exists(workflowScreenControllerProvider(countingScreenId)), isTrue);
    expect(container.exists(inventoryFlowStoreProvider), isTrue);

    await tester.enterText(find.byType(TextFormField).first, '1');
    await tester.pump();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.dialog.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.dialogConfirm.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);

    await container.pump();
    expect(container.exists(workflowScreenControllerProvider(countingScreenId)), isFalse);
    expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isTrue);
    expect(container.exists(inventoryFlowStoreProvider), isTrue);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    await container.pump();
    expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isFalse);
    expect(container.exists(inventoryFlowStoreProvider), isFalse);

    await openFirstWorkflow(tester);
    await openFirstInventoryItem(tester);
    expect(container.read(inventoryFlowStoreProvider).quantityInputValues.values, everyElement(isEmpty));
    expect(container.read(inventoryFlowStoreProvider).selectedShelf?.id, 'shelf-a-01');
  });

  testWidgets('rapid flow exit and reentry starts a fresh flow during the exit transition', (tester) async {
    await pumpBusinessApp(
      tester,
      overrides: [
        splashDelayProvider.overrideWithValue(Duration.zero),
        inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
      ],
    );
    await loginBusinessApp(tester);
    await openFirstWorkflow(tester);
    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    final oldStore = container.read(inventoryFlowStoreProvider.notifier);
    unawaited(oldStore.selectShelf('shelf-a-01'));
    await tester.pumpAndSettle();
    oldStore.setQuantityInput('product-001', '9');
    final router = container.read(routerProvider);
    final location = router.routeInformationProvider.value.uri.toString();
    router.pop();
    await tester.pump();
    unawaited(router.push<void>(location));
    await tester.pumpAndSettle();
    expect(container.read(inventoryFlowStoreProvider.notifier), isNot(same(oldStore)));
    expect(container.read(inventoryFlowStoreProvider).quantityInputValues.values, everyElement(isEmpty));
  });

  for (final teardown in _ForcedSessionTeardown.values) {
    testWidgets('${teardown.name} bypasses a dirty screen dialog and disposes screen and flow scopes', (tester) async {
      await pumpBusinessApp(
        tester,
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
        ],
      );
      await loginBusinessApp(tester);
      await openFirstWorkflow(tester);
      await openFirstInventoryItem(tester);
      const shelfScreenId = WorkflowScreen.shelves;
      const countingScreenId = WorkflowScreen.counting;
      await tester.enterText(find.byType(TextFormField).first, '1');
      await tester.pump();

      final container = ProviderScope.containerOf(tester.element(find.byType(App)));
      expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isTrue);
      expect(container.exists(workflowScreenControllerProvider(countingScreenId)), isTrue);
      expect(container.exists(inventoryFlowStoreProvider), isTrue);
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
      await container.pump();
      expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isFalse);
      expect(container.exists(workflowScreenControllerProvider(countingScreenId)), isFalse);
      expect(container.exists(inventoryFlowStoreProvider), isFalse);
    });
  }
}

enum _ForcedSessionTeardown { logout, authenticationExpiry }
