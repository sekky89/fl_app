import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_binding.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_shelf_selection_view_model.g.dart';

/// Screen-facing projection of the inventory flow shared with later screens.
@riverpod
final class InventoryShelfSelectionViewModel extends _$InventoryShelfSelectionViewModel {
  @override
  InventoryShelfSelectionState build() => ref.watch(inventoryShelfSelectionFlowPortProvider).state;

  /// Loads available shelves and replaces the current unsaved selection.
  Future<void> loadShelves() => ref.read(inventoryShelfSelectionFlowPortProvider).loadShelves();

  /// Selects a known shelf and loads its products for counting.
  Future<void> selectShelf(String shelfId) => ref.read(inventoryShelfSelectionFlowPortProvider).selectShelf(shelfId);
}
