import 'package:fl_app/domain/inventory/inventory_recognition_fixture_control.dart';
import 'package:image_recognition/image_recognition.dart';

/// Replays inventory recognition events into an active fixture camera run.
final class FixtureInventoryRecognitionControl implements InventoryRecognitionFixtureControl {
  /// Controls replay into the supplied fixture session.
  const FixtureInventoryRecognitionControl(this._session);

  final FixtureImageRecognitionSession _session;

  @override
  bool replayProduct({required String eventId, required String productCode, required DateTime capturedAt}) {
    final token = _session.activeRunToken;
    if (token == null) return false;
    return _session.emitResult(
      RecognitionResult(
        id: eventId,
        capturedAt: capturedAt,
        values: [RecognitionValue(kind: RecognitionValueKind.machineReadableCode, text: productCode)],
      ),
      runToken: token,
    );
  }

  @override
  bool replayInterruption() {
    final token = _session.activeRunToken;
    if (token == null) return false;
    return _session.emitFailure(
      const RecognitionFailure(
        kind: RecognitionFailureKind.interrupted,
        message: 'fixture camera interrupted',
        isRetryable: true,
      ),
      runToken: token,
    );
  }
}
