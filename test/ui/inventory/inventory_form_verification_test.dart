import 'dart:async';

import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_submission_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/infrastructure/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/infrastructure/session/fake_session_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/business_app_test_harness.dart';

void main() {
  testWidgets('non-numeric quantity remains visible, marks the form dirty, and is focused on review', (tester) async {
    final container = ProviderContainer(
      overrides: [
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
        sessionRepositoryProvider.overrideWith(
          (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
        ),
        splashDelayProvider.overrideWithValue(Duration.zero),
        inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const App()));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.option.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first);
    await tester.pumpAndSettle();

    final provider = inventoryFlowStoreProvider;
    final firstField = find.byType(TextFormField).first;
    expect(find.byType(Form), findsOneWidget);
    expect(
      tester
          .widget<InputDecorator>(find.descendant(of: firstField, matching: find.byType(InputDecorator)))
          .decoration
          .errorText,
      isNull,
    );
    await tester.enterText(firstField, 'not-a-number');
    await tester.pump();

    expect(
      tester.widget<TextField>(find.descendant(of: firstField, matching: find.byType(TextField))).controller!.text,
      'not-a-number',
    );
    expect(container.read(provider).quantityFields.first.rawValue, 'not-a-number');
    expect(container.read(provider).quantityFields.first.errorCode, InventoryQuantityErrorCode.invalidFormat);
    expect(container.read(provider).isDirty, isTrue);

    final inputDecorator = find.descendant(of: firstField, matching: find.byType(InputDecorator));
    expect(tester.widget<InputDecorator>(inputDecorator).decoration.errorText, isNotEmpty);
    expect(tester.state<FormState>(find.byType(Form)).validate(), isFalse);

    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pump();

    expect(tester.widget<InputDecorator>(inputDecorator).decoration.errorText, isNotEmpty);
    expect(
      tester.widget<TextField>(find.descendant(of: firstField, matching: find.byType(TextField))).focusNode?.hasFocus,
      isTrue,
    );
  });

  testWidgets('validation focuses the first invalid field and duplicate submit reaches the gateway once', (
    tester,
  ) async {
    final gateway = _ControlledGateway();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
          sessionRepositoryProvider.overrideWith(
            (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
          ),
          splashDelayProvider.overrideWithValue(Duration.zero),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
          inventorySubmissionGatewayProvider.overrideWithValue(gateway),
          inventorySubmissionContextProvider.overrideWithValue(_submissionContext),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.option.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pump();

    expect(find.bySemanticsIdentifier(InventorySemanticIds.editError.value), findsOneWidget);
    final firstTextField = find.descendant(of: find.byType(TextFormField).first, matching: find.byType(TextField));
    expect(tester.widget<TextField>(firstTextField).focusNode?.hasFocus, isTrue);

    await tester.enterText(find.byType(TextFormField).at(0), '24');
    await tester.enterText(find.byType(TextFormField).at(1), '8');
    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryReview.value), findsOneWidget);

    final submit = find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value));
    await tester.tap(submit);
    await tester.tap(submit);
    await tester.pump();

    expect(gateway.commands, hasLength(1));
    expect(find.bySemanticsIdentifier(InventorySemanticIds.submitLoading.value), findsOneWidget);
    expect(submit, findsNothing);

    gateway.completer.complete(
      const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'submission-1')),
    );
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(InventorySemanticIds.submitSuccess.value), findsOneWidget);
  });

  testWidgets('expired operation shows reconciliation guidance and no retry action', (tester) async {
    final gateway = _ExpiredOperationGateway();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
          sessionRepositoryProvider.overrideWith(
            (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
          ),
          splashDelayProvider.overrideWithValue(Duration.zero),
          inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
          inventorySubmissionGatewayProvider.overrideWithValue(gateway),
          inventorySubmissionContextProvider.overrideWithValue(_submissionContext),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.option.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), '24');
    await tester.enterText(find.byType(TextFormField).at(1), '8');
    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pumpAndSettle();

    expect(find.textContaining('submission result is unknown'), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventorySemanticIds.reviewSubmit.value), findsNothing);
    expect(find.bySemanticsIdentifier(InventorySemanticIds.submitExpiredExit.value), findsOneWidget);
    expect(gateway.commands, hasLength(1));

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryReview.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(InventorySemanticIds.reviewSubmit.value), findsNothing);
    expect(gateway.commands, hasLength(1));

    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.submitExpiredExit.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(MenuSemanticIds.option.value), findsWidgets);
  });

  testWidgets('server field validation scrolls to and focuses its offscreen target item', (tester) async {
    final dataset = FixtureInventoryDataset.medium(seed: 31);
    final sourceProducts = dataset.productsByShelf[dataset.targetShelfId]!;
    final targetShelfProducts = [
      for (var index = 0; index < sourceProducts.length; index++)
        if (index % 7 == 0)
          InventoryProduct(
            id: sourceProducts[index].id,
            version: sourceProducts[index].version,
            code: sourceProducts[index].code,
            name: '${sourceProducts[index].name} ${List.filled(12, 'variable-height').join(' ')}',
            expectedQuantity: sourceProducts[index].expectedQuantity,
            unit: sourceProducts[index].unit,
          )
        else
          sourceProducts[index],
    ];
    final targetProduct = targetShelfProducts[73];
    final container = ProviderContainer(
      overrides: [
        startupAuthenticationServiceProvider.overrideWith((ref, configuration) => FixtureAuthenticationService()),
        sessionRepositoryProvider.overrideWith(
          (ref, configuration) => const FakeSessionRepository(delay: Duration.zero),
        ),
        splashDelayProvider.overrideWithValue(Duration.zero),
        inventoryRepositoryProvider.overrideWithValue(
          FakeInventoryRepository(
            delay: Duration.zero,
            shelves: dataset.shelves,
            productsByShelf: {...dataset.productsByShelf, dataset.targetShelfId: targetShelfProducts},
          ),
        ),
        inventorySubmissionGatewayProvider.overrideWithValue(_ServerValidationGateway(targetProduct.id)),
        inventorySubmissionContextProvider.overrideWithValue(_submissionContext),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const App()));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('login.submit')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(MenuSemanticIds.option.value));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsIdentifier(InventorySemanticIds.listItem.value).first);
    await tester.pumpAndSettle();
    final inventory = container.read(inventoryFlowStoreProvider.notifier);
    for (final line in container.read(inventoryFlowStoreProvider).lines) {
      inventory.setCountedQuantity(line.product.id, 1);
    }
    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey<String>(InventorySemanticIds.reviewSubmit.value)));
    await tester.pumpAndSettle();

    expect(container.read(inventoryFlowStoreProvider).submissionFieldErrors.single.targetItemId, targetProduct.id);
    expect(container.read(inventoryFlowStoreProvider).submissionNavigationIntent, isNull);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.inventoryEdit.value), findsOneWidget);
    expect(find.text(targetProduct.name), findsOneWidget);
    final targetCard = find.ancestor(of: find.text(targetProduct.name), matching: find.byType(Card));
    final targetTextField = find.descendant(of: targetCard, matching: find.byType(TextField));
    expect(tester.widget<TextField>(targetTextField).focusNode?.hasFocus, isTrue);
  });
}

const _submissionContext = InventorySubmissionContext(
  userId: 'user-1',
  workflowId: 'inventory',
  actionId: 'submit',
  configurationVersion: 'test-v1',
  actionContractVersion: 'inventory-submission-v2',
);

final class _ControlledGateway implements InventorySubmissionGateway {
  final completer = Completer<InventorySubmissionOutcome>();
  final commands = <InventorySubmissionCommand>[];

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) {
    commands.add(command);
    return completer.future;
  }
}

final class _ServerValidationGateway implements InventorySubmissionGateway {
  const _ServerValidationGateway(this.targetItemId);

  final String targetItemId;

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) => throw InventorySubmissionException(
    InventorySubmissionFailureKind.invalidRequest,
    fieldErrors: [
      InventorySubmissionFieldError(targetItemId: targetItemId, fieldId: 'quantity', code: 'quantity.out_of_range'),
    ],
  );
}

final class _ExpiredOperationGateway implements InventorySubmissionGateway {
  final commands = <InventorySubmissionCommand>[];

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) async {
    commands.add(command);
    throw const InventorySubmissionException(InventorySubmissionFailureKind.expiredOperation);
  }
}
