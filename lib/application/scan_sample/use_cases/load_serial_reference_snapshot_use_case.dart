import 'package:fl_app/domain/scan_sample/serial_scan.dart';

/// Stateless application boundary for loading the snapshot owned by a ViewModel.
final class LoadSerialReferenceSnapshotUseCase {
  const LoadSerialReferenceSnapshotUseCase(this._repository);

  final SerialReferenceRepository _repository;

  Future<SerialReferenceSnapshot?> execute() => _repository.readSnapshot();
}
