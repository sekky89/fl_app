import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/business_app_test_harness.dart';

void main() {
  testWidgets('fake login loads the dynamic workflow menu', (tester) async {
    await pumpBusinessApp(
      tester,
      overrides: [inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero))],
    );
    expect(find.byKey(const ValueKey<String>('login.submit')), findsOneWidget);

    await loginBusinessApp(tester);

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(MenuSemanticIds.option.value), findsOneWidget);

    await openFirstWorkflow(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);

    await openFirstInventoryItem(tester);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);

    final quantityFields = find.byType(TextFormField);
    expect(quantityFields, findsNWidgets(2));
    await tester.enterText(quantityFields.at(0), '24');
    await tester.enterText(quantityFields.at(1), '8');
    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryReview.value), findsOneWidget);
    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(InventorySemanticIds.submitSuccess.value), findsOneWidget);
  });
}
