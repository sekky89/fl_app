// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_repository.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class SessionRepositoryDevelopmentTraceProxy implements SessionRepository {
  const SessionRepositoryDevelopmentTraceProxy(this._target, this._runtime);

  final SessionRepository _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Future<SessionConfiguration> loadConfiguration() => _runtime.future(
    layer: 'repository',
    target: 'SessionRepository',
    method: 'loadConfiguration',
    positionalArguments: [],
    namedArguments: {},
    invoke: () => _target.loadConfiguration(),
  );

  @override
  Future<List<Step1Item>> loadStep1Items(String workflowId) => _runtime.future(
    layer: 'repository',
    target: 'SessionRepository',
    method: 'loadStep1Items',
    positionalArguments: [workflowId],
    namedArguments: {},
    invoke: () => _target.loadStep1Items(workflowId),
  );

  @override
  Future<List<Step2Item>> loadStep2Items(String workflowId, String step1ItemId) => _runtime.future(
    layer: 'repository',
    target: 'SessionRepository',
    method: 'loadStep2Items',
    positionalArguments: [workflowId, step1ItemId],
    namedArguments: {},
    invoke: () => _target.loadStep2Items(workflowId, step1ItemId),
  );
}
