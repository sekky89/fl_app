import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_recognition/image_recognition.dart';

part 'inventory_recognition.freezed.dart';

enum InventoryRecognitionRejection {
  emptyEventId,
  invalidEventId,
  duplicateEventId,
  missingProductCode,
  ambiguousProductCode,
}

sealed class InventoryRecognitionAdapterResult {
  const InventoryRecognitionAdapterResult();
}

@freezed
abstract class InventoryRecognitionAccepted extends InventoryRecognitionAdapterResult
    with _$InventoryRecognitionAccepted {
  const InventoryRecognitionAccepted._() : super();

  const factory InventoryRecognitionAccepted(InventoryScanResult scanResult) = _InventoryRecognitionAccepted;
}

@freezed
abstract class InventoryRecognitionRejected extends InventoryRecognitionAdapterResult
    with _$InventoryRecognitionRejected {
  const InventoryRecognitionRejected._() : super();

  const factory InventoryRecognitionRejected(InventoryRecognitionRejection reason) = _InventoryRecognitionRejected;
}

abstract interface class InventoryRecognitionAdapter {
  InventoryRecognitionAdapterResult adapt(RecognitionResult result);
}
