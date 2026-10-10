import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_flow_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_screen_flow_adapters.g.dart';

/// Adapts the active flow to the shelf-selection screen contract.
@riverpod
InventoryShelfSelectionFlowPort inventoryShelfSelectionFlowPort(Ref ref) {
  final flow = ref.watch(inventoryFlowStoreProvider);
  return _ShelfPort(
    InventoryShelfSelectionState(phase: flow.phase, shelves: flow.shelves),
    ref.read(inventoryFlowStoreProvider.notifier),
  );
}

final class _ShelfPort implements InventoryShelfSelectionFlowPort {
  const _ShelfPort(this.state, this._store);
  @override
  final InventoryShelfSelectionState state;
  final InventoryFlowStore _store;
  @override
  Future<void> loadShelves() => _store.loadShelves();
  @override
  Future<void> selectShelf(String shelfId) => _store.selectShelf(shelfId);
}

/// Projects current count state and commands through the screen-facing contract.
@riverpod
InventoryCountingFlowPort inventoryCountingFlowPort(Ref ref) {
  final flow = ref.watch(inventoryFlowStoreProvider);
  return _CountingPort(
    InventoryCountingState(
      phase: flow.phase,
      lines: flow.lines,
      quantityFields: flow.quantityFields,
      validationIssues: flow.validationIssues,
      submissionFieldErrors: flow.submissionFieldErrors,
      isDirty: flow.isDirty,
    ),
    ref.read(inventoryFlowStoreProvider.notifier),
  );
}

final class _CountingPort implements InventoryCountingFlowPort {
  const _CountingPort(this.state, this._store);
  @override
  final InventoryCountingState state;
  final InventoryFlowStore _store;
  @override
  Future<void> retryProducts() => _store.retryProducts();
  @override
  InventoryActionResult setQuantityInput(String productId, String value) => _store.setQuantityInput(productId, value);
  @override
  InventoryActionResult beginReview() => _store.beginReview();
  @override
  void discardPendingChanges() => _store.discardPendingChanges();
}

/// Projects current review state and commands through the screen-facing contract.
@riverpod
InventoryReviewFlowPort inventoryReviewFlowPort(Ref ref) {
  final flow = ref.watch(inventoryFlowStoreProvider);
  return _ReviewPort(
    InventoryReviewState(
      phase: flow.phase,
      lines: flow.lines,
      submissionFailureKind: flow.submissionFailureKind,
      submissionNavigationIntent: flow.submissionNavigationIntent,
    ),
    ref.read(inventoryFlowStoreProvider.notifier),
  );
}

final class _ReviewPort implements InventoryReviewFlowPort {
  const _ReviewPort(this.state, this._store);
  @override
  final InventoryReviewState state;
  final InventoryFlowStore _store;
  @override
  void returnToCounting() => _store.returnToCounting();
  @override
  Future<void> submit() => _store.submit();
  @override
  void consumeSubmissionNavigation(UiEffectId id) => _store.consumeSubmissionNavigation(id);
}
