import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_recognition.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepted recognition results compare by scan value', () {
    expect(
      const InventoryRecognitionAccepted(InventoryScanResult(eventId: 'event-1', productCode: 'product-1')),
      const InventoryRecognitionAccepted(InventoryScanResult(eventId: 'event-1', productCode: 'product-1')),
    );
  });

  test('rejected recognition results compare by reason', () {
    expect(
      const InventoryRecognitionRejected(InventoryRecognitionRejection.duplicateEventId),
      const InventoryRecognitionRejected(InventoryRecognitionRejection.duplicateEventId),
    );
  });
}
