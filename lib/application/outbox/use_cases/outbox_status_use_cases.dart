import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';

part 'outbox_status_use_cases.g.dart';

@DevelopmentTrace()
abstract interface class OutboxStatusUseCases {
  const factory OutboxStatusUseCases(OutboxStatusRepository repository) = _OutboxStatusUseCases;

  Stream<OutboxQueueStatus> observe(String userId);

  Future<List<FailedOutboxOperation>> loadFailed(String userId);

  Future<void> retry({required String userId, required String operationId});

  Future<void> discard({required String userId, required String operationId});
}

final class _OutboxStatusUseCases implements OutboxStatusUseCases {
  const _OutboxStatusUseCases(this._repository);

  final OutboxStatusRepository _repository;

  @override
  Stream<OutboxQueueStatus> observe(String userId) => _repository.watchStatus(userId);

  @override
  Future<List<FailedOutboxOperation>> loadFailed(String userId) => _repository.loadFailed(userId: userId);

  @override
  Future<void> retry({required String userId, required String operationId}) =>
      _repository.retryFailed(userId: userId, operationId: operationId);

  @override
  Future<void> discard({required String userId, required String operationId}) =>
      _repository.discardFailed(userId: userId, operationId: operationId);
}
