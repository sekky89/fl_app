import 'package:fl_app/data/scan_sample/fixture_serial_reference_repository.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('stateless repository reads the latest snapshot owned by its cache', () async {
    final cache = InMemorySerialReferenceCache();
    final repository = CachedSerialReferenceRepository(cache);
    final staleSnapshot = fixtureSerialReferenceSnapshot(
      capturedAt: DateTime.utc(2026, 1, 1),
    );
    final freshSnapshot = fixtureSerialReferenceSnapshot(
      capturedAt: DateTime.utc(2026, 1, 2),
      freshness: ReferenceSnapshotFreshness.fresh,
    );

    await cache.write(staleSnapshot);
    expect(await repository.readSnapshot(), same(staleSnapshot));

    await cache.write(freshSnapshot);
    expect(await repository.readSnapshot(), same(freshSnapshot));
  });
}
