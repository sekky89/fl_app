import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';

import 'outbox_database.dart';

final class DriftOutboxRepository implements OutboxRepository {
  const DriftOutboxRepository(this._database);

  final OutboxDatabase _database;

  @override
  Future<void> enqueue(OutboxOperation operation) async {
    if (!_isJsonValue(operation.payloadJson)) {
      throw const OutboxEnqueueException(OutboxEnqueueFailure.invalidPayload);
    }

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

    final inserted = await _database
        .into(_database.outboxEntries)
        .insert(_toCompanion(operation), mode: InsertMode.insertOrIgnore);
    if (inserted == 0) {
      // The unique constraints are the final guard if another enqueue wins
      // between the readable duplicate checks and this insert.
      throw const OutboxEnqueueException(OutboxEnqueueFailure.duplicateOperation);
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
  Future<void> markForRetry({
    required String userId,
    required String operationId,
    required DateTime nextAttemptAt,
    OutboxFailureClassification classification = OutboxFailureClassification.retryable,
  }) => _updateFailure(
    userId: userId,
    operationId: operationId,
    state: OutboxOperationState.pending,
    classification: classification,
    nextAttemptAt: Value(nextAttemptAt),
  );

  @override
  Future<void> markFailed({
    required String userId,
    required String operationId,
    required OutboxFailureClassification classification,
  }) => _updateFailure(
    userId: userId,
    operationId: operationId,
    state: OutboxOperationState.failed,
    classification: classification,
    nextAttemptAt: const Value(null),
  );

  Future<void> _updateFailure({
    required String userId,
    required String operationId,
    required OutboxOperationState state,
    required OutboxFailureClassification classification,
    required Value<DateTime?> nextAttemptAt,
  }) async {
    final statement = _database.update(_database.outboxEntries)
      ..where((entry) => entry.userId.equals(userId) & entry.operationId.equals(operationId));
    await statement.write(
      OutboxEntriesCompanion.custom(
        state: Constant(state.name),
        attempts: _database.outboxEntries.attempts + const Constant(1),
        nextAttemptAt: nextAttemptAt.present ? Constant(nextAttemptAt.value) : const Constant(null),
        failureClassification: Constant(classification.name),
      ),
    );
  }

  @override
  Future<void> deleteSucceeded({required String userId, required String operationId}) async {
    await (_database.delete(
      _database.outboxEntries,
    )..where((entry) => entry.userId.equals(userId) & entry.operationId.equals(operationId))).go();
  }

  @override
  Future<int> countForUser(String userId) =>
      (_database.selectOnly(_database.outboxEntries)
            ..addColumns([_database.outboxEntries.operationId.count()])
            ..where(_database.outboxEntries.userId.equals(userId)))
          .map((row) => row.read(_database.outboxEntries.operationId.count()) ?? 0)
          .getSingle();

  @override
  Future<int> deleteForUser(String userId) =>
      (_database.delete(_database.outboxEntries)..where((entry) => entry.userId.equals(userId))).go();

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
    failureClassification: Value(operation.failureClassification?.name),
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
    failureClassification: row.failureClassification == null
        ? null
        : OutboxFailureClassification.values.byName(row.failureClassification!),
  );
}
