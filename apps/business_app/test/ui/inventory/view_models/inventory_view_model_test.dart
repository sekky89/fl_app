import 'dart:async';

import 'package:fl_app/app/providers/inventory_submission_providers.dart';
import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads fixture shelf and products then applies a scan event only once', () async {
    final repository = FakeInventoryRepository(delay: Duration.zero);
    final container = _container(repository);
    addTearDown(container.dispose);
    final provider = inventoryViewModelProvider('flow-1');
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);

    await viewModel.loadShelves();
    expect(container.read(provider).phase, InventoryPhase.choosingShelf);
    expect(container.read(provider).shelves, fixtureInventoryShelves);

    await viewModel.selectShelf('shelf-a-01');
    expect(container.read(provider).phase, InventoryPhase.counting);
    expect(container.read(provider).lines, hasLength(2));

    final scan = fixtureInventoryScans.first;
    expect(viewModel.applyScan(scan), InventoryActionResult.accepted);
    expect(viewModel.applyScan(scan), InventoryActionResult.duplicateScan);
    expect(container.read(provider).lines.first.countedQuantity, 1);
    expect(container.read(provider).appliedScanEventIds, {scan.eventId});
  });

  test('client validation prevents review until every quantity is valid', () async {
    final repository = FakeInventoryRepository(delay: Duration.zero);
    final container = _container(repository);
    addTearDown(container.dispose);
    final provider = inventoryViewModelProvider('flow-2');
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');

    expect(viewModel.beginReview(), InventoryActionResult.validationFailed);
    expect(container.read(provider).validationIssues, [InventoryValidationIssue.quantityRequired]);

    expect(viewModel.setCountedQuantity('product-001', -1), InventoryActionResult.accepted);
    expect(container.read(provider).validationIssues, contains(InventoryValidationIssue.quantityNegative));
    expect(viewModel.setCountedQuantity('product-002', 2), InventoryActionResult.accepted);
    expect(viewModel.beginReview(), InventoryActionResult.validationFailed);
    expect(container.read(provider).validationIssues, [InventoryValidationIssue.quantityNegative]);

    viewModel.setCountedQuantity('product-001', 3);
    expect(viewModel.beginReview(), InventoryActionResult.accepted);
    expect(container.read(provider).phase, InventoryPhase.reviewing);
  });

  test('submits the reviewed values and rejects a concurrent second submit', () async {
    final repository = FakeInventoryRepository(delay: Duration.zero);
    final gateway = _ControlledInventorySubmissionGateway();
    final container = _container(repository, gateway: gateway);
    addTearDown(container.dispose);
    final provider = inventoryViewModelProvider('flow-3');
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');
    viewModel.setCountedQuantity('product-001', 7);
    viewModel.setCountedQuantity('product-002', 4);
    expect(viewModel.beginReview(), InventoryActionResult.accepted);

    final firstSubmit = viewModel.submit();
    expect(container.read(provider).phase, InventoryPhase.submitting);
    expect(await viewModel.submit(), InventoryActionResult.submissionInProgress);
    expect(gateway.commands, hasLength(1));

    gateway.submitCompleter.complete(
      const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'submission-1')),
    );
    expect(await firstSubmit, InventoryActionResult.accepted);
    final state = container.read(provider);
    expect(state.phase, InventoryPhase.completed);
    expect(state.receipt?.submissionId, 'submission-1');
    expect(gateway.commands.single.idempotencyKey, 'operation-flow-3');
    expect(gateway.commands.single.request.operationId, 'operation-flow-3');
    expect(gateway.commands.single.request.shelfId, 'shelf-a-01');
    expect(gateway.commands.single.request.lines.map((line) => (line.productId, line.quantity)), [
      ('product-001', 7),
      ('product-002', 4),
    ]);
  });

  test('treats a durably queued submission as completed and exposes its operation id', () async {
    final gateway = _ControlledInventorySubmissionGateway();
    final container = _container(FakeInventoryRepository(delay: Duration.zero), gateway: gateway);
    addTearDown(container.dispose);
    final provider = inventoryViewModelProvider('flow-queued');
    final subscription = container.listen(provider, (_, _) {});
    addTearDown(subscription.close);
    final viewModel = container.read(provider.notifier);
    await viewModel.loadShelves();
    await viewModel.selectShelf('shelf-a-01');
    for (final line in container.read(provider).lines) {
      viewModel.setCountedQuantity(line.product.id, 1);
    }
    viewModel.beginReview();

    final submission = viewModel.submit();
    gateway.submitCompleter.complete(const InventorySubmissionQueued(operationId: 'operation-flow-queued'));

    expect(await submission, InventoryActionResult.accepted);
    expect(container.read(provider).phase, InventoryPhase.completed);
    expect(container.read(provider).queuedOperationId, 'operation-flow-queued');
    expect(container.read(provider).receipt, isNull);
  });
}

ProviderContainer _container(InventoryRepository repository, {InventorySubmissionGateway? gateway}) =>
    ProviderContainer(
      overrides: [
        inventoryRepositoryProvider.overrideWithValue(repository),
        inventoryOperationIdFactoryProvider.overrideWithValue((flowId) => 'operation-$flowId'),
        inventorySubmissionContextProvider.overrideWithValue(
          const InventorySubmissionContext(
            userId: 'user-1',
            workflowId: 'inventory',
            actionId: 'review-selected',
            configurationVersion: 'fixture-1',
            actionContractVersion: 'inventory-submission-v1',
            retryPolicyId: 'lock-retry',
          ),
        ),
        if (gateway != null) inventorySubmissionGatewayProvider.overrideWithValue(gateway),
      ],
    );

final class _ControlledInventorySubmissionGateway implements InventorySubmissionGateway {
  final submitCompleter = Completer<InventorySubmissionOutcome>();
  final commands = <InventorySubmissionCommand>[];

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand request) {
    commands.add(request);
    return submitCompleter.future;
  }
}
