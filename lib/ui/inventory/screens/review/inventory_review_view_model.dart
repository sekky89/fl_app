import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/flow/inventory_screen_flow_binding.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_review_view_model.g.dart';

/// Owns review-screen commands while sharing the inventory flow's source of truth.
@riverpod
final class InventoryReviewViewModel extends _$InventoryReviewViewModel {
  @override
  InventoryReviewState build() => ref.watch(inventoryReviewFlowPortProvider).state;

  /// Returns from review or submission failure while retaining entered counts.
  void returnToCounting() => ref.read(inventoryReviewFlowPortProvider).returnToCounting();

  /// Submits reviewed counts; uncertain retries reuse the pending operation identity.
  Future<void> submit() => ref.read(inventoryReviewFlowPortProvider).submit();

  /// Clears pending submission navigation only when its effect identity matches.
  void consumeSubmissionNavigation(UiEffectId id) =>
      ref.read(inventoryReviewFlowPortProvider).consumeSubmissionNavigation(id);
}
