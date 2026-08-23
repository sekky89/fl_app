import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'outbox_status_repository.freezed.dart';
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

@freezed
abstract class OutboxQueueStatus with _$OutboxQueueStatus {
  const factory OutboxQueueStatus({
    required int pendingCount,
    required int failedCount,
    required bool isSynchronizing,
    DateTime? lastCompletedAt,
  }) = _OutboxQueueStatus;
}

@freezed
abstract class FailedOutboxOperation with _$FailedOutboxOperation {
  const factory FailedOutboxOperation({
    required String operationId,
    required String type,
    required int attempts,
    required DateTime createdAt,
    required OutboxFailureClassification classification,
    required OutboxFailureKind failureKind,
    required bool canRetry,
    String? failureCode,
  }) = _FailedOutboxOperation;
}

/// Observable, user-scoped queue state consumed by synchronization UI.
@DevelopmentTrace()
abstract interface class OutboxStatusRepository {
  Stream<OutboxQueueStatus> watchStatus(String userId);

  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit});

  Future<void> retryFailed({required String userId, required String operationId});

  Future<void> discardFailed({required String userId, required String operationId});
}
