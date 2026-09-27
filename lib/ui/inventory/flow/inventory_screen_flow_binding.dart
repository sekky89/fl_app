import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_adapters.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_screen_flow_binding.g.dart';

/// Selects the screen-facing implementation for this flow instance.
@riverpod
InventoryShelfSelectionFlowPort inventoryShelfSelectionFlowPort(Ref ref, FlowInstanceId flowId) =>
    inventoryShelfSelectionStorePort(ref, flowId);

@riverpod
InventoryCountingFlowPort inventoryCountingFlowPort(Ref ref, FlowInstanceId flowId) =>
    inventoryCountingStorePort(ref, flowId);

@riverpod
InventoryReviewFlowPort inventoryReviewFlowPort(Ref ref, FlowInstanceId flowId) =>
    inventoryReviewStorePort(ref, flowId);
