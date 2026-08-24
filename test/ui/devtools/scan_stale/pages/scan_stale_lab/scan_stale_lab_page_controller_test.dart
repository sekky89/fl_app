import 'package:fl_app/app/composition/devtools/serial_scan_sample_providers.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:fl_app/ui/devtools/scan_stale/pages/scan_stale_lab/scan_stale_lab_page_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads stale data once into the ViewModel and reuses it for scan actions', () async {
    final capturedAt = DateTime.utc(2026, 1, 1);
    final repository = _StubRepository(
      SerialReferenceSnapshot(
        references: const {
          SerialNumber('SERIAL-001'): SerialReference(serial: SerialNumber('SERIAL-001'), displayName: 'Fixture item'),
        },
        freshness: ReferenceSnapshotFreshness.stale,
        capturedAt: capturedAt,
        version: 'v1',
      ),
    );
    final container = ProviderContainer(overrides: [serialReferenceRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
    final subscription = container.listen(scanStaleLabPageControllerProvider, (_, _) {});
    addTearDown(subscription.close);

    await container.read(scanStaleLabPageControllerProvider.notifier).onSerialScanned(const SerialNumber('SERIAL-001'));

    final state = container.read(scanStaleLabPageControllerProvider);
    expect(state, isA<ScanStaleLabStaleMatch>());
    expect((state as ScanStaleLabStaleMatch).cachedAt, capturedAt);
    expect(repository.readCount, 1);

    container.read(scanStaleLabPageControllerProvider.notifier).reset();
    await container.read(scanStaleLabPageControllerProvider.notifier).onSerialScanned(const SerialNumber('SERIAL-999'));

    expect(container.read(scanStaleLabPageControllerProvider), isA<ScanStaleLabRefreshRequired>());
    expect(repository.readCount, 1);
  });
}

final class _StubRepository implements SerialReferenceRepository {
  _StubRepository(this.snapshot);

  final SerialReferenceSnapshot snapshot;
  int readCount = 0;

  @override
  Future<SerialReferenceSnapshot> readSnapshot() async {
    readCount++;
    return snapshot;
  }
}
