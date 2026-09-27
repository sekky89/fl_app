import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_binding.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_counting_view_model.g.dart';

/// Owns counting-screen commands while the flow store owns count data.
@riverpod
final class InventoryCountingViewModel extends _$InventoryCountingViewModel {
  @override
  InventoryCountingState build(FlowInstanceId flowInstanceId) =>
      ref.watch(inventoryCountingFlowPortProvider(flowInstanceId)).state;

  InventoryActionResult setQuantityInput(String productId, String value) =>
      ref.read(inventoryCountingFlowPortProvider(flowInstanceId)).setQuantityInput(productId, value);

  InventoryActionResult beginReview() => ref.read(inventoryCountingFlowPortProvider(flowInstanceId)).beginReview();

  void discardPendingChanges() => ref.read(inventoryCountingFlowPortProvider(flowInstanceId)).discardPendingChanges();
}
