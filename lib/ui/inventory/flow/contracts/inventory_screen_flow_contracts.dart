import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

export 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';

part 'inventory_screen_flow_contracts.freezed.dart';

@freezed
abstract class InventoryShelfSelectionState with _$InventoryShelfSelectionState {
  const factory InventoryShelfSelectionState({required InventoryPhase phase, required List<InventoryShelf> shelves}) =
      _InventoryShelfSelectionState;
}

abstract interface class InventoryShelfSelectionFlowPort {
  InventoryShelfSelectionState get state;
  Future<void> loadShelves();
  Future<void> selectShelf(String shelfId);
}

@freezed
abstract class InventoryCountingState with _$InventoryCountingState {
  const InventoryCountingState._();
  const factory InventoryCountingState({
    required InventoryPhase phase,
    required List<InventoryCountLine> lines,
    required List<InventoryQuantityFieldState> quantityFields,
    required List<InventoryValidationIssue> validationIssues,
    required List<InventorySubmissionFieldError> submissionFieldErrors,
    required bool isDirty,
  }) = _InventoryCountingState;

  Map<String, InventoryCountLine> get linesByProductId => {for (final line in lines) line.product.id: line};
  InventoryQuantityFieldState? quantityFieldFor(String productId) {
    for (final field in quantityFields) {
      if (field.productId == productId) return field;
    }
    return null;
  }
}

abstract interface class InventoryCountingFlowPort {
  InventoryCountingState get state;
  Future<void> retryProducts();
  InventoryActionResult setQuantityInput(String productId, String value);
  InventoryActionResult beginReview();
  void discardPendingChanges();
}

@freezed
abstract class InventoryReviewState with _$InventoryReviewState {
  const factory InventoryReviewState({
    required InventoryPhase phase,
    required List<InventoryCountLine> lines,
    NavigationIntent? submissionNavigationIntent,
  }) = _InventoryReviewState;
}

abstract interface class InventoryReviewFlowPort {
  InventoryReviewState get state;
  void returnToCounting();
  Future<void> submit();
  void consumeSubmissionNavigation(UiEffectId id);
}
