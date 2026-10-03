import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/fixture_inventory_submission_service.dart';
import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('server validation fixture emits normalized quantity error', () async {
    const service = FixtureInventorySubmissionService(FixtureSubmissionOutcome.serverValidation, delay: Duration.zero);

    await expectLater(
      service.submit(_command()),
      throwsA(
        isA<InventoryRemoteSubmissionException>()
            .having((error) => error.disposition, 'disposition', InventorySubmissionDisposition.permanentFailure)
            .having((error) => error.failureKind, 'failure kind', InventorySubmissionFailureKind.invalidRequest)
            .having((error) => error.fieldErrors.single.fieldId, 'field id', 'quantity'),
      ),
    );
  });
}

InventorySubmissionCommand _command() => InventorySubmissionCommand(
  request: InventorySubmissionRequest(
    operationId: 'operation-1',
    shelfId: 'shelf-1',
    lines: [const InventorySubmissionLine(productId: 'product-1', expectedVersion: 'v1', quantity: 1)],
  ),
  userId: 'user-1',
  workflowId: 'inventory',
  actionId: 'confirm',
  configurationVersion: 'config-1',
  actionContractVersion: 'inventory-v1',
  idempotencyKey: '01901901-9019-7019-8019-019019019019',
  createdAt: DateTime.utc(2026),
);
