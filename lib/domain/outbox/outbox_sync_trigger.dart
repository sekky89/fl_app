import 'dart:async';

abstract interface class OutboxSyncTrigger {
  Stream<void> get events;
}

/// Merges independent wake-up hints without assigning reachability semantics
/// to any one of them.
final class MergedOutboxSyncTrigger implements OutboxSyncTrigger {
  MergedOutboxSyncTrigger(Iterable<OutboxSyncTrigger> triggers) : _triggers = List.unmodifiable(triggers);

  final List<OutboxSyncTrigger> _triggers;

  @override
  Stream<void> get events => Stream<void>.multi((controller) {
    final subscriptions = <StreamSubscription<void>>[];
    for (final trigger in _triggers) {
      subscriptions.add(trigger.events.listen(controller.add, onError: controller.addError));
    }
    controller.onCancel = () async {
      for (final subscription in subscriptions) {
        await subscription.cancel();
      }
    };
  });
}

/// Default trigger for platforms where no connectivity or lifecycle signal has
/// been wired yet. Initial processing still occurs when the coordinator starts.
final class NoOpOutboxSyncTrigger implements OutboxSyncTrigger {
  const NoOpOutboxSyncTrigger();

  @override
  Stream<void> get events => const Stream.empty();
}
