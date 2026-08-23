import 'package:fl_app/domain/scan_sample/serial_scan.dart';

/// Data-source boundary that owns cached state independently of a Repository.
abstract interface class SerialReferenceCache {
  Future<SerialReferenceSnapshot?> read();

  Future<void> write(SerialReferenceSnapshot snapshot);
}

/// Login-session or app-scoped memory cache for the license-free sample.
/// A stale-heavy production app can replace this with a Drift-backed store.
final class InMemorySerialReferenceCache implements SerialReferenceCache {
  InMemorySerialReferenceCache([SerialReferenceSnapshot? initialSnapshot]) : _snapshot = initialSnapshot;

  SerialReferenceSnapshot? _snapshot;

  @override
  Future<SerialReferenceSnapshot?> read() async => _snapshot;

  @override
  Future<void> write(SerialReferenceSnapshot snapshot) async {
    _snapshot = snapshot;
  }
}

/// Stateless façade: cache ownership and mutation remain in the data source.
final class CachedSerialReferenceRepository implements SerialReferenceRepository {
  const CachedSerialReferenceRepository(this._cache);

  final SerialReferenceCache _cache;

  @override
  Future<SerialReferenceSnapshot?> readSnapshot() => _cache.read();
}

SerialReferenceSnapshot fixtureSerialReferenceSnapshot({
  required DateTime capturedAt,
  ReferenceSnapshotFreshness freshness = ReferenceSnapshotFreshness.stale,
}) => SerialReferenceSnapshot(
  references: const [
    SerialReference(serial: SerialNumber('SERIAL-001'), displayName: 'Fixture item 001'),
    SerialReference(serial: SerialNumber('SERIAL-002'), displayName: 'Fixture item 002'),
  ],
  freshness: freshness,
  capturedAt: capturedAt,
  version: 'fixture-v1',
);
