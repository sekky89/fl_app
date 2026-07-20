import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/inventory/fixture_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('server validation fixture emits the normalized quantity error', () async {
    const service = FixtureInventorySubmissionService(SendOutcomeFixture.serverValidation, delay: Duration.zero);

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.outcome, 'outcome', OutboxSendOutcome.permanentFailure)
            .having((error) => error.failureKind, 'kind', InventorySubmissionFailureKind.invalidRequest)
            .having((error) => error.code, 'code', 'validation.failed')
            .having((error) => error.fieldErrors.single.fieldId, 'field', 'quantity')
            .having((error) => error.fieldErrors.single.code, 'field code', 'quantity.out_of_range'),
      ),
    );
  });
}

InventorySubmissionCommand _command() => InventorySubmissionCommand(
  request: InventorySubmissionRequest(
    operationId: '10000000-0000-4000-8000-000000000001',
    shelfId: 'shelf-1',
    lines: [const InventorySubmissionLine(productId: 'product-1', expectedVersion: 'v1', quantity: 1000)],
  ),
  userId: 'user-1',
  workflowId: 'inventory',
  actionId: 'confirm',
  configurationVersion: 'config-1',
  actionContractVersion: 'inventory-v1',
  idempotencyKey: '01901901-9019-7019-8019-019019019019',
  retryPolicyId: 'standard',
  createdAt: DateTime.utc(2026, 7, 20),
);
