import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_binding.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_review_view_model.g.dart';

/// Owns review-screen commands while sharing the inventory flow's source of truth.
@riverpod
final class InventoryReviewViewModel extends _$InventoryReviewViewModel {
  @override
  InventoryReviewState build(FlowInstanceId flowInstanceId) =>
      ref.watch(inventoryReviewFlowPortProvider(flowInstanceId)).state;

  void returnToCounting() => ref.read(inventoryReviewFlowPortProvider(flowInstanceId)).returnToCounting();

  Future<void> submit() => ref.read(inventoryReviewFlowPortProvider(flowInstanceId)).submit();

  void consumeSubmissionNavigation(UiEffectId id) =>
      ref.read(inventoryReviewFlowPortProvider(flowInstanceId)).consumeSubmissionNavigation(id);
}
