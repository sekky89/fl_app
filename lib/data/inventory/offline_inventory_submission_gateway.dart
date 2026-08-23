import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_operation_codec.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:fl_app/domain/outbox/outbox_retry_policy.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:fl_app/domain/observability/app_observability.dart';

final class InventoryRemoteSubmissionException implements Exception {
  const InventoryRemoteSubmissionException({
    required this.outcome,
    this.failureKind,
    this.code,
    this.fieldErrors = const [],
  });

  final OutboxSendOutcome outcome;
  final InventorySubmissionFailureKind? failureKind;
  final String? code;
  final List<InventorySubmissionFieldError> fieldErrors;
}

abstract interface class InventoryRemoteSubmissionService {
  Future<InventorySubmissionReceipt> submit(InventorySubmissionCommand command, {OutboxSendCancellation? cancellation});
}

final class OfflineInventorySubmissionGateway implements InventorySubmissionGateway {
  factory OfflineInventorySubmissionGateway({
    required InventoryRemoteSubmissionService remote,
    required OutboxRepository outbox,
    required OutboxOperationCodec<InventorySubmissionCommand> codec,
    required OutboxRetryPolicyRegistry retryPolicies,
    AppLogger? logger,
  }) => OfflineInventorySubmissionGateway._(remote, outbox, codec, retryPolicies, logger);

  const OfflineInventorySubmissionGateway._(this._remote, this._outbox, this._codec, this._retryPolicies, this._logger);

  final InventoryRemoteSubmissionService _remote;
  final OutboxRepository _outbox;
  final OutboxOperationCodec<InventorySubmissionCommand> _codec;
  final OutboxRetryPolicyRegistry _retryPolicies;
  final AppLogger? _logger;

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) async {
    try {
      return InventorySubmissionConfirmed(await _remote.submit(command));
    } on InventoryRemoteSubmissionException catch (error) {
      final policy = _retryPolicies.find(command.retryPolicyId);
      if (policy == null || !policy.retryableOutcomes.contains(error.outcome)) {
        throw InventorySubmissionException(
          error.failureKind ?? _mapFailure(error.outcome),
          code: error.code,
          fieldErrors: error.fieldErrors,
        );
      }
      return _enqueue(command);
    }
  }

  Future<InventorySubmissionOutcome> _enqueue(InventorySubmissionCommand command) async {
    try {
      await _outbox.enqueue(_codec.encode(command));
      _logger?.info(
        AppLogEvent.outboxEnqueueSucceeded,
        context: AppLogContext(operationId: LogOperationId(command.request.operationId)),
      );
      return InventorySubmissionQueued(operationId: command.request.operationId);
    } on OutboxEnqueueException catch (error, stackTrace) {
      _logger?.error(
        AppLogEvent.outboxEnqueueFailed,
        error,
        stackTrace,
        context: AppLogContext(
          operationId: LogOperationId(command.request.operationId),
          attributes: {'failure': error.failure.name},
        ),
      );
      throw InventorySubmissionException(switch (error.failure) {
        OutboxEnqueueFailure.capacityExceeded => InventorySubmissionFailureKind.outboxCapacityExceeded,
        _ => InventorySubmissionFailureKind.localPersistence,
      }, code: 'outbox.${error.failure.name}');
    } on Object catch (error, stackTrace) {
      _logger?.error(
        AppLogEvent.outboxEnqueueFailed,
        error,
        stackTrace,
        context: AppLogContext(operationId: LogOperationId(command.request.operationId)),
      );
      throw const InventorySubmissionException(
        InventorySubmissionFailureKind.localPersistence,
        code: 'outbox.unexpected',
      );
    }
  }

  InventorySubmissionFailureKind _mapFailure(OutboxSendOutcome outcome) => switch (outcome) {
    OutboxSendOutcome.dataConflict || OutboxSendOutcome.lockConflict => InventorySubmissionFailureKind.conflict,
    OutboxSendOutcome.permanentFailure => InventorySubmissionFailureKind.invalidRequest,
    OutboxSendOutcome.transientFailure || OutboxSendOutcome.success => InventorySubmissionFailureKind.unknown,
  };
}

/// Replays only the persisted inventory command contract and classifies errors
/// with the same transport service used by foreground submission.
final class InventorySubmissionOutboxSender implements OutboxSender {
  factory InventorySubmissionOutboxSender({
    required InventoryRemoteSubmissionService remote,
    required OutboxOperationCodec<InventorySubmissionCommand> codec,
  }) => InventorySubmissionOutboxSender._(remote, codec);

  const InventorySubmissionOutboxSender._(this._remote, this._codec);

  final InventoryRemoteSubmissionService _remote;
  final OutboxOperationCodec<InventorySubmissionCommand> _codec;

  @override
  Future<OutboxSendResult> send(operation, {OutboxSendCancellation? cancellation}) async {
    if (operation.type != _codec.operationType) {
      return const OutboxSendResult.permanentFailure(failureCode: 'outbox.unsupported_type');
    }
    try {
      await _remote.submit(_codec.decode(operation), cancellation: cancellation);
      return const OutboxSendResult.success();
    } on InventoryRemoteSubmissionException catch (error) {
      return switch (error.outcome) {
        OutboxSendOutcome.success => const OutboxSendResult.success(),
        OutboxSendOutcome.transientFailure => OutboxSendResult.transientFailure(failureCode: error.code),
        OutboxSendOutcome.lockConflict => OutboxSendResult.lockConflict(failureCode: error.code),
        OutboxSendOutcome.dataConflict => OutboxSendResult.dataConflict(failureCode: error.code),
        OutboxSendOutcome.permanentFailure => OutboxSendResult.permanentFailure(failureCode: error.code),
      };
    } on OutboxCodecException catch (error) {
      return OutboxSendResult.permanentFailure(failureCode: 'codec.${error.failure.name}');
    } on Object {
      return const OutboxSendResult.transientFailure(failureCode: 'sender.unexpected');
    }
  }
}
