import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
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
          sessionRepositoryProvider.overrideWith(
            (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
          ),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
        ],
        child: const App(),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(LoginSemanticIds.submit.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.menu.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.option.value).first);
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryList.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first);
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);

    final inventoryRows = find.bySemanticsIdentifier(InventorySemanticIds.listItem.value);
    expect(inventoryRows, findsNWidgets(2));
    await tester.enterText(find.descendant(of: inventoryRows.at(0), matching: find.byType(TextFormField)), '24');
    await tester.enterText(find.descendant(of: inventoryRows.at(1), matching: find.byType(TextFormField)), '8');

    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.reviewSubmit.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryReview.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.reviewSubmit.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventorySubmit.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventorySemanticIds.submitSuccess.value), findsOneWidget);
  });
}
