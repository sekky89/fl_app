import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';

final class FixtureInventorySubmissionService implements InventoryRemoteSubmissionService {
  const FixtureInventorySubmissionService(this.outcome, {this.delay = const Duration(milliseconds: 250)});

  final SendOutcomeFixture outcome;
  final Duration delay;

  @override
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    OutboxSendCancellation? cancellation,
  }) async {
    await Future<void>.delayed(delay);
    switch (outcome) {
      case SendOutcomeFixture.onlineSuccess:
        return InventorySubmissionReceipt(submissionId: 'fixture-${command.request.operationId}');
      case SendOutcomeFixture.offline:
        throw const InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.transientFailure,
          code: 'fixture.offline',
        );
      case SendOutcomeFixture.transientFailure:
        throw const InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.transientFailure,
          code: 'fixture.transient',
        );
      case SendOutcomeFixture.pessimisticLockConflict:
        throw const InventoryRemoteSubmissionException(outcome: OutboxSendOutcome.lockConflict, code: 'fixture.lock');
      case SendOutcomeFixture.dataConflict:
        throw const InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.dataConflict,
          failureKind: InventorySubmissionFailureKind.conflict,
          code: 'fixture.conflict',
        );
      case SendOutcomeFixture.serverValidation:
        throw InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.permanentFailure,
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
