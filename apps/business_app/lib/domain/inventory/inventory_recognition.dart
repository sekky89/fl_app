import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:image_recognition/image_recognition.dart';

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

final class InventoryRecognitionAccepted extends InventoryRecognitionAdapterResult {
  const InventoryRecognitionAccepted(this.scanResult);

  final InventoryScanResult scanResult;
}

final class InventoryRecognitionRejected extends InventoryRecognitionAdapterResult {
  const InventoryRecognitionRejected(this.reason);

  final InventoryRecognitionRejection reason;
}

abstract interface class InventoryRecognitionAdapter {
  InventoryRecognitionAdapterResult adapt(RecognitionResult result);
}
