import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/inventory_repository_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login, count an inventory shelf, and submit it', (tester) async {
    final semantics = tester.ensureSemantics();
    addTearDown(semantics.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
        ],
        child: const App(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.login.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(LoginAutomationIds.submit.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.option.value).first);
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first);
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryEdit.value), findsOneWidget);

    final inventoryRows = find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value);
    expect(inventoryRows, findsNWidgets(2));
    await tester.enterText(find.descendant(of: inventoryRows.at(0), matching: find.byType(TextFormField)), '24');
    await tester.enterText(find.descendant(of: inventoryRows.at(1), matching: find.byType(TextFormField)), '8');

    await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.reviewSubmit.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryReview.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.reviewSubmit.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventorySubmit.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.submitSuccess.value), findsOneWidget);
  });
}
