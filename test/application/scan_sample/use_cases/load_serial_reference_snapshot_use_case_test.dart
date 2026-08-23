import 'package:fl_app/application/scan_sample/use_cases/load_serial_reference_snapshot_use_case.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads through a plain Dart repository dependency', () async {
    final snapshot = SerialReferenceSnapshot(
      references: const [],
      freshness: ReferenceSnapshotFreshness.stale,
      capturedAt: DateTime.utc(2026, 1, 1),
      version: 'test-v1',
    );
    final repository = _StubRepository(snapshot);
    final useCase = LoadSerialReferenceSnapshotUseCase(repository);

    expect(await useCase.execute(), same(snapshot));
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
