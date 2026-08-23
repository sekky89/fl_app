import 'dart:async';

typedef ApiCancellationListenerRemoval = void Function();
typedef ApiCancellationListenerRegistration = ApiCancellationListenerRemoval Function(void Function() listener);

/// Transport-neutral bridge from a caller-owned cancellation lifecycle.
final class ApiRequestCancellation {
  factory ApiRequestCancellation({
    required bool Function() isCancelled,
    required ApiCancellationListenerRegistration addListener,
  }) => ApiRequestCancellation._(isCancelled, addListener);

  const ApiRequestCancellation._(this._isCancelled, this._addListener);

  final bool Function() _isCancelled;
  final ApiCancellationListenerRegistration _addListener;

  bool get isCancelled => _isCancelled();

  ApiCancellationListenerRemoval addListener(void Function() listener) => _addListener(listener);
}

/// Caller-owned cancellation lifecycle that can also enforce a whole-operation
/// deadline across multiple transport requests and waits.
final class ApiRequestCancellationController {
  ApiRequestCancellationController({ApiRequestCancellation? parent, Duration? timeout}) {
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

  bool get isCancelled => _cancelled;

  bool get timedOut => _timedOut;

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

  void dispose() {
    _deadlineTimer?.cancel();
    _deadlineTimer = null;
    _parentRemoval?.call();
    _parentRemoval = null;
    _listeners.clear();
  }
}
