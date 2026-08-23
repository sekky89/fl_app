import 'package:fl_app/domain/outbox/outbox_operation.dart';

enum OutboxSendOutcome { success, transientFailure, lockConflict, dataConflict, permanentFailure }

final class OutboxSendResult {
  const OutboxSendResult._(this.outcome, {this.failureCode});

  const OutboxSendResult.success() : this._(OutboxSendOutcome.success);

  const OutboxSendResult.transientFailure({String? failureCode})
    : this._(OutboxSendOutcome.transientFailure, failureCode: failureCode);

  const OutboxSendResult.lockConflict({String? failureCode})
    : this._(OutboxSendOutcome.lockConflict, failureCode: failureCode);

  const OutboxSendResult.dataConflict({String? failureCode})
    : this._(OutboxSendOutcome.dataConflict, failureCode: failureCode);

  const OutboxSendResult.permanentFailure({String? failureCode})
    : this._(OutboxSendOutcome.permanentFailure, failureCode: failureCode);

  final OutboxSendOutcome outcome;

  /// Stable, payload-free code suitable for diagnostics and presentation mapping.
  ///
  /// Failed operations persist this value for recovery UI. The sender's
  /// transport-specific message must therefore not be exposed through it.
  final String? failureCode;
}

abstract interface class OutboxSender {
  Future<OutboxSendResult> send(OutboxOperation operation, {OutboxSendCancellation? cancellation});
}

typedef OutboxCancellationListenerRemoval = void Function();

/// Transport-neutral signal owned by the login-session outbox coordinator.
abstract interface class OutboxSendCancellation {
  bool get isCancelled;

  OutboxCancellationListenerRemoval addListener(void Function() listener);
}

final class OutboxSendCancellationSource implements OutboxSendCancellation {
  final Set<void Function()> _listeners = {};
  bool _cancelled = false;

  @override
  bool get isCancelled => _cancelled;

  @override
  OutboxCancellationListenerRemoval addListener(void Function() listener) {
    if (_cancelled) {
      listener();
      return () {};
    }
    _listeners.add(listener);
    return () => _listeners.remove(listener);
  }

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    for (final listener in List.of(_listeners)) {
      listener();
    }
    _listeners.clear();
  }
}
