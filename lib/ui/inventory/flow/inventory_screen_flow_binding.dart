import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_adapters.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_screen_flow_binding.g.dart';

/// Selects the screen-facing implementation for this flow instance.
@riverpod
InventoryShelfSelectionFlowPort inventoryShelfSelectionFlowPort(Ref ref) => inventoryShelfSelectionStorePort(ref);

/// Binds the counting ViewModel to the active flow implementation.
@riverpod
InventoryCountingFlowPort inventoryCountingFlowPort(Ref ref) => inventoryCountingStorePort(ref);

/// Binds the review ViewModel to the active flow implementation.
@riverpod
InventoryReviewFlowPort inventoryReviewFlowPort(Ref ref) => inventoryReviewStorePort(ref);
