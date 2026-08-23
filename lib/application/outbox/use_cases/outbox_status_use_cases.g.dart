// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_status_use_cases.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class OutboxStatusUseCasesDevelopmentTraceProxy implements OutboxStatusUseCases {
  const OutboxStatusUseCasesDevelopmentTraceProxy(this._target, this._runtime);

  final OutboxStatusUseCases _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Stream<OutboxQueueStatus> observe(String userId) => _runtime.sync(
    layer: 'useCase',
    target: 'OutboxStatusUseCases',
    method: 'observe',
    positionalArguments: [userId],
    namedArguments: {},
    invoke: () => _target.observe(userId),
  );

  @override
  Future<List<FailedOutboxOperation>> loadFailed(String userId) => _runtime.future(
    layer: 'useCase',
    target: 'OutboxStatusUseCases',
    method: 'loadFailed',
    positionalArguments: [userId],
    namedArguments: {},
    invoke: () => _target.loadFailed(userId),
  );

  @override
  Future<void> retry({required String userId, required String operationId}) => _runtime.future(
    layer: 'useCase',
    target: 'OutboxStatusUseCases',
    method: 'retry',
    positionalArguments: [],
    namedArguments: {'userId': userId, 'operationId': operationId},
    invoke: () => _target.retry(userId: userId, operationId: operationId),
  );

  @override
  Future<void> discard({required String userId, required String operationId}) => _runtime.future(
    layer: 'useCase',
    target: 'OutboxStatusUseCases',
    method: 'discard',
    positionalArguments: [],
    namedArguments: {'userId': userId, 'operationId': operationId},
    invoke: () => _target.discard(userId: userId, operationId: operationId),
  );
}
