import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';

part 'outbox_status_repository.g.dart';

enum OutboxFailureKind {
  transientExhausted,
  pessimisticLockExhausted,
  validation,
  unauthorized,
  forbidden,
  dataConflict,
  targetMissing,
  incompatibleContract,
  localPersistence,
  unknown,
}

final class OutboxQueueStatus {
  const OutboxQueueStatus({
    required this.pendingCount,
    required this.failedCount,
    required this.isSynchronizing,
    this.lastCompletedAt,
  });

  final int pendingCount;
  final int failedCount;
  final bool isSynchronizing;
  final DateTime? lastCompletedAt;
}

final class FailedOutboxOperation {
  const FailedOutboxOperation({
    required this.operationId,
    required this.type,
    required this.attempts,
    required this.createdAt,
    required this.classification,
    required this.failureKind,
    required this.canRetry,
    this.failureCode,
  });

  final String operationId;
  final String type;
  final int attempts;
  final DateTime createdAt;
  final OutboxFailureClassification classification;
  final OutboxFailureKind failureKind;
  final bool canRetry;
  final String? failureCode;
}

/// Observable, user-scoped queue state consumed by synchronization UI.
@DevelopmentTrace()
abstract interface class OutboxStatusRepository {
  Stream<OutboxQueueStatus> watchStatus(String userId);

  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit});

  Future<void> retryFailed({required String userId, required String operationId});

  Future<void> discardFailed({required String userId, required String operationId});
}
