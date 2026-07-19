import 'outbox_operation.dart';

enum OutboxEnqueueFailure { duplicateOperation, duplicateIdempotencyKey, invalidPayload }

final class OutboxEnqueueException implements Exception {
  const OutboxEnqueueException(this.failure);

  final OutboxEnqueueFailure failure;

  @override
  String toString() => 'OutboxEnqueueException($failure)';
}

abstract interface class OutboxRepository {
  Future<void> enqueue(OutboxOperation operation);

  Future<List<OutboxOperation>> loadPending({required String userId, DateTime? dueAt, int? limit});

  Future<void> markForRetry({
    required String userId,
    required String operationId,
    required DateTime nextAttemptAt,
    OutboxFailureClassification classification,
  });

  Future<void> markFailed({
    required String userId,
    required String operationId,
    required OutboxFailureClassification classification,
  });

  Future<void> deleteSucceeded({required String userId, required String operationId});

  Future<int> countForUser(String userId);

  Future<int> deleteForUser(String userId);
}
