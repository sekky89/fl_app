import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:fl_app/ui/inventory/screens/counting/inventory_counting_screen.dart';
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
    final flowInstanceId = tester.widget<InventoryCountingScreen>(find.byType(InventoryCountingScreen)).flowInstanceId;
    final shelfScreenId = ScreenInstanceId(flowInstanceId: flowInstanceId, value: 'shelf-list');
    final countingScreenId = ScreenInstanceId(flowInstanceId: flowInstanceId, value: 'count-shelf-a-01');
    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isTrue);
    expect(container.exists(workflowScreenControllerProvider(countingScreenId)), isTrue);
    expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isTrue);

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
    expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isTrue);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    await container.pump();
    expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isFalse);
    expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isFalse);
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
      final flowInstanceId = tester.widget<InventoryCountingScreen>(find.byType(InventoryCountingScreen)).flowInstanceId;
      final shelfScreenId = ScreenInstanceId(flowInstanceId: flowInstanceId, value: 'shelf-list');
      final countingScreenId = ScreenInstanceId(flowInstanceId: flowInstanceId, value: 'count-shelf-a-01');
      await tester.enterText(find.byType(TextFormField).first, '1');
      await tester.pump();

      final container = ProviderScope.containerOf(tester.element(find.byType(App)));
      expect(container.exists(workflowScreenControllerProvider(shelfScreenId)), isTrue);
      expect(container.exists(workflowScreenControllerProvider(countingScreenId)), isTrue);
      expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isTrue);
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
      expect(container.exists(inventoryFlowStoreProvider(flowInstanceId)), isFalse);
    });
  }
}

enum _ForcedSessionTeardown { logout, authenticationExpiry }
