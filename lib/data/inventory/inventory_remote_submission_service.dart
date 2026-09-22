import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';

enum InventorySubmissionDisposition {
  transientFailure,
  lockConflict,
  dataConflict,
  permanentFailure,
}

abstract interface class InventorySubmissionCancellation {
  bool get isCancelled;

  void Function() addListener(void Function() listener);
}

final class InventoryRemoteSubmissionException implements Exception {
  const InventoryRemoteSubmissionException({
    required this.disposition,
    this.failureKind,
    this.code,
    this.fieldErrors = const [],
  });

  final InventorySubmissionDisposition disposition;
  final InventorySubmissionFailureKind? failureKind;
  final String? code;
  final List<InventorySubmissionFieldError> fieldErrors;
}

abstract interface class InventoryRemoteSubmissionService {
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    InventorySubmissionCancellation? cancellation,
  });
}

final class OnlineInventorySubmissionGateway implements InventorySubmissionGateway {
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
    InventorySubmissionDisposition.lockConflict || InventorySubmissionDisposition.dataConflict =>
      InventorySubmissionFailureKind.conflict,
    InventorySubmissionDisposition.transientFailure => InventorySubmissionFailureKind.unknown,
    InventorySubmissionDisposition.permanentFailure => InventorySubmissionFailureKind.invalidRequest,
  };
}
