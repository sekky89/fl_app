import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart';
import 'package:fl_app/data/outbox/outbox_database.dart';
import 'package:fl_app/data/outbox/outbox_status_mapping.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';

final class DriftOutboxRepository implements TransactionalOutboxRepository, OutboxStatusRepository {
  DriftOutboxRepository(this._database, {this.capacity = const OutboxCapacity(), Clock? clock})
    : _clock = clock ?? const Clock();

  final OutboxDatabase _database;
  final OutboxCapacity capacity;
  final Clock _clock;

  @override
  Future<T> transaction<T>(Future<T> Function() action) => _database.transaction(action);

  @override
  Future<void> enqueue(OutboxOperation operation) async {
    if (!_isJsonValue(operation.payloadJson)) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.invalidPayload);
    }

    try {
      await _database.transaction(() async {
        final duplicateOperation = await (_database.select(
          _database.outboxEntries,
        )..where((entry) => entry.operationId.equals(operation.operationId))).getSingleOrNull();
        if (duplicateOperation != null) {
          throw const OutboxEnqueueException(OutboxEnqueueFailure.duplicateOperation);
        }

        final duplicateIdempotencyKey = await (_database.select(
          _database.outboxEntries,
        )..where((entry) => entry.idempotencyKey.equals(operation.idempotencyKey))).getSingleOrNull();
        if (duplicateIdempotencyKey != null) {
          throw const OutboxEnqueueException(OutboxEnqueueFailure.duplicateIdempotencyKey);
        }

        await _verifyCapacity(operation.payloadJson);
        final inserted = await _database
            .into(_database.outboxEntries)
            .insert(_toCompanion(operation), mode: InsertMode.insertOrIgnore);
        if (inserted == 0) {
          throw const OutboxEnqueueException(OutboxEnqueueFailure.duplicateOperation);
        }
      });
    } on OutboxEnqueueException {
      rethrow;
    } on Exception {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.storageUnavailable);
    }
  }

  Future<void> _verifyCapacity(String payloadJson) async {
    final rows = await (_database.selectOnly(
      _database.outboxEntries,
    )..addColumns([_database.outboxEntries.payloadJson])).get();
    if (rows.length >= capacity.maxOperations) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.capacityExceeded);
    }
    var payloadBytes = utf8.encode(payloadJson).length;
    for (final row in rows) {
      payloadBytes += utf8.encode(row.read(_database.outboxEntries.payloadJson) ?? '').length;
      if (payloadBytes > capacity.maxPayloadBytes) {
        throw const OutboxEnqueueException(OutboxEnqueueFailure.capacityExceeded);
      }
    }
    if (payloadBytes > capacity.maxPayloadBytes) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.capacityExceeded);
    }
  }

  @override
  Future<List<OutboxOperation>> loadPending({required String userId, DateTime? dueAt, int? limit}) async {
    final query = _database.select(_database.outboxEntries)
      ..where((entry) {
        final pending = entry.userId.equals(userId) & entry.state.equals(OutboxOperationState.pending.name);
        return dueAt == null
            ? pending
            : pending & (entry.nextAttemptAt.isNull() | entry.nextAttemptAt.isSmallerOrEqualValue(dueAt));
      })
      ..orderBy([
        (entry) => OrderingTerm(expression: entry.createdAt),
        (entry) => OrderingTerm(expression: entry.operationId),
      ]);
    if (limit != null) query.limit(limit);
    return List.unmodifiable((await query.get()).map(_toDomain));
  }

  @override
  Future<OutboxOperation?> claimNextPending({required String userId, required DateTime dueAt}) {
    return _database.transaction(() async {
      final query = _database.select(_database.outboxEntries)
        ..where(
          (entry) =>
              entry.userId.equals(userId) &
              entry.state.equals(OutboxOperationState.pending.name) &
              (entry.nextAttemptAt.isNull() | entry.nextAttemptAt.isSmallerOrEqualValue(dueAt)),
        )
        ..orderBy([
          (entry) => OrderingTerm(expression: entry.createdAt),
          (entry) => OrderingTerm(expression: entry.operationId),
        ])
        ..limit(1);
      final candidate = await query.getSingleOrNull();
      if (candidate == null) return null;
      final update = _database.update(_database.outboxEntries)
        ..where(
          (entry) =>
              entry.userId.equals(userId) &
              entry.operationId.equals(candidate.operationId) &
              entry.state.equals(OutboxOperationState.pending.name),
        );
      final changed = await update.write(
        OutboxEntriesCompanion(state: Value(OutboxOperationState.sending.name), sendingStartedAt: Value(dueAt)),
      );
      if (changed != 1) return null;
      return _toDomain(candidate.copyWith(state: OutboxOperationState.sending.name, sendingStartedAt: Value(dueAt)));
    });
  }

  @override
  Future<int> recoverStaleSending({required String userId, required DateTime staleBefore}) async {
    final statement = _database.update(_database.outboxEntries)
      ..where(
        (entry) =>
            entry.userId.equals(userId) &
            entry.state.equals(OutboxOperationState.sending.name) &
            (entry.sendingStartedAt.isNull() | entry.sendingStartedAt.isSmallerOrEqualValue(staleBefore)),
      );
    return statement.write(
      OutboxEntriesCompanion(state: Value(OutboxOperationState.pending.name), sendingStartedAt: const Value(null)),
    );
  }

  @override
  Future<void> markForRetry({
    required String userId,
    required String operationId,
    required DateTime nextAttemptAt,
    OutboxFailureClassification classification = OutboxFailureClassification.retryable,
    OutboxFailureCause? cause,
    String? failureCode,
  }) => _updateFailure(
    userId: userId,
    operationId: operationId,
    state: OutboxOperationState.pending,
    classification: classification,
    nextAttemptAt: Value(nextAttemptAt),
    cause: cause,
    failureCode: failureCode,
  );

  @override
  Future<void> markFailed({
    required String userId,
    required String operationId,
    required OutboxFailureClassification classification,
    OutboxFailureCause? cause,
    String? failureCode,
  }) => _updateFailure(
    userId: userId,
    operationId: operationId,
    state: OutboxOperationState.failed,
    classification: classification,
    nextAttemptAt: const Value(null),
    cause: cause,
    failureCode: failureCode,
  );

  Future<void> _updateFailure({
    required String userId,
    required String operationId,
    required OutboxOperationState state,
    required OutboxFailureClassification classification,
    required Value<DateTime?> nextAttemptAt,
    required OutboxFailureCause? cause,
    required String? failureCode,
  }) async {
    await _database.transaction(() async {
      final statement = _database.update(_database.outboxEntries)
        ..where(
          (entry) =>
              entry.userId.equals(userId) &
              entry.operationId.equals(operationId) &
              entry.state.equals(OutboxOperationState.sending.name),
        );
      final changed = await statement.write(
        OutboxEntriesCompanion.custom(
          state: Constant(state.name),
          attempts: _database.outboxEntries.attempts + const Constant(1),
          nextAttemptAt: nextAttemptAt.present ? Constant(nextAttemptAt.value) : const Constant(null),
          sendingStartedAt: const Constant(null),
          failureClassification: Constant(classification.name),
          failureCause: Constant(cause?.name),
          failureCode: Constant(failureCode),
        ),
      );
      if (changed == 1) await _recordCompletion(userId);
    });
  }

  @override
  Future<void> deleteSucceeded({required String userId, required String operationId}) async {
    await _database.transaction(() async {
      final deleted =
          await (_database.delete(_database.outboxEntries)..where(
                (entry) =>
                    entry.userId.equals(userId) &
                    entry.operationId.equals(operationId) &
                    entry.state.equals(OutboxOperationState.sending.name),
              ))
              .go();
      if (deleted == 1) await _recordCompletion(userId);
    });
  }

  @override
  Future<int> countForUser(String userId) =>
      (_database.selectOnly(_database.outboxEntries)
            ..addColumns([_database.outboxEntries.operationId.count()])
            ..where(_database.outboxEntries.userId.equals(userId)))
          .map((row) => row.read(_database.outboxEntries.operationId.count()) ?? 0)
          .getSingle();

  @override
  Future<int> deleteForUser(String userId) => _database.transaction(() async {
    final deleted = await (_database.delete(
      _database.outboxEntries,
    )..where((entry) => entry.userId.equals(userId))).go();
    await (_database.delete(_database.outboxSyncStatuses)..where((entry) => entry.userId.equals(userId))).go();
    return deleted;
  });

  @override
  Stream<OutboxQueueStatus> watchStatus(String userId) {
    final query = _database.customSelect(
      'SELECT state, NULL AS last_completed_at FROM outbox_entries WHERE user_id = ?1 '
      'UNION ALL SELECT NULL AS state, last_completed_at FROM outbox_sync_statuses WHERE user_id = ?1',
      variables: [Variable.withString(userId)],
      readsFrom: {_database.outboxEntries, _database.outboxSyncStatuses},
    );
    return query.watch().map((resultRows) {
      var pending = 0;
      var failed = 0;
      var synchronizing = false;
      DateTime? lastCompletedAt;
      for (final row in resultRows) {
        final state = row.readNullable<String>('state');
        if (state == null) {
          lastCompletedAt = row.readNullable<DateTime>('last_completed_at')?.toUtc();
          continue;
        }
        switch (OutboxOperationState.values.byName(state)) {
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
      return OutboxQueueStatus(
        pendingCount: pending,
        failedCount: failed,
        isSynchronizing: synchronizing,
        lastCompletedAt: lastCompletedAt,
      );
    });
  }

  @override
  Future<List<FailedOutboxOperation>> loadFailed({required String userId, int? limit}) async {
    if (limit != null && limit <= 0) throw ArgumentError.value(limit, 'limit', 'must be positive');
    final query = _database.select(_database.outboxEntries)
      ..where((entry) => entry.userId.equals(userId) & entry.state.equals(OutboxOperationState.failed.name))
      ..orderBy([
        (entry) => OrderingTerm(expression: entry.createdAt),
        (entry) => OrderingTerm(expression: entry.operationId),
      ]);
    if (limit != null) query.limit(limit);
    return List.unmodifiable((await query.get()).map(_toDomain).map(toFailedOutboxOperation));
  }

  @override
  Future<void> retryFailed({required String userId, required String operationId}) async {
    final query = _database.select(_database.outboxEntries)
      ..where((entry) => entry.userId.equals(userId) & entry.operationId.equals(operationId));
    final row = await query.getSingleOrNull();
    if (row == null || !canRetryFailedOutboxOperation(_toDomain(row))) return;
    final statement = _database.update(_database.outboxEntries)
      ..where(
        (entry) =>
            entry.userId.equals(userId) &
            entry.operationId.equals(operationId) &
            entry.state.equals(OutboxOperationState.failed.name),
      );
    await statement.write(
      const OutboxEntriesCompanion(
        state: Value('pending'),
        attempts: Value(0),
        nextAttemptAt: Value(null),
        failureClassification: Value(null),
        failureCause: Value(null),
        failureCode: Value(null),
      ),
    );
  }

  @override
  Future<void> discardFailed({required String userId, required String operationId}) async {
    await (_database.delete(_database.outboxEntries)..where(
          (entry) =>
              entry.userId.equals(userId) &
              entry.operationId.equals(operationId) &
              entry.state.equals(OutboxOperationState.failed.name),
        ))
        .go();
  }

  bool _isJsonValue(String source) {
    try {
      jsonDecode(source);
      return true;
    } on FormatException {
      return false;
    }
  }

  OutboxEntriesCompanion _toCompanion(OutboxOperation operation) => OutboxEntriesCompanion.insert(
    operationId: operation.operationId,
    userId: operation.userId,
    type: operation.type,
    payloadJson: operation.payloadJson,
    configVersion: operation.configVersion,
    idempotencyKey: operation.idempotencyKey,
    retryPolicyId: operation.retryPolicyId,
    state: operation.state.name,
    attempts: Value(operation.attempts),
    createdAt: operation.createdAt,
    nextAttemptAt: Value(operation.nextAttemptAt),
    sendingStartedAt: Value(operation.sendingStartedAt),
    failureClassification: Value(operation.failureClassification?.name),
    failureCause: Value(operation.failureCause?.name),
    failureCode: Value(operation.failureCode),
  );

  OutboxOperation _toDomain(OutboxEntry row) => OutboxOperation(
    operationId: row.operationId,
    userId: row.userId,
    type: row.type,
    payloadJson: row.payloadJson,
    configVersion: row.configVersion,
    idempotencyKey: row.idempotencyKey,
    retryPolicyId: row.retryPolicyId,
    state: OutboxOperationState.values.byName(row.state),
    attempts: row.attempts,
    createdAt: row.createdAt,
    nextAttemptAt: row.nextAttemptAt,
    sendingStartedAt: row.sendingStartedAt,
    failureClassification: row.failureClassification == null
        ? null
        : OutboxFailureClassification.values.byName(row.failureClassification!),
    failureCause: row.failureCause == null ? null : OutboxFailureCause.values.byName(row.failureCause!),
    failureCode: row.failureCode,
  );

  Future<void> _recordCompletion(String userId) => _database
      .into(_database.outboxSyncStatuses)
      .insertOnConflictUpdate(
        OutboxSyncStatusesCompanion.insert(userId: userId, lastCompletedAt: _clock.now().toUtc()),
      );
}
