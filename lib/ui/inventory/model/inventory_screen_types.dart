import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_screen_types.freezed.dart';

/// Screen-facing phases shared by any flow supplying inventory screens.
enum InventoryPhase {
  initial,
  loadingShelves,
  choosingShelf,
  loadingProducts,
  counting,
  reviewing,
  submitting,
  completed,
  loadFailure,
  submitFailure,
}

enum InventoryActionResult { accepted, duplicateScan, invalidState, unknownProduct, validationFailed }

enum InventoryQuantityErrorCode { required, invalidFormat, negative, serverRejected }

@freezed
abstract class InventoryQuantityFieldState with _$InventoryQuantityFieldState {
  const factory InventoryQuantityFieldState({
    required String productId,
    required String rawValue,
    required int? value,
    required InventoryQuantityErrorCode? errorCode,
    required bool isDirty,
  }) = _InventoryQuantityFieldState;
}
