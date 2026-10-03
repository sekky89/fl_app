import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';

/// Remote failure category used when normalizing a submission failure.
enum InventorySubmissionDisposition {
  /// A temporary failure prevented remote completion.
  transientFailure,

  /// A server-side lock prevents the update.
  lockConflict,

  /// The update conflicts with current server data.
  dataConflict,

  /// The current request cannot succeed without a change.
  permanentFailure,
}

/// Caller-owned cancellation lifecycle for a remote submission.
abstract interface class InventorySubmissionCancellation {
  /// Whether the caller has already cancelled this operation.
  bool get isCancelled;

  /// Registers a cancellation callback and returns its removal function.
  void Function() addListener(void Function() listener);
}

/// Remote submission failure before conversion to the domain contract.
final class InventoryRemoteSubmissionException implements Exception {
  /// Captures the typed failure and its available diagnostic details.
  const InventoryRemoteSubmissionException({
    required this.disposition,
    this.failureKind,
    this.code,
    this.fieldErrors = const [],
  });

  /// Remote failure classification used by the gateway.
  final InventorySubmissionDisposition disposition;

  /// Optional precise domain failure overriding the disposition fallback.
  final InventorySubmissionFailureKind? failureKind;

  /// Optional stable adapter or server failure code.
  final String? code;

  /// Server validation details associated with the failed submission.
  final List<InventorySubmissionFieldError> fieldErrors;
}

/// External-I/O boundary for submitting one inventory command.
abstract interface class InventoryRemoteSubmissionService {
  /// Submits one logical command and returns its server-confirmed result.
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    InventorySubmissionCancellation? cancellation,
  });
}

/// Submits immediately and converts remote failures to domain failures.
final class OnlineInventorySubmissionGateway implements InventorySubmissionGateway {
  /// Composes immediate execution through the supplied remote boundary.
  const OnlineInventorySubmissionGateway(this._remote);

  final InventoryRemoteSubmissionService _remote;

  @override
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command) async {
    try {
      return InventorySubmissionConfirmed(await _remote.submit(command));
    } on InventoryRemoteSubmissionException catch (error) {
      throw InventorySubmissionException(
        error.failureKind ?? _failureKind(error.disposition),
        code: error.code,
        fieldErrors: error.fieldErrors,
      );
    }
  }
}

InventorySubmissionFailureKind _failureKind(InventorySubmissionDisposition disposition) {
  return switch (disposition) {
    InventorySubmissionDisposition.lockConflict ||
    InventorySubmissionDisposition.dataConflict => InventorySubmissionFailureKind.conflict,
    InventorySubmissionDisposition.transientFailure => InventorySubmissionFailureKind.unknown,
    InventorySubmissionDisposition.permanentFailure => InventorySubmissionFailureKind.invalidRequest,
  };
}
