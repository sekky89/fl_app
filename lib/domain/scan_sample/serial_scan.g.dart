// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serial_scan.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class SerialReferenceRepositoryDevelopmentTraceProxy implements SerialReferenceRepository {
  const SerialReferenceRepositoryDevelopmentTraceProxy(this._target, this._runtime);

  final SerialReferenceRepository _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<SerialReferenceSnapshot?> readSnapshot() => _runtime.future(
    layer: 'repository',
    target: 'SerialReferenceRepository',
    method: 'readSnapshot',
    positionalArguments: [],
    namedArguments: {},
    invoke: () => _target.readSnapshot(),
  );
}
