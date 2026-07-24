import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_outbox_repository_handle.dart';

void main() {
  testWidgets('fake login loads the dynamic workflow menu', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          outboxRepositoryHandleProvider.overrideWithValue(createFakeOutboxRepositoryHandle()),
        ],
        child: const App(),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey<String>('login.submit')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.menu.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(MenuAutomationIds.option.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(MenuAutomationIds.option.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryList.value), findsOneWidget);

    await tester.tap(find.bySemanticsIdentifier(InventoryAutomationIds.listItem.value).first);
    await tester.pumpAndSettle();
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
