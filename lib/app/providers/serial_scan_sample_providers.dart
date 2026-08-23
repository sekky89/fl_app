import 'package:fl_app/data/scan_sample/fixture_serial_reference_repository.dart';
import 'package:fl_app/application/scan_sample/use_cases/load_serial_reference_snapshot_use_case.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'serial_scan_sample_providers.g.dart';

@Riverpod(keepAlive: true)
SerialReferenceRepository serialReferenceRepository(Ref ref) {
  return const FixtureSerialReferenceRepository();
}

@riverpod
LoadSerialReferenceSnapshotUseCase loadSerialReferenceSnapshotUseCase(Ref ref) {
  return LoadSerialReferenceSnapshotUseCase(ref.watch(serialReferenceRepositoryProvider));
}
