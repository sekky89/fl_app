/// A read-only cancellation signal supplied by the logical operation owner.
final class OperationCancellation {
  const OperationCancellation._(this._scope);
  final OperationCancellationScope _scope;

  /// Whether this logical operation has ended.
  bool get isCancelled => _scope.isCancelled;

  /// Observes cancellation; returns a callback that detaches this listener.
  void Function() addListener(void Function() listener) {
    if (isCancelled) {
      listener();
      return () {};
    }
    _scope._listeners.add(listener);
    return () => _scope._listeners.remove(listener);
  }
}

/// Owns the cancellation lifecycle of one bounded business operation.
final class OperationCancellationScope {
  final Set<void Function()> _listeners = {};
  bool _cancelled = false;

  /// Signal passed to stateless repository operations.
  late final OperationCancellation cancellation = OperationCancellation._(this);

  /// Whether this operation has ended.
  bool get isCancelled => _cancelled;

  /// Ends the operation and notifies current requests once.
  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    final listeners = List.of(_listeners);
    _listeners.clear();
    for (final listener in listeners) {
      listener();
    }
  }

  /// Cancels outstanding work and releases listeners owned by this scope.
  void dispose() => cancel();
}
