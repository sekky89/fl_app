import 'package:fl_app/domain/outbox/outbox_operation.dart';

enum OutboxEnqueueFailure {
  duplicateOperation,
  duplicateIdempotencyKey,
  invalidPayload,
  capacityExceeded,
  storageUnavailable,
}

final class OutboxEnqueueException implements Exception {
  const OutboxEnqueueException(this.failure);

  final OutboxEnqueueFailure failure;

  @override
  String toString() => 'OutboxEnqueueException($failure)';
}

/// Safety limits for the durable queue.
///
/// The byte limit applies to the UTF-8 encoded payloads. It intentionally does
/// not attempt to predict SQLite page overhead; its purpose is to prevent an
/// unexpectedly growing request queue from consuming unbounded storage.
final class OutboxCapacity {
  const OutboxCapacity({this.maxOperations = 1000, this.maxPayloadBytes = 10 * 1024 * 1024})
    : assert(maxOperations > 0),
      assert(maxPayloadBytes > 0);

  final int maxOperations;
  final int maxPayloadBytes;
}

abstract interface class OutboxRepository {
  Future<void> enqueue(OutboxOperation operation);

  Future<List<OutboxOperation>> loadPending({required String userId, DateTime? dueAt, int? limit});

  /// Atomically moves the oldest due operation from pending to sending.
  ///
  /// A null result means another worker claimed the candidate or no due work
  /// exists. Callers must send only the operation returned by this method.
  Future<OutboxOperation?> claimNextPending({required String userId, required DateTime dueAt});

  /// Returns abandoned sending operations to pending during session startup.
  ///
  /// Implementations only recover claims whose lease began at or before
  /// [staleBefore]. The operation's completed-attempt count is unchanged.
  Future<int> recoverStaleSending({required String userId, required DateTime staleBefore});

  Future<void> markForRetry({
    required String userId,
    required String operationId,
    required DateTime nextAttemptAt,
    OutboxFailureClassification classification,
    OutboxFailureCause? cause,
    String? failureCode,
  });

  Future<void> markFailed({
    required String userId,
    required String operationId,
    required OutboxFailureClassification classification,
    OutboxFailureCause? cause,
    String? failureCode,
  });

  Future<void> deleteSucceeded({required String userId, required String operationId});

  Future<int> countForUser(String userId);

  Future<int> deleteForUser(String userId);
}

/// Outbox storage capable of joining related local writes in one transaction.
///
/// A related repository can participate when it uses the same underlying
/// database. Calls made through this repository inside [transaction] use that
/// same transaction, so either the local update and enqueue both commit or
/// neither does.
abstract interface class TransactionalOutboxRepository implements OutboxRepository {
  Future<T> transaction<T>(Future<T> Function() action);
}
