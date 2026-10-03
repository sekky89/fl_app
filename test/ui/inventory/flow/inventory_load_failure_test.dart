import 'package:fl_app/app/composition/inventory/inventory_repository_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_submission_providers.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:fl_app/ui/inventory/screens/counting/inventory_counting_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../support/business_app_test_harness.dart';

void main() {
  test('typed read failures are retryable while unexpected exceptions propagate', () async {
    final repository = _FailingReads();
    final container = ProviderContainer(overrides: [inventoryRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final subscription = container.listen(inventoryFlowStoreProvider, (_, _) {});
    addTearDown(subscription.close);
    final store = container.read(inventoryFlowStoreProvider.notifier);
    repository.shelfFailure = const InventoryRepositoryException(InventoryRepositoryFailureKind.network);
    await store.loadShelves();
    expect(container.read(inventoryFlowStoreProvider).phase, InventoryPhase.loadFailure);
    repository.shelfFailure = null;
    await store.loadShelves();
    repository.productFailure = const InventoryRepositoryException(InventoryRepositoryFailureKind.timeout);
    await store.selectShelf('shelf-a-01');
    expect(container.read(inventoryFlowStoreProvider).phase, InventoryPhase.loadFailure);
    repository.productFailure = null;
    await store.retryProducts();
    expect(container.read(inventoryFlowStoreProvider).phase, InventoryPhase.counting);

    final defect = StateError('unexpected product defect');
    repository.productFailure = defect;
    await expectLater(store.selectShelf('shelf-a-01'), throwsA(same(defect)));
    expect(container.read(inventoryFlowStoreProvider).phase, InventoryPhase.counting);
    expect(container.read(inventoryFlowStoreProvider).lines, hasLength(2));
    repository.shelfFailure = defect;
    await expectLater(store.loadShelves(), throwsA(same(defect)));
    expect(container.read(inventoryFlowStoreProvider).phase, InventoryPhase.counting);
  });

  test('unexpected submission error propagates and retry retains the operation', () async {
    final gateway = _UnexpectedSubmission();
    final container = ProviderContainer(
      overrides: [
        inventoryRepositoryProvider.overrideWithValue(FakeInventoryRepository(delay: Duration.zero)),
        inventorySubmissionGatewayProvider.overrideWithValue(gateway),
        inventorySubmissionContextProvider.overrideWithValue(
          const InventorySubmissionContext(
            userId: 'user',
            workflowId: 'inventory',
            actionId: 'submit',
            configurationVersion: 'v1',
            actionContractVersion: 'v1',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    final subscription = container.listen(inventoryFlowStoreProvider, (_, _) {});
    addTearDown(subscription.close);
    final store = container.read(inventoryFlowStoreProvider.notifier);
    await store.loadShelves();
    await store.selectShelf('shelf-a-01');
    store
      ..setCountedQuantity('product-001', 1)
      ..setCountedQuantity('product-002', 2)
      ..beginReview();
    await expectLater(store.submit(), throwsA(same(gateway.defect)));
    expect(container.read(inventoryFlowStoreProvider).phase, InventoryPhase.reviewing);
    expect(container.read(inventoryFlowStoreProvider).submissionFailureKind, isNull);
    await store.submit();
    expect(container.read(inventoryFlowStoreProvider).phase, InventoryPhase.completed);
    expect(gateway.commands.last, same(gateway.commands.first));
  });

  testWidgets('counting displays product failure and retries the selected shelf', (tester) async {
    final repository = _FailingReads();
    await pumpBusinessApp(tester, overrides: [inventoryRepositoryProvider.overrideWithValue(repository)]);
    await loginBusinessApp(tester);
    await openFirstWorkflow(tester);
    await openFirstInventoryItem(tester);
    final container = ProviderScope.containerOf(tester.element(find.byType(InventoryCountingScreen)));
    repository.productFailure = const InventoryRepositoryException(InventoryRepositoryFailureKind.network);
    await container.read(inventoryFlowStoreProvider.notifier).selectShelf('shelf-a-01');
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.error.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.loading.value), findsNothing);
    expect(find.byType(TextFormField), findsNothing);
    repository.productFailure = null;
    await tester.tap(find.bySemanticsIdentifier(FeedbackSemanticIds.errorRetry.value));
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(FeedbackSemanticIds.error.value), findsNothing);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(repository.requestedShelves, ['shelf-a-01', 'shelf-a-01', 'shelf-a-01']);
  });
}

final class _FailingReads implements InventoryRepository {
  final _delegate = FakeInventoryRepository(delay: Duration.zero);
  Object? shelfFailure;
  Object? productFailure;
  final requestedShelves = <String>[];

  @override
  Future<List<InventoryShelf>> loadShelves({InventoryRequestCancellation? cancellation}) async {
    // Exercise unchanged propagation of both Exception and Error instances.
    // ignore: only_throw_errors
    if (shelfFailure case final Object failure) throw failure;
    return _delegate.loadShelves(cancellation: cancellation);
  }

  @override
  Future<List<InventoryProduct>> loadProducts(String shelfId, {InventoryRequestCancellation? cancellation}) async {
    requestedShelves.add(shelfId);
    // Exercise unchanged propagation of both Exception and Error instances.
    // ignore: only_throw_errors
    if (productFailure case final Object failure) throw failure;
    return _delegate.loadProducts(shelfId, cancellation: cancellation);
  }
}

final class _UnexpectedSubmission implements InventorySubmissionGateway {
  final defect = StateError('unexpected submission defect');
  final commands = <InventorySubmissionCommand>[];
  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) async {
    commands.add(command);
    if (commands.length == 1) throw defect;
    return const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'retry'));
  }
}
