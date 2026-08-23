import 'package:freezed_annotation/freezed_annotation.dart';

part 'outbox_operation.freezed.dart';

enum OutboxOperationState { pending, sending, failed, cancelled }

enum OutboxFailureClassification { retryable, permanent, retryExhausted }

/// Transport-independent cause retained for user-visible failure recovery.
enum OutboxFailureCause { transient, pessimisticLock, dataConflict, permanent, localPersistence, unknown }

@freezed
abstract class OutboxOperation with _$OutboxOperation {
  const factory OutboxOperation({
    required String operationId,
    required String userId,
    required String type,
    required String payloadJson,
    required String configVersion,
    required String idempotencyKey,
    required String retryPolicyId,
    required OutboxOperationState state,
    required int attempts,
    required DateTime createdAt,
    DateTime? nextAttemptAt,
    DateTime? sendingStartedAt,
    OutboxFailureClassification? failureClassification,
    OutboxFailureCause? failureCause,
    String? failureCode,
  }) = _OutboxOperation;
}
