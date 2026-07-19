import 'package:flutter/foundation.dart';

enum OutboxOperationState { pending, sending, failed, cancelled }

enum OutboxFailureClassification { retryable, permanent, retryExhausted }

@immutable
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
    this.failureClassification,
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
  final OutboxFailureClassification? failureClassification;
}
