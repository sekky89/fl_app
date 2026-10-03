import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';

/// Deterministic server outcomes available to development submission fixtures.
enum FixtureSubmissionOutcome {
  /// The fixture returns a successful server receipt.
  success,

  /// The fixture reports an unavailable network connection.
  offline,

  /// A temporary failure prevented remote completion.
  transientFailure,

  /// The fixture reports a server-side lock conflict.
  pessimisticLockConflict,

  /// The update conflicts with current server data.
  dataConflict,

  /// The fixture returns server-side field validation errors.
  serverValidation,
}

/// Submission fixture that produces the selected server outcome after a delay.
final class FixtureInventorySubmissionService implements InventoryRemoteSubmissionService {
  /// Selects a deterministic remote result and simulated submission latency.
  const FixtureInventorySubmissionService(this.outcome, {this.delay = const Duration(milliseconds: 250)});

  /// Remote result produced by every call to this submission fixture.
  final FixtureSubmissionOutcome outcome;

  /// Simulated latency before a fixture operation resolves.
  final Duration delay;

  @override
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    InventorySubmissionCancellation? cancellation,
  }) async {
    await Future<void>.delayed(delay);
    switch (outcome) {
      case FixtureSubmissionOutcome.success:
        return InventorySubmissionReceipt(submissionId: 'fixture-${command.request.operationId}');
      case FixtureSubmissionOutcome.offline:
        throw const InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.transientFailure,
          code: 'fixture.offline',
        );
      case FixtureSubmissionOutcome.transientFailure:
        throw const InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.transientFailure,
          code: 'fixture.transient',
        );
      case FixtureSubmissionOutcome.pessimisticLockConflict:
        throw const InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.lockConflict,
          code: 'fixture.lock',
        );
      case FixtureSubmissionOutcome.dataConflict:
        throw const InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.dataConflict,
          failureKind: InventorySubmissionFailureKind.conflict,
          code: 'fixture.conflict',
        );
      case FixtureSubmissionOutcome.serverValidation:
        throw InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.permanentFailure,
          failureKind: InventorySubmissionFailureKind.invalidRequest,
          code: 'validation.failed',
          fieldErrors: [
            InventorySubmissionFieldError(
              fieldId: 'quantity',
              code: 'quantity.out_of_range',
              parameters: {'maximum': '999'},
            ),
          ],
        );
    }
  }
}
