import 'package:fl_app/domain/scan_sample/serial_scan.dart';

/// Stateless fixture boundary. Runtime stale state is owned by the ViewModel.
final class FixtureSerialReferenceRepository implements SerialReferenceRepository {
  const FixtureSerialReferenceRepository();

  @override
  Future<SerialReferenceSnapshot> readSnapshot() async =>
      fixtureSerialReferenceSnapshot(capturedAt: DateTime.utc(2026, 1, 1));
}

SerialReferenceSnapshot fixtureSerialReferenceSnapshot({
  required DateTime capturedAt,
  ReferenceSnapshotFreshness freshness = ReferenceSnapshotFreshness.stale,
}) => SerialReferenceSnapshot(
  references: const {
    SerialNumber('SERIAL-001'): SerialReference(serial: SerialNumber('SERIAL-001'), displayName: 'Fixture item 001'),
    SerialNumber('SERIAL-002'): SerialReference(serial: SerialNumber('SERIAL-002'), displayName: 'Fixture item 002'),
  },
  freshness: freshness,
  capturedAt: capturedAt,
  version: 'fixture-v1',
);
