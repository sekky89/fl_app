// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outbox_status_repository.dart';

// **************************************************************************
// DevelopmentTraceGenerator
// **************************************************************************

final class OutboxStatusRepositoryDevelopmentTraceProxy implements OutboxStatusRepository {
  const OutboxStatusRepositoryDevelopmentTraceProxy(this._target, this._runtime);

  final OutboxStatusRepository _target;
  final DevelopmentTraceRuntime _runtime;

  @override
  Stream<OutboxQueueStatus> watchStatus(String userId) => _runtime.sync(
    layer: 'repository',
    target: 'OutboxStatusRepository',
    method: 'watchStatus',
    positionalArguments: [userId],
    namedArguments: {},
    invoke: () => _target.watchStatus(userId),
  );

  @override
  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit}) => _runtime.future(
    layer: 'repository',
    target: 'OutboxStatusRepository',
    method: 'loadFailed',
    positionalArguments: [],
    namedArguments: {'userId': userId, 'limit': limit},
    invoke: () => _target.loadFailed(userId: userId, limit: limit),
  );

  @override
  Future<void> retryFailed({required String userId, required String operationId}) => _runtime.future(
    layer: 'repository',
    target: 'OutboxStatusRepository',
    method: 'retryFailed',
    positionalArguments: [],
    namedArguments: {'userId': userId, 'operationId': operationId},
    invoke: () => _target.retryFailed(userId: userId, operationId: operationId),
  );

  @override
  Future<void> discardFailed({required String userId, required String operationId}) => _runtime.future(
    layer: 'repository',
    target: 'OutboxStatusRepository',
    method: 'discardFailed',
    positionalArguments: [],
    namedArguments: {'userId': userId, 'operationId': operationId},
    invoke: () => _target.discardFailed(userId: userId, operationId: operationId),
  );
}
