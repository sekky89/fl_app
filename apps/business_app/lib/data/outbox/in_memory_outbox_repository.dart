import 'dart:convert';

import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';

/// Non-persistent outbox used by Web and focused tests.
///
/// Web intentionally keeps outbox state only for the current app process. The
/// mobile implementations use Drift-backed SQLite instead.
final class InMemoryOutboxRepository implements OutboxRepository {
  final Map<String, OutboxOperation> _operations = {};
  final Map<String, String> _operationIdByIdempotencyKey = {};
  bool _isDisposed = false;

  @override
  Future<void> enqueue(OutboxOperation operation) async {
    _ensureOpen();
    if (!_isJsonValue(operation.payloadJson)) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.invalidPayload);
    }
    if (_operations.containsKey(operation.operationId)) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.duplicateOperation);
    }
    if (_operationIdByIdempotencyKey.containsKey(operation.idempotencyKey)) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.duplicateIdempotencyKey);
    }

    _operations[operation.operationId] = operation;
    _operationIdByIdempotencyKey[operation.idempotencyKey] = operation.operationId;
  }

  @override
  Future<List<OutboxOperation>> loadPending({required String userId, DateTime? dueAt, int? limit}) async {
    _ensureOpen();
    final pending =
        _operations.values.where((operation) {
          if (operation.userId != userId || operation.state != OutboxOperationState.pending) return false;
          final nextAttemptAt = operation.nextAttemptAt;
          return dueAt == null || nextAttemptAt == null || !nextAttemptAt.isAfter(dueAt);
        }).toList()..sort((left, right) {
          final createdComparison = left.createdAt.compareTo(right.createdAt);
          return createdComparison != 0 ? createdComparison : left.operationId.compareTo(right.operationId);
        });

    final result = limit == null || limit >= pending.length ? pending : pending.take(limit);
    return List.unmodifiable(result);
  }

  @override
  Future<void> markForRetry({
    required String userId,
    required String operationId,
    required DateTime nextAttemptAt,
    OutboxFailureClassification classification = OutboxFailureClassification.retryable,
  }) async {
    _ensureOpen();
    _updateFailure(
      userId: userId,
      operationId: operationId,
      state: OutboxOperationState.pending,
      classification: classification,
      nextAttemptAt: nextAttemptAt,
    );
  }

  @override
  Future<void> markFailed({
    required String userId,
    required String operationId,
    required OutboxFailureClassification classification,
  }) async {
    _ensureOpen();
    _updateFailure(
      userId: userId,
      operationId: operationId,
      state: OutboxOperationState.failed,
      classification: classification,
      nextAttemptAt: null,
    );
  }

  @override
  Future<void> deleteSucceeded({required String userId, required String operationId}) async {
    _ensureOpen();
    final operation = _operations[operationId];
    if (operation?.userId != userId) return;
    _operations.remove(operationId);
    _operationIdByIdempotencyKey.remove(operation!.idempotencyKey);
  }

  @override
  Future<int> countForUser(String userId) async {
    _ensureOpen();
    return _operations.values.where((operation) => operation.userId == userId).length;
  }

  @override
  Future<int> deleteForUser(String userId) async {
    _ensureOpen();
    final operationIds = _operations.values
        .where((operation) => operation.userId == userId)
        .map((operation) => operation.operationId)
        .toList(growable: false);
    for (final operationId in operationIds) {
      final operation = _operations.remove(operationId)!;
      _operationIdByIdempotencyKey.remove(operation.idempotencyKey);
    }
    return operationIds.length;
  }

  Future<void> dispose() async {
    if (_isDisposed) return;
    _isDisposed = true;
    _operations.clear();
    _operationIdByIdempotencyKey.clear();
  }

  void _updateFailure({
    required String userId,
    required String operationId,
    required OutboxOperationState state,
    required OutboxFailureClassification classification,
    required DateTime? nextAttemptAt,
  }) {
    final operation = _operations[operationId];
    if (operation == null || operation.userId != userId) return;
    _operations[operationId] = OutboxOperation(
      operationId: operation.operationId,
      userId: operation.userId,
      type: operation.type,
      payloadJson: operation.payloadJson,
      configVersion: operation.configVersion,
      idempotencyKey: operation.idempotencyKey,
      retryPolicyId: operation.retryPolicyId,
      state: state,
      attempts: operation.attempts + 1,
      createdAt: operation.createdAt,
      nextAttemptAt: nextAttemptAt,
      failureClassification: classification,
    );
  }

  bool _isJsonValue(String source) {
    try {
      jsonDecode(source);
      return true;
    } on FormatException {
      return false;
    }
  }

  void _ensureOpen() {
    if (_isDisposed) throw StateError('The in-memory outbox repository has been disposed.');
  }
}
