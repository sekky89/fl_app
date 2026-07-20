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
  Future<OutboxSendResult> send(OutboxOperation operation);
}
