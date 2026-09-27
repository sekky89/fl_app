import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
enum FixtureSubmissionOutcome { success, offline, transientFailure, pessimisticLockConflict, dataConflict, serverValidation }

final class FixtureInventorySubmissionService implements InventoryRemoteSubmissionService {
  const FixtureInventorySubmissionService(this.outcome, {this.delay = const Duration(milliseconds: 250)});

  final FixtureSubmissionOutcome outcome;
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
        throw const InventoryRemoteSubmissionException(disposition: InventorySubmissionDisposition.lockConflict, code: 'fixture.lock');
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
