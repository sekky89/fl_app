import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/business_app_test_harness.dart';

void main() {
  testWidgets('fake login loads the dynamic workflow menu', (tester) async {
    await pumpBusinessApp(tester);
    expect(find.byKey(const ValueKey<String>('login.submit')), findsOneWidget);

    await loginBusinessApp(tester);

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(MenuAutomationIds.option.value), findsOneWidget);

    await openFirstWorkflow(tester);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);

    await openFirstInventoryItem(tester);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryEdit.value), findsOneWidget);

    final quantityFields = find.byType(TextFormField);
    expect(quantityFields, findsNWidgets(2));
    await tester.enterText(quantityFields.at(0), '24');
    await tester.enterText(quantityFields.at(1), '8');
    await tester.tap(find.byKey(ValueKey<String>(InventoryAutomationIds.reviewSubmit.value)));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryReview.value), findsOneWidget);
    await tester.tap(find.byKey(ValueKey<String>(InventoryAutomationIds.reviewSubmit.value)));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.submitSuccess.value), findsOneWidget);
  });
}
