import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const knownSerial = SerialNumber('SERIAL-001');
  const unknownSerial = SerialNumber('SERIAL-999');
  const reference = SerialReference(serial: knownSerial, displayName: 'Fixture item');
  final capturedAt = DateTime.utc(2026, 1, 1);

  test('returns a stale match when stale repository data contains the serial', () {
    final snapshot = SerialReferenceSnapshot(
      references: const {knownSerial: reference},
      freshness: ReferenceSnapshotFreshness.stale,
      capturedAt: capturedAt,
      version: 'v1',
    );

    final outcome = ScannedSerialPolicy.evaluate(serial: knownSerial, snapshot: snapshot);

    expect(outcome, isA<SerialScanMatchedStaleData>());
    expect((outcome as SerialScanMatchedStaleData).reference, same(reference));
    expect(outcome.capturedAt, capturedAt);
  });

  test('requires refresh instead of rejecting against incomplete stale data', () {
    final snapshot = SerialReferenceSnapshot(
      references: const {knownSerial: reference},
      freshness: ReferenceSnapshotFreshness.stale,
      capturedAt: capturedAt,
      version: 'v1',
    );

    final outcome = ScannedSerialPolicy.evaluate(serial: unknownSerial, snapshot: snapshot);

    expect(outcome, isA<SerialScanRefreshRequired>());
    expect((outcome as SerialScanRefreshRequired).cachedAt, capturedAt);
  });

  test('accepts known and rejects unknown serials against fresh data', () {
    final snapshot = SerialReferenceSnapshot(
      references: const {knownSerial: reference},
      freshness: ReferenceSnapshotFreshness.fresh,
      capturedAt: capturedAt,
      version: 'v2',
    );

    expect(ScannedSerialPolicy.evaluate(serial: knownSerial, snapshot: snapshot), isA<SerialScanAccepted>());
    expect(ScannedSerialPolicy.evaluate(serial: unknownSerial, snapshot: snapshot), isA<SerialScanRejected>());
  });

  test('repository snapshot owns an immutable reference map', () {
    final source = <SerialNumber, SerialReference>{knownSerial: reference};
    final snapshot = SerialReferenceSnapshot(
      references: source,
      freshness: ReferenceSnapshotFreshness.fresh,
      capturedAt: capturedAt,
      version: 'v1',
    );

    source[unknownSerial] = const SerialReference(serial: unknownSerial, displayName: 'Other');

    expect(snapshot.references, {knownSerial: reference});
    expect(
      () => snapshot.references[unknownSerial] = const SerialReference(serial: unknownSerial, displayName: 'Other'),
      throwsUnsupportedError,
    );
  });
}
