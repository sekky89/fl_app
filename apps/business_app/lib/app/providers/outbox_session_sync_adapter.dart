import 'package:fl_app/data/outbox/outbox_sync_coordinator.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';

/// Adapts the sync coordinator and repository without deciding how either is
/// constructed or persisted.
final class CoordinatorOutboxSessionSyncService implements OutboxSessionSyncService {
  CoordinatorOutboxSessionSyncService(this._coordinator, this._repository, {this.verifyIntegrity});

  final OutboxSyncCoordinator _coordinator;
  final OutboxRepository _repository;
  final Future<void> Function()? verifyIntegrity;

  @override
  Future<OutboxSessionSyncSummary> start() async {
    await verifyIntegrity?.call();
    return _toSessionSummary(await _coordinator.start());
  }

  @override
  Future<OutboxSessionSyncSummary> processDue() async => _toSessionSummary(await _coordinator.processDue());

  @override
  Future<int> pendingCount() => _repository.countForUser(_coordinator.userId);

  @override
  Future<int> discardPending() async {
    // Stop session-owned wakeups and wait for any in-flight synchronization
    // before deleting the queue. Otherwise a trigger could reload or mutate a
    // record while logout teardown is removing the same user's operations.
    await _coordinator.dispose();
    return _repository.deleteForUser(_coordinator.userId);
  }

  @override
  Future<void> dispose() => _coordinator.dispose();

  static OutboxSessionSyncSummary _toSessionSummary(OutboxSyncSummary summary) => OutboxSessionSyncSummary(
    succeeded: summary.succeeded,
    scheduledForRetry: summary.scheduledForRetry,
    failed: summary.failed,
    conflicted: summary.conflicted,
  );
}
