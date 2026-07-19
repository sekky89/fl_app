abstract interface class OutboxSyncTrigger {
  Stream<void> get events;
}

/// Default trigger for platforms where no connectivity or lifecycle signal has
/// been wired yet. Initial processing still occurs when the coordinator starts.
final class NoOpOutboxSyncTrigger implements OutboxSyncTrigger {
  const NoOpOutboxSyncTrigger();

  @override
  Stream<void> get events => const Stream.empty();
}
