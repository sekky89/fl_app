// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'load_serial_reference_snapshot_use_case.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class LoadSerialReferenceSnapshotUseCaseDevelopmentTraceProxy implements LoadSerialReferenceSnapshotUseCase {
  const LoadSerialReferenceSnapshotUseCaseDevelopmentTraceProxy(this._target, this._runtime);

  final LoadSerialReferenceSnapshotUseCase _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<SerialReferenceSnapshot?> execute() => _runtime.future(
    layer: 'useCase',
    target: 'LoadSerialReferenceSnapshotUseCase',
    method: 'execute',
    positionalArguments: [],
    namedArguments: {},
    invoke: () => _target.execute(),
  );
}
