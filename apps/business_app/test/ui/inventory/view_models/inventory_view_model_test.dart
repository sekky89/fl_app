import 'dart:async';

import 'package:fl_app/data/inventory/fake_inventory_repository.dart';
import 'package:fl_app/data/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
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
    final repository = _ControlledInventoryRepository();
    final container = _container(repository);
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
    expect(repository.requests, hasLength(1));

    repository.submitCompleter.complete(const InventorySubmissionReceipt(submissionId: 'submission-1'));
    expect(await firstSubmit, InventoryActionResult.accepted);
    final state = container.read(provider);
    expect(state.phase, InventoryPhase.completed);
    expect(state.receipt?.submissionId, 'submission-1');
    expect(repository.requests.single.operationId, 'operation-flow-3');
    expect(repository.requests.single.shelfId, 'shelf-a-01');
    expect(repository.requests.single.lines.map((line) => (line.productId, line.quantity)), [
      ('product-001', 7),
      ('product-002', 4),
    ]);
  });
}

ProviderContainer _container(InventoryRepository repository) => ProviderContainer(
  overrides: [
    inventoryRepositoryProvider.overrideWithValue(repository),
    inventoryOperationIdFactoryProvider.overrideWithValue((flowId) => 'operation-$flowId'),
  ],
);

final class _ControlledInventoryRepository implements InventoryRepository {
  final submitCompleter = Completer<InventorySubmissionReceipt>();
  final requests = <InventorySubmissionRequest>[];

  @override
  Future<List<InventoryShelf>> loadShelves() async => fixtureInventoryShelves;

  @override
  Future<List<InventoryProduct>> loadProducts(String shelfId) async => fixtureInventoryProductsByShelf[shelfId]!;

  @override
  Future<InventorySubmissionReceipt> submit(InventorySubmissionRequest request) {
    requests.add(request);
    return submitCompleter.future;
  }
}
