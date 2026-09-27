import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_binding.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_shelf_selection_view_model.g.dart';

/// Screen-facing projection of the inventory flow shared with later screens.
@riverpod
final class InventoryShelfSelectionViewModel extends _$InventoryShelfSelectionViewModel {
  @override
  InventoryShelfSelectionState build(FlowInstanceId flowInstanceId) =>
      ref.watch(inventoryShelfSelectionFlowPortProvider(flowInstanceId)).state;

  Future<void> loadShelves() => ref.read(inventoryShelfSelectionFlowPortProvider(flowInstanceId)).loadShelves();

  Future<void> selectShelf(String shelfId) =>
      ref.read(inventoryShelfSelectionFlowPortProvider(flowInstanceId)).selectShelf(shelfId);
}
