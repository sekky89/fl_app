import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/app.dart';
import 'package:fl_app/app/providers/inventory_submission_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('validation focuses the first invalid field and duplicate submit reaches the gateway once', (
    tester,
  ) async {
    final gateway = _ControlledGateway();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(const FakeSessionRepository(delay: Duration.zero)),
          splashDelayProvider.overrideWithValue(Duration.zero),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
          inventorySubmissionGatewayProvider.overrideWithValue(gateway),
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

    await tester.tap(find.byKey(ValueKey<String>(InventoryAutomationIds.reviewSubmit.value)));
    await tester.pump();

    expect(find.bySemanticsIdentifier(InventoryAutomationIds.editError.value), findsOneWidget);
    final firstTextField = find.descendant(of: find.byType(TextFormField).first, matching: find.byType(TextField));
    expect(tester.widget<TextField>(firstTextField).focusNode?.hasFocus, isTrue);

    await tester.enterText(find.byType(TextFormField).at(0), '24');
    await tester.enterText(find.byType(TextFormField).at(1), '8');
    await tester.tap(find.byKey(ValueKey<String>(InventoryAutomationIds.reviewSubmit.value)));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.inventoryReview.value), findsOneWidget);

    final submit = find.byKey(ValueKey<String>(InventoryAutomationIds.reviewSubmit.value));
    await tester.tap(submit);
    await tester.tap(submit);
    await tester.pump();

    expect(gateway.commands, hasLength(1));
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.submitLoading.value), findsOneWidget);
    expect(submit, findsNothing);

    gateway.completer.complete(
      const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'submission-1')),
    );
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(InventoryAutomationIds.submitSuccess.value), findsOneWidget);
  });
}

final class _ControlledGateway implements InventorySubmissionGateway {
  final completer = Completer<InventorySubmissionOutcome>();
  final commands = <InventorySubmissionCommand>[];

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) {
    commands.add(command);
    return completer.future;
  }
}
