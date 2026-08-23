/// SDK- and storage-neutral summary of one durable outbox synchronization pass.
final class OutboxSessionSyncSummary {
  const OutboxSessionSyncSummary({
    this.succeeded = 0,
    this.scheduledForRetry = 0,
    this.failed = 0,
    this.conflicted = 0,
  });

  final int succeeded;
  final int scheduledForRetry;
  final int failed;
  final int conflicted;
}

/// Login-session-owned boundary around durable synchronization.
///
/// The Login-session owner controls lifecycle; data adapters decide whether
/// persistence is Drift-backed or in-memory.
abstract interface class OutboxSessionSyncService {
  Future<OutboxSessionSyncSummary> start();

  Future<OutboxSessionSyncSummary> processDue();

  Future<int> pendingCount();

  Future<int> discardPending();

  Future<void> dispose();
}
