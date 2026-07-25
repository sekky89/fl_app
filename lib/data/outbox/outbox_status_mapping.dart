import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';

OutboxFailureKind outboxFailureKind(OutboxOperation operation) {
  final code = operation.failureCode?.toLowerCase();
  if (code != null) {
    if (code.contains('validation') || code.contains('invalid')) return OutboxFailureKind.validation;
    if (code.contains('unauthorized') || code.contains('unauthenticated')) return OutboxFailureKind.unauthorized;
    if (code.contains('forbidden')) return OutboxFailureKind.forbidden;
    if (code.contains('not_found') || code.contains('not-found') || code.contains('missing')) {
      return OutboxFailureKind.targetMissing;
    }
    if (code.contains('incompatible') || code.contains('contract')) return OutboxFailureKind.incompatibleContract;
    if (code.contains('persistence') || code.contains('storage')) return OutboxFailureKind.localPersistence;
  }

  return switch (operation.failureCause) {
    OutboxFailureCause.transient => OutboxFailureKind.transientExhausted,
    OutboxFailureCause.pessimisticLock => OutboxFailureKind.pessimisticLockExhausted,
    OutboxFailureCause.dataConflict => OutboxFailureKind.dataConflict,
    OutboxFailureCause.localPersistence => OutboxFailureKind.localPersistence,
    OutboxFailureCause.permanent || OutboxFailureCause.unknown || null => OutboxFailureKind.unknown,
  };
}

bool canRetryFailedOutboxOperation(OutboxOperation operation) =>
    operation.state == OutboxOperationState.failed &&
    operation.failureClassification == OutboxFailureClassification.retryExhausted &&
    operation.failureCause != OutboxFailureCause.dataConflict &&
    operation.failureCause != OutboxFailureCause.permanent;

FailedOutboxOperation toFailedOutboxOperation(OutboxOperation operation) => FailedOutboxOperation(
  operationId: operation.operationId,
  type: operation.type,
  attempts: operation.attempts,
  createdAt: operation.createdAt,
  classification: operation.failureClassification ?? OutboxFailureClassification.permanent,
  failureKind: outboxFailureKind(operation),
  canRetry: canRetryFailedOutboxOperation(operation),
  failureCode: operation.failureCode,
);
