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

/// Converts SDK-neutral recognition events into the inventory domain boundary.
///
/// Keep one adapter per inventory flow so duplicate recognition callbacks are
/// rejected before they reach [InventoryScanResult] consumers.
final class ImageRecognitionInventoryAdapter {
  final Set<String> _acceptedEventIds = {};

  InventoryRecognitionAdapterResult adapt(RecognitionResult result) {
    final eventId = result.id.trim();
    if (eventId.isEmpty) {
      return const InventoryRecognitionRejected(InventoryRecognitionRejection.emptyEventId);
    }
    if (_containsControlCharacter(eventId)) {
      return const InventoryRecognitionRejected(InventoryRecognitionRejection.invalidEventId);
    }
    if (_acceptedEventIds.contains(eventId)) {
      return const InventoryRecognitionRejected(InventoryRecognitionRejection.duplicateEventId);
    }

    final productCodes = result.values
        .where((value) => value.kind == RecognitionValueKind.machineReadableCode)
        .map((value) => value.text.trim())
        .where((value) => value.isNotEmpty)
        .toSet();
    if (productCodes.isEmpty) {
      return const InventoryRecognitionRejected(InventoryRecognitionRejection.missingProductCode);
    }
    if (productCodes.length > 1) {
      return const InventoryRecognitionRejected(InventoryRecognitionRejection.ambiguousProductCode);
    }

    _acceptedEventIds.add(eventId);
    return InventoryRecognitionAccepted(InventoryScanResult(eventId: eventId, productCode: productCodes.single));
  }

  bool _containsControlCharacter(String value) => value.runes.any((rune) => rune < 0x20 || rune == 0x7f);
}
