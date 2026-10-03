import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_recognition/image_recognition.dart';

part 'inventory_recognition.freezed.dart';

/// Reasons recognition cannot produce an unambiguous inventory scan.
enum InventoryRecognitionRejection {
  /// The recognition event has no usable identifier.
  emptyEventId,

  /// The event identifier contains control characters.
  invalidEventId,

  /// The same recognition event was already accepted.
  duplicateEventId,

  /// No usable machine-readable product code was found.
  missingProductCode,

  /// The event contains multiple distinct product codes.
  ambiguousProductCode,
}

/// Typed acceptance or rejection of a recognition event.
sealed class InventoryRecognitionAdapterResult {
  const InventoryRecognitionAdapterResult();
}

/// Recognition accepted as one inventory scan event.
@freezed
abstract class InventoryRecognitionAccepted extends InventoryRecognitionAdapterResult
    with _$InventoryRecognitionAccepted {
  /// Wraps the scan accepted by the recognition adapter.
  const factory InventoryRecognitionAccepted(InventoryScanResult scanResult) = _InventoryRecognitionAccepted;
  const InventoryRecognitionAccepted._() : super();
}

/// Recognition rejected before it changes inventory flow state.
@freezed
abstract class InventoryRecognitionRejected extends InventoryRecognitionAdapterResult
    with _$InventoryRecognitionRejected {
  /// Identifies why recognition was rejected.
  const factory InventoryRecognitionRejected(InventoryRecognitionRejection reason) = _InventoryRecognitionRejected;
  const InventoryRecognitionRejected._() : super();
}

/// Converts recognition output to validated inventory scan events.
abstract interface class InventoryRecognitionAdapter {
  /// Accepts one usable product code or returns a typed recognition rejection.
  InventoryRecognitionAdapterResult adapt(RecognitionResult result);
}
