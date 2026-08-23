import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/domain/scan_sample/serial_scan.dart';

part 'load_serial_reference_snapshot_use_case.g.dart';

/// Stateless application boundary for loading the snapshot owned by a ViewModel.
@DevelopmentTrace()
abstract interface class LoadSerialReferenceSnapshotUseCase {
  const factory LoadSerialReferenceSnapshotUseCase(SerialReferenceRepository repository) =
      _LoadSerialReferenceSnapshotUseCase;

  Future<SerialReferenceSnapshot?> execute();
}

final class _LoadSerialReferenceSnapshotUseCase implements LoadSerialReferenceSnapshotUseCase {
  const _LoadSerialReferenceSnapshotUseCase(this._repository);

  final SerialReferenceRepository _repository;

  @override
  Future<SerialReferenceSnapshot?> execute() => _repository.readSnapshot();
}
