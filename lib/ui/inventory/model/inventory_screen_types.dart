import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_screen_types.freezed.dart';

/// Screen-facing phases shared by any flow supplying inventory screens.
enum InventoryPhase {
  /// No shelf request has started.
  initial,

  /// A shelf request is in flight.
  loadingShelves,

  /// Shelves are available for selection.
  choosingShelf,

  /// Products for the chosen shelf are loading.
  loadingProducts,

  /// Count inputs and recognition results may be applied.
  counting,

  /// Validated counts await submission confirmation.
  reviewing,

  /// A submission request is in flight.
  submitting,

  /// The server confirmed submission.
  completed,

  /// A shelf or product read failed.
  loadFailure,

  /// Submission failed and an explicit retry may be available.
  submitFailure,
}

/// Outcome of an attempted mutation of the current inventory flow.
enum InventoryActionResult {
  /// The action changed the current flow successfully.
  accepted,

  /// The scan event was already applied.
  duplicateScan,

  /// The current flow phase does not permit the action.
  invalidState,

  /// The product is absent from the current shelf.
  unknownProduct,

  /// The current counts do not satisfy review requirements.
  validationFailed,
}

/// Screen-facing validation reason for a quantity input.
enum InventoryQuantityErrorCode {
  /// No quantity was entered.
  required,

  /// The input cannot be parsed as an integer.
  invalidFormat,

  /// The quantity is below zero.
  negative,

  /// The submission response rejected this quantity.
  serverRejected,
}

/// Raw input, parsed quantity, and validation state for one product row.
@freezed
abstract class InventoryQuantityFieldState with _$InventoryQuantityFieldState {
  /// Describes raw input, parsed quantity, dirty status, and its validation error.
  const factory InventoryQuantityFieldState({
    required String productId,
    required String rawValue,
    required int? value,
    required InventoryQuantityErrorCode? errorCode,
    required bool isDirty,
  }) = _InventoryQuantityFieldState;
}
