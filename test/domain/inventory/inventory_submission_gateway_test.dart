import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('command keeps metadata required for an immediate idempotent send', () {
    final command = _command();

    expect(command.userId, 'user-1');
    expect(command.workflowId, 'workflow-1');
    expect(command.actionId, 'submit');
    expect(command.configurationVersion, 'configuration-v1');
    expect(command.actionContractVersion, 'action-v1');
    expect(command.idempotencyKey, 'submission-1');
  });

  test('command compares by value and keeps required metadata valid on copy', () {
    expect(_command(), _command());
    expect(
      () => _command().copyWith(userId: ''),
      throwsA(isA<ArgumentError>().having((error) => error.name, 'name', 'userId')),
    );
  });

  test('field errors snapshot parameters and compare by value', () {
    final parameters = {'minimum': '1'};
    final error = InventorySubmissionFieldError(
      fieldId: 'quantity',
      code: 'quantity.out_of_range',
      parameters: parameters,
    );
    parameters['minimum'] = '2';

    expect(error.parameters, {'minimum': '1'});
    expect(() => error.parameters['minimum'] = '3', throwsUnsupportedError);
    expect(
      error,
      InventorySubmissionFieldError(fieldId: 'quantity', code: 'quantity.out_of_range', parameters: {'minimum': '1'}),
    );
  });

  test('confirmed outcomes compare by receipt value', () {
    expect(
      const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'submission-1')),
      const InventorySubmissionConfirmed(InventorySubmissionReceipt(submissionId: 'submission-1')),
    );
  });

  test('online gateway returns a confirmed receipt', () async {
    const receipt = InventorySubmissionReceipt(submissionId: 'operation-1');
    const gateway = OnlineInventorySubmissionGateway(_Remote(receipt: receipt));

    final outcome = await gateway.submit(_command());

    expect(outcome, isA<InventorySubmissionConfirmed>());
    expect((outcome as InventorySubmissionConfirmed).receipt, same(receipt));
  });

  test('online gateway maps remote failures to the domain error', () async {
    const gateway = OnlineInventorySubmissionGateway(
      _Remote(
        error: InventoryRemoteSubmissionException(
          disposition: InventorySubmissionDisposition.transientFailure,
          failureKind: InventorySubmissionFailureKind.serviceUnavailable,
          code: 'service.unavailable',
        ),
      ),
    );

    await expectLater(
      gateway.submit(_command()),
      throwsA(
        isA<InventorySubmissionException>()
            .having((error) => error.kind, 'kind', InventorySubmissionFailureKind.serviceUnavailable)
            .having((error) => error.code, 'code', 'service.unavailable'),
      ),
    );
  });
}

InventorySubmissionCommand _command() => InventorySubmissionCommand(
  request: InventorySubmissionRequest(
    operationId: 'operation-1',
    shelfId: 'shelf-1',
    lines: [const InventorySubmissionLine(productId: 'item-1', expectedVersion: 'v1', quantity: 1)],
  ),
  userId: 'user-1',
  workflowId: 'workflow-1',
  actionId: 'submit',
  configurationVersion: 'configuration-v1',
  actionContractVersion: 'action-v1',
  idempotencyKey: 'submission-1',
  createdAt: DateTime.utc(2026),
);

final class _Remote implements InventoryRemoteSubmissionService {
  const _Remote({this.receipt, this.error});

  final InventorySubmissionReceipt? receipt;
  final InventoryRemoteSubmissionException? error;

  @override
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    InventorySubmissionCancellation? cancellation,
  }) async {
    if (error case final error?) throw error;
    return receipt!;
  }
}
