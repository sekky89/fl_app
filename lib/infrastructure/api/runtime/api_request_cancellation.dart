import 'dart:async';

/// Callback removing a previously registered cancellation listener.
typedef ApiCancellationListenerRemoval = void Function();

/// Registers a cancellation listener and returns its removal callback.
typedef ApiCancellationListenerRegistration = ApiCancellationListenerRemoval Function(void Function() listener);

/// Transport-neutral bridge from a caller-owned cancellation lifecycle.
final class ApiRequestCancellation {
  /// Bridges a caller-owned cancellation state and listener registration.
  factory ApiRequestCancellation({
    required bool Function() isCancelled,
    required ApiCancellationListenerRegistration addListener,
  }) => ApiRequestCancellation._(isCancelled, addListener);

  const ApiRequestCancellation._(this._isCancelled, this._addListener);

  final bool Function() _isCancelled;
  final ApiCancellationListenerRegistration _addListener;

  /// Whether the caller has already cancelled this operation.
  bool get isCancelled => _isCancelled();

  /// Registers a cancellation callback and returns its removal function.
  ApiCancellationListenerRemoval addListener(void Function() listener) => _addListener(listener);
}

/// Caller-owned cancellation lifecycle that can also enforce a whole-operation
/// deadline across multiple transport requests and waits.
final class ApiRequestCancellationScope {
  /// Owns cancellation listeners and an optional parent or operation deadline.
  ApiRequestCancellationScope({ApiRequestCancellation? parent, Duration? timeout}) {
    if (timeout != null && timeout <= Duration.zero) {
      throw ArgumentError.value(timeout, 'timeout', 'must be positive');
    }
    _parentRemoval = parent?.addListener(cancel);
    if (parent?.isCancelled ?? false) cancel();
    if (!_cancelled && timeout != null) {
      _deadlineTimer = Timer(timeout, () {
        _timedOut = true;
        cancel();
      });
    }
  }

  final Set<void Function()> _listeners = {};
  ApiCancellationListenerRemoval? _parentRemoval;
  Timer? _deadlineTimer;
  bool _cancelled = false;
  bool _timedOut = false;

  /// Transport-neutral cancellation signal exposed by this owned scope.
  late final ApiRequestCancellation cancellation = ApiRequestCancellation(
    isCancelled: () => _cancelled,
    addListener: (listener) {
      if (_cancelled) {
        listener();
        return () {};
      }
      _listeners.add(listener);
      return () => _listeners.remove(listener);
    },
  );

  /// Whether the caller has already cancelled this operation.
  bool get isCancelled => _cancelled;

  /// Whether the scope was cancelled by its whole-operation deadline.
  bool get timedOut => _timedOut;

  /// Cancels once and notifies currently registered listeners.
  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    _deadlineTimer?.cancel();
    _deadlineTimer = null;
    for (final listener in List.of(_listeners)) {
      listener();
    }
    _listeners.clear();
  }

  /// Releases resources and detaches listeners owned by this instance.
  void dispose() {
    _deadlineTimer?.cancel();
    _deadlineTimer = null;
    _parentRemoval?.call();
    _parentRemoval = null;
    _listeners.clear();
  }
}
