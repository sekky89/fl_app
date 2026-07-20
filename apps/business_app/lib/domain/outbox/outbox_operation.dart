enum OutboxOperationState { pending, sending, failed, cancelled }

enum OutboxFailureClassification { retryable, permanent, retryExhausted }

/// Transport-independent cause retained for user-visible failure recovery.
enum OutboxFailureCause { transient, pessimisticLock, dataConflict, permanent, localPersistence, unknown }

final class OutboxOperation {
  const OutboxOperation({
    required this.operationId,
    required this.userId,
    required this.type,
    required this.payloadJson,
    required this.configVersion,
    required this.idempotencyKey,
    required this.retryPolicyId,
    required this.state,
    required this.attempts,
    required this.createdAt,
    this.nextAttemptAt,
    this.sendingStartedAt,
    this.failureClassification,
    this.failureCause,
    this.failureCode,
  });

  final String operationId;
  final String userId;
  final String type;
  final String payloadJson;
  final String configVersion;
  final String idempotencyKey;
  final String retryPolicyId;
  final OutboxOperationState state;
  final int attempts;
  final DateTime createdAt;
  final DateTime? nextAttemptAt;
  final DateTime? sendingStartedAt;
  final OutboxFailureClassification? failureClassification;
  final OutboxFailureCause? failureCause;

  /// Stable, payload-free code. Transport error messages must not be stored.
  final String? failureCode;
}
