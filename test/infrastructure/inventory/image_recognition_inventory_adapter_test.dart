import 'package:fl_app/domain/inventory/inventory_recognition.dart';
import 'package:fl_app/infrastructure/inventory/image_recognition_inventory_adapter.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_recognition/image_recognition.dart';

void main() {
  late ImageRecognitionInventoryAdapter adapter;

  setUp(() => adapter = ImageRecognitionInventoryAdapter());

  test('normalizes a machine-readable value into an inventory scan', () {
    final result = adapter.adapt(
      _recognition(
        id: '  event-1  ',
        values: const [
          RecognitionValue(kind: RecognitionValueKind.text, text: 'label'),
          RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: '  A-001  '),
        ],
      ),
    );

    expect(result, isA<InventoryRecognitionAccepted>());
    final accepted = result as InventoryRecognitionAccepted;
    expect(accepted.scanResult.eventId, 'event-1');
    expect(accepted.scanResult.productCode, 'A-001');
  });

  test('rejects an empty event ID', () {
    expect(
      adapter.adapt(_recognition(id: ' \n ')),
      isA<InventoryRecognitionRejected>().having(
        (result) => result.reason,
        'reason',
        InventoryRecognitionRejection.emptyEventId,
      ),
    );
  });

  test('rejects an event ID containing a control character', () {
    expect(
      adapter.adapt(_recognition(id: 'event\u0000-1')),
      isA<InventoryRecognitionRejected>().having(
        (result) => result.reason,
        'reason',
        InventoryRecognitionRejection.invalidEventId,
      ),
    );
  });

  test('rejects a duplicate normalized event ID', () {
    expect(adapter.adapt(_recognition(id: 'event-1')), isA<InventoryRecognitionAccepted>());

    expect(
      adapter.adapt(_recognition(id: ' event-1 ')),
      isA<InventoryRecognitionRejected>().having(
        (result) => result.reason,
        'reason',
        InventoryRecognitionRejection.duplicateEventId,
      ),
    );
  });

  test('does not treat an event rejected for missing product code as consumed', () {
    expect(
      adapter.adapt(
        _recognition(
          id: 'event-1',
          values: const [RecognitionValue(kind: RecognitionValueKind.text, text: 'A-001')],
        ),
      ),
      isA<InventoryRecognitionRejected>().having(
        (result) => result.reason,
        'reason',
        InventoryRecognitionRejection.missingProductCode,
      ),
    );

    expect(adapter.adapt(_recognition(id: 'event-1')), isA<InventoryRecognitionAccepted>());
  });

  test('accepts repeated identical codes but rejects ambiguous codes', () {
    expect(
      adapter.adapt(
        _recognition(
          id: 'same-code',
          values: const [
            RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'A-001'),
            RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: ' A-001 '),
          ],
        ),
      ),
      isA<InventoryRecognitionAccepted>(),
    );
    expect(
      adapter.adapt(
        _recognition(
          id: 'different-codes',
          values: const [
            RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'A-001'),
            RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'B-002'),
          ],
        ),
      ),
      isA<InventoryRecognitionRejected>().having(
        (result) => result.reason,
        'reason',
        InventoryRecognitionRejection.ambiguousProductCode,
      ),
    );
  });
}

RecognitionResult _recognition({
  required String id,
  List<RecognitionValue> values = const [
    RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: 'A-001'),
  ],
}) => RecognitionResult(id: id, capturedAt: DateTime.utc(2026, 7, 20), values: values);
