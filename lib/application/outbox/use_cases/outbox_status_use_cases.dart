import 'package:fl_app/domain/outbox/outbox_status_repository.dart';

final class OutboxStatusUseCases {
  const OutboxStatusUseCases(this._repository);

  final OutboxStatusRepository _repository;

  Stream<OutboxQueueStatus> observe(String userId) => _repository.watchStatus(userId);

  Future<List<FailedOutboxOperation>> loadFailed(String userId) => _repository.loadFailed(userId: userId);

  Future<void> retry({required String userId, required String operationId}) =>
      _repository.retryFailed(userId: userId, operationId: operationId);

  Future<void> discard({required String userId, required String operationId}) =>
      _repository.discardFailed(userId: userId, operationId: operationId);
}
