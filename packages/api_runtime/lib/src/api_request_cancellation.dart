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
