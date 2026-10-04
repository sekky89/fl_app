import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

export 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';

part 'inventory_screen_flow_contracts.freezed.dart';

/// Shelf-selection projection of the current business flow.
@freezed
abstract class InventoryShelfSelectionState with _$InventoryShelfSelectionState {
  /// Projects flow phase and available shelves for shelf selection.
  const factory InventoryShelfSelectionState({required InventoryPhase phase, required List<InventoryShelf> shelves}) =
      _InventoryShelfSelectionState;
}

/// Minimal flow contract consumed by the shelf-selection ViewModel.
abstract interface class InventoryShelfSelectionFlowPort {
  /// Current immutable screen-facing projection of the owning flow.
  InventoryShelfSelectionState get state;

  /// Loads available shelves and replaces the current unsaved selection.
  Future<void> loadShelves();

  /// Selects a known shelf and loads its products for counting.
  Future<void> selectShelf(String shelfId);
}

/// Counting projection shared with a screen without exposing repository access.
@freezed
abstract class InventoryCountingState with _$InventoryCountingState {
  /// Projects rows, editable inputs, validation, and dirty status for counting.
  const factory InventoryCountingState({
    required InventoryPhase phase,
    required List<InventoryCountLine> lines,
    required List<InventoryQuantityFieldState> quantityFields,
    required List<InventoryValidationIssue> validationIssues,
    required List<InventorySubmissionFieldError> submissionFieldErrors,
    required bool isDirty,
  }) = _InventoryCountingState;
  const InventoryCountingState._();

  /// Current count rows indexed by stable product identity.
  Map<String, InventoryCountLine> get linesByProductId => {for (final line in lines) line.product.id: line};

  /// Returns the product input projection, or null when the product is absent.
  InventoryQuantityFieldState? quantityFieldFor(String productId) {
    for (final field in quantityFields) {
      if (field.productId == productId) return field;
    }
    return null;
  }
}

/// Minimal flow contract consumed by the counting ViewModel.
abstract interface class InventoryCountingFlowPort {
  /// Current immutable screen-facing projection of the owning flow.
  InventoryCountingState get state;

  /// Retries product loading for the selected shelf after a read failure.
  Future<void> retryProducts();

  /// Stores raw input and refreshes quantity validation for the product.
  InventoryActionResult setQuantityInput(String productId, String value);

  /// Enters review only when the current counts pass validation.
  InventoryActionResult beginReview();

  /// Clears unsaved count rows before leaving the counting step.
  void discardPendingChanges();
}

/// Review projection with any pending submission navigation.
@freezed
abstract class InventoryReviewState with _$InventoryReviewState {
  /// Projects reviewed rows and any pending submission navigation.
  const factory InventoryReviewState({
    required InventoryPhase phase,
    required List<InventoryCountLine> lines,
    InventorySubmissionFailureKind? submissionFailureKind,
    NavigationIntent? submissionNavigationIntent,
  }) = _InventoryReviewState;
}

/// Minimal flow contract consumed by the review ViewModel.
abstract interface class InventoryReviewFlowPort {
  /// Current immutable screen-facing projection of the owning flow.
  InventoryReviewState get state;

  /// Returns from review or submission failure while retaining entered counts.
  void returnToCounting();

  /// Submits reviewed counts; uncertain retries reuse the pending operation identity.
  Future<void> submit();

  /// Clears pending submission navigation only when its effect identity matches.
  void consumeSubmissionNavigation(UiEffectId id);
}
