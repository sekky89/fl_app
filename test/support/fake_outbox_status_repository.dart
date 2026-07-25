import 'dart:async';

import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';

final class FakeOutboxStatusRepository implements OutboxStatusRepository {
  FakeOutboxStatusRepository({
    this.status = const OutboxQueueStatus(pendingCount: 2, failedCount: 1, isSynchronizing: false),
    List<FailedOutboxOperation>? failed,
  }) : failed = failed ?? [failedOutboxOperationFixture()];

  final _controller = StreamController<OutboxQueueStatus>.broadcast(sync: true);
  OutboxQueueStatus status;
  List<FailedOutboxOperation> failed;
  bool retryError = false;
  final watchedUsers = <String>[];
  final loadedUsers = <String>[];
  final retried = <(String, String)>[];
  final discarded = <(String, String)>[];

  void emit(OutboxQueueStatus value) {
    status = value;
    _controller.add(value);
  }

  Future<void> dispose() => _controller.close();

  @override
  Stream<OutboxQueueStatus> watchStatus(String userId) async* {
    watchedUsers.add(userId);
    yield status;
    yield* _controller.stream;
  }

  @override
  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit}) async {
    loadedUsers.add(userId);
    return List.unmodifiable(failed);
  }

  @override
  Future<void> retryFailed({required String userId, required String operationId}) async {
    if (retryError) throw StateError('fixture retry failure');
    retried.add((userId, operationId));
    failed = failed.where((operation) => operation.operationId != operationId).toList();
    emit(OutboxQueueStatus(pendingCount: status.pendingCount + 1, failedCount: failed.length, isSynchronizing: false));
  }

  @override
  Future<void> discardFailed({required String userId, required String operationId}) async {
    discarded.add((userId, operationId));
    failed = failed.where((operation) => operation.operationId != operationId).toList();
    emit(OutboxQueueStatus(pendingCount: status.pendingCount, failedCount: failed.length, isSynchronizing: false));
  }
}

FailedOutboxOperation failedOutboxOperationFixture({String operationId = 'failed-1', bool canRetry = true}) =>
    FailedOutboxOperation(
      operationId: operationId,
      type: 'inventory.submit',
      attempts: 5,
      createdAt: DateTime.utc(2026),
      classification: canRetry ? OutboxFailureClassification.retryExhausted : OutboxFailureClassification.permanent,
      failureKind: canRetry ? OutboxFailureKind.transientExhausted : OutboxFailureKind.validation,
      canRetry: canRetry,
      failureCode: canRetry ? 'network.timeout' : 'validation.invalid',
    );
