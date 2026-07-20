import 'dart:async';
import 'dart:convert';

import 'package:fl_app/data/outbox/outbox_status_mapping.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';

/// Non-persistent outbox used by Web and focused tests.
///
/// Web intentionally keeps outbox state only for the current app process. The
/// mobile implementations use Drift-backed SQLite instead.
final class InMemoryOutboxRepository implements TransactionalOutboxRepository, OutboxStatusRepository {
  InMemoryOutboxRepository({this.capacity = const OutboxCapacity()});

  final OutboxCapacity capacity;
  final Map<String, OutboxOperation> _operations = {};
  final Map<String, String> _operationIdByIdempotencyKey = {};
  bool _isDisposed = false;
  final StreamController<String> _changes = StreamController<String>.broadcast(sync: true);
  int _transactionDepth = 0;
  final Set<String> _transactionChanges = {};

  @override
  Future<T> transaction<T>(Future<T> Function() action) async {
    _ensureOpen();
    if (_transactionDepth > 0) {
      _transactionDepth++;
      try {
        return await action();
      } finally {
        _transactionDepth--;
      }
    }
    final operationsBefore = Map<String, OutboxOperation>.of(_operations);
    final keysBefore = Map<String, String>.of(_operationIdByIdempotencyKey);
    _transactionDepth = 1;
    try {
      final result = await action();
      _transactionDepth = 0;
      final changedUsers = Set<String>.of(_transactionChanges);
      _transactionChanges.clear();
      for (final userId in changedUsers) {
        _notifyChange(userId);
      }
      return result;
    } on Object {
      _operations
        ..clear()
        ..addAll(operationsBefore);
      _operationIdByIdempotencyKey
        ..clear()
        ..addAll(keysBefore);
      _transactionDepth = 0;
      _transactionChanges.clear();
      rethrow;
    }
  }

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
    final payloadBytes = _operations.values.fold<int>(
      utf8.encode(operation.payloadJson).length,
      (total, existing) => total + utf8.encode(existing.payloadJson).length,
    );
    if (_operations.length >= capacity.maxOperations || payloadBytes > capacity.maxPayloadBytes) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.capacityExceeded);
    }

    _operations[operation.operationId] = operation;
    _operationIdByIdempotencyKey[operation.idempotencyKey] = operation.operationId;
    _notifyChange(operation.userId);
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
    OutboxFailureCause? cause,
    String? failureCode,
  }) async {
    _ensureOpen();
    _updateFailure(
      userId: userId,
      operationId: operationId,
      state: OutboxOperationState.pending,
      classification: classification,
      nextAttemptAt: nextAttemptAt,
      cause: cause,
      failureCode: failureCode,
    );
  }

  @override
  Future<void> markFailed({
    required String userId,
    required String operationId,
    required OutboxFailureClassification classification,
    OutboxFailureCause? cause,
    String? failureCode,
  }) async {
    _ensureOpen();
    _updateFailure(
      userId: userId,
      operationId: operationId,
      state: OutboxOperationState.failed,
      classification: classification,
      nextAttemptAt: null,
      cause: cause,
      failureCode: failureCode,
    );
  }

  @override
  Future<void> deleteSucceeded({required String userId, required String operationId}) async {
    _ensureOpen();
    final operation = _operations[operationId];
    if (operation?.userId != userId) return;
    _operations.remove(operationId);
    _operationIdByIdempotencyKey.remove(operation!.idempotencyKey);
    _notifyChange(userId);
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
    if (operationIds.isNotEmpty) _notifyChange(userId);
    return operationIds.length;
  }

  @override
  Stream<OutboxQueueStatus> watchStatus(String userId) async* {
    _ensureOpen();
    yield _statusFor(userId);
    await for (final _ in _changes.stream.where((changedUserId) => changedUserId == userId)) {
      yield _statusFor(userId);
    }
  }

  @override
  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit}) async {
    _ensureOpen();
    _validateLimit(limit);
    final failed = _failedOperations(userId);
    final result = limit == null || limit >= failed.length ? failed : failed.take(limit);
    return List.unmodifiable(result.map(toFailedOutboxOperation));
  }

  @override
  Future<void> retryFailed({required String userId, required String operationId}) async {
    _ensureOpen();
    final operation = _operations[operationId];
    if (operation == null || operation.userId != userId || !canRetryFailedOutboxOperation(operation)) return;
    _operations[operationId] = _copyOperation(
      operation,
      state: OutboxOperationState.pending,
      attempts: 0,
      clearNextAttemptAt: true,
      clearFailure: true,
    );
    _notifyChange(userId);
  }

  @override
  Future<void> discardFailed({required String userId, required String operationId}) async {
    _ensureOpen();
    final operation = _operations[operationId];
    if (operation == null || operation.userId != userId || operation.state != OutboxOperationState.failed) return;
    _operations.remove(operationId);
    _operationIdByIdempotencyKey.remove(operation.idempotencyKey);
    _notifyChange(userId);
  }

  Future<void> dispose() async {
    if (_isDisposed) return;
    _isDisposed = true;
    _operations.clear();
    _operationIdByIdempotencyKey.clear();
    await _changes.close();
  }

  void _updateFailure({
    required String userId,
    required String operationId,
    required OutboxOperationState state,
    required OutboxFailureClassification classification,
    required DateTime? nextAttemptAt,
    required OutboxFailureCause? cause,
    required String? failureCode,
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
      failureCause: cause,
      failureCode: failureCode,
    );
    _notifyChange(userId);
  }

  List<OutboxOperation> _failedOperations(String userId) =>
      _operations.values.where((operation) {
        return operation.userId == userId && operation.state == OutboxOperationState.failed;
      }).toList()..sort((left, right) {
        final createdComparison = left.createdAt.compareTo(right.createdAt);
        return createdComparison != 0 ? createdComparison : left.operationId.compareTo(right.operationId);
      });

  OutboxQueueStatus _statusFor(String userId) {
    var pending = 0;
    var failed = 0;
    var synchronizing = false;
    for (final operation in _operations.values.where((operation) => operation.userId == userId)) {
      switch (operation.state) {
        case OutboxOperationState.pending:
          pending++;
        case OutboxOperationState.sending:
          synchronizing = true;
        case OutboxOperationState.failed:
          failed++;
        case OutboxOperationState.cancelled:
          break;
      }
    }
    return OutboxQueueStatus(pendingCount: pending, failedCount: failed, isSynchronizing: synchronizing);
  }

  OutboxOperation _copyOperation(
    OutboxOperation operation, {
    required OutboxOperationState state,
    required int attempts,
    bool clearNextAttemptAt = false,
    bool clearFailure = false,
  }) => OutboxOperation(
    operationId: operation.operationId,
    userId: operation.userId,
    type: operation.type,
    payloadJson: operation.payloadJson,
    configVersion: operation.configVersion,
    idempotencyKey: operation.idempotencyKey,
    retryPolicyId: operation.retryPolicyId,
    state: state,
    attempts: attempts,
    createdAt: operation.createdAt,
    nextAttemptAt: clearNextAttemptAt ? null : operation.nextAttemptAt,
    failureClassification: clearFailure ? null : operation.failureClassification,
    failureCause: clearFailure ? null : operation.failureCause,
    failureCode: clearFailure ? null : operation.failureCode,
  );

  void _validateLimit(int? limit) {
    if (limit != null && limit <= 0) throw ArgumentError.value(limit, 'limit', 'must be positive');
  }

  void _notifyChange(String userId) {
    if (_transactionDepth > 0) {
      _transactionChanges.add(userId);
      return;
    }
    if (!_changes.isClosed) _changes.add(userId);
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
