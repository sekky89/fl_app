import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('command keeps the metadata required by immediate send and replay', () {
    final createdAt = DateTime.utc(2026, 7, 20);
    final command = InventorySubmissionCommand(
      request: InventorySubmissionRequest(
        operationId: 'operation-1',
        shelfId: 'shelf-1',
        lines: [const InventorySubmissionLine(productId: 'product-1', expectedVersion: 'v1', quantity: 3)],
      ),
      userId: 'user-1',
      workflowId: 'inventory',
      actionId: 'submit-count',
      configurationVersion: 'config-1',
      actionContractVersion: 'inventory-submit-v1',
      idempotencyKey: 'idempotency-1',
      retryPolicyId: 'standard',
      createdAt: createdAt,
    );

    expect(command.request.operationId, 'operation-1');
    expect(command.configurationVersion, 'config-1');
    expect(command.actionContractVersion, 'inventory-submit-v1');
    expect(command.idempotencyKey, 'idempotency-1');
    expect(command.retryPolicyId, 'standard');
    expect(command.createdAt, createdAt);
  });

  test('command rejects missing stable routing and replay metadata', () {
    expect(
      () => InventorySubmissionCommand(
        request: InventorySubmissionRequest(operationId: 'operation-1', shelfId: 'shelf-1', lines: const []),
        userId: 'user-1',
        workflowId: 'inventory',
        actionId: '',
        configurationVersion: 'config-1',
        actionContractVersion: 'v1',
        idempotencyKey: 'key-1',
        retryPolicyId: 'standard',
        createdAt: DateTime.utc(2026),
      ),
      throwsArgumentError,
    );
  });

  test('server confirmation and durable queueing are distinct outcomes', () {
    const confirmed = InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'receipt-1'));
    const queued = InventorySubmissionQueued(operationId: 'operation-1');

    expect(confirmed, isA<InventorySubmissionConfirmed>());
    expect(queued, isA<InventorySubmissionQueued>());
  });
}
