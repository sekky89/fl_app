import 'package:fl_app/data/scan_sample/fixture_serial_reference_repository.dart';
import 'package:fl_app/app/logging/development_trace_logging.dart';
import 'package:fl_app/application/scan_sample/use_cases/load_serial_reference_snapshot_use_case.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/foundation.dart';

part 'serial_scan_sample_providers.g.dart';

@Riverpod(keepAlive: true)
SerialReferenceRepository serialReferenceRepository(Ref ref) {
  const repository = FixtureSerialReferenceRepository();
  if (!kDebugMode) return repository;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? repository : SerialReferenceRepositoryDevelopmentTraceProxy(repository, runtime);
}

@riverpod
LoadSerialReferenceSnapshotUseCase loadSerialReferenceSnapshotUseCase(Ref ref) {
  final useCase = LoadSerialReferenceSnapshotUseCase(ref.watch(serialReferenceRepositoryProvider));
  if (!kDebugMode) return useCase;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? useCase : LoadSerialReferenceSnapshotUseCaseDevelopmentTraceProxy(useCase, runtime);
}
