import 'package:fl_app/data/inventory/inventory_submission_command_codec.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/data/outbox/in_memory_outbox_repository.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_retry_policy.dart';
import 'package:fl_app/domain/outbox/outbox_repository.dart';
import 'package:fl_app/domain/outbox/outbox_sender.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late InMemoryOutboxStorage storage;
  late InMemoryOutboxRepository outbox;

  setUp(() {
    storage = InMemoryOutboxStorage();
    outbox = InMemoryOutboxRepository(storage);
  });
  tearDown(() => storage.dispose());

  test('returns server confirmation without writing to the outbox', () async {
    final gateway = _gateway(outbox, _Remote.success('receipt-1'));

    final outcome = await gateway.submit(_command());

    expect(outcome, isA<InventorySubmissionConfirmed>());
    expect((outcome as InventorySubmissionConfirmed).receipt.submissionId, 'receipt-1');
    expect(await outbox.countForUser('user-1'), 0);
  });

  test('durably queues the exact operation after a transient failure', () async {
    final gateway = _gateway(
      outbox,
      _Remote.failure(const InventoryRemoteSubmissionException(outcome: OutboxSendOutcome.transientFailure)),
    );

    final outcome = await gateway.submit(_command());
    final queued = await outbox.loadPending(userId: 'user-1');

    expect(outcome, isA<InventorySubmissionQueued>());
    expect(queued, hasLength(1));
    expect(queued.single.operationId, 'operation-1');
    expect(queued.single.idempotencyKey, 'idempotency-1');
    expect(const InventorySubmissionCommandCodec().decode(queued.single).request.shelfId, 'shelf-1');
  });

  test('does not queue a permanent business conflict', () async {
    final gateway = _gateway(
      outbox,
      _Remote.failure(
        const InventoryRemoteSubmissionException(
          outcome: OutboxSendOutcome.dataConflict,
          failureKind: InventorySubmissionFailureKind.conflict,
          code: 'conflict',
        ),
      ),
    );

    await expectLater(
      gateway.submit(_command()),
      throwsA(
        isA<InventorySubmissionException>().having(
          (error) => error.kind,
          'kind',
          InventorySubmissionFailureKind.conflict,
        ),
      ),
    );
    expect(await outbox.countForUser('user-1'), 0);
  });

  test('preserves normalized field errors at the gateway boundary', () async {
    final gateway = _gateway(
      outbox,
      _Remote.failure(
        InventoryRemoteSubmissionException(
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
        ),
      ),
    );

    await expectLater(
      gateway.submit(_command()),
      throwsA(
        isA<InventorySubmissionException>()
            .having((error) => error.code, 'code', 'validation.failed')
            .having((error) => error.fieldErrors.single.fieldId, 'field', 'quantity'),
      ),
    );
    expect(await outbox.countForUser('user-1'), 0);
  });

  test('maps a queue capacity failure to a typed submission failure', () async {
    final gateway = OfflineInventorySubmissionGateway(
      remote: _Remote.failure(const InventoryRemoteSubmissionException(outcome: OutboxSendOutcome.transientFailure)),
      outbox: _RejectingOutbox(),
      codec: const InventorySubmissionCommandCodec(),
      retryPolicies: _policies(),
    );

    await expectLater(
      gateway.submit(_command()),
      throwsA(
        isA<InventorySubmissionException>().having(
          (error) => error.kind,
          'kind',
          InventorySubmissionFailureKind.outboxCapacityExceeded,
        ),
      ),
    );
  });

  test('replay decodes the same command and keeps its idempotency key', () async {
    final remote = _Remote.success('receipt-1');
    final sender = InventorySubmissionOutboxSender(remote: remote, codec: const InventorySubmissionCommandCodec());

    expect(
      (await sender.send(const InventorySubmissionCommandCodec().encode(_command()))).outcome,
      OutboxSendOutcome.success,
    );
    expect(remote.commands.single.idempotencyKey, 'idempotency-1');
    expect(remote.commands.single.request.operationId, 'operation-1');
  });
}

OfflineInventorySubmissionGateway _gateway(InMemoryOutboxRepository outbox, InventoryRemoteSubmissionService remote) =>
    OfflineInventorySubmissionGateway(
      remote: remote,
      outbox: outbox,
      codec: const InventorySubmissionCommandCodec(),
      retryPolicies: _policies(),
    );

FixedOutboxRetryPolicyRegistry _policies() =>
    FixedOutboxRetryPolicyRegistry([OutboxRetryPolicy(id: 'standard', maxAttempts: 3, initialBackoff: Duration.zero)]);

InventorySubmissionCommand _command() => InventorySubmissionCommand(
  request: InventorySubmissionRequest(
    operationId: 'operation-1',
    shelfId: 'shelf-1',
    lines: [const InventorySubmissionLine(productId: 'product-1', expectedVersion: 'v1', quantity: 3)],
  ),
  userId: 'user-1',
  workflowId: 'inventory',
  actionId: 'submit',
  configurationVersion: 'config-1',
  actionContractVersion: 'inventory-v1',
  idempotencyKey: 'idempotency-1',
  retryPolicyId: 'standard',
  createdAt: DateTime.utc(2026, 7, 20),
);

final class _Remote implements InventoryRemoteSubmissionService {
  _Remote.success(this.receipt) : failure = null;
  _Remote.failure(this.failure) : receipt = null;

  final String? receipt;
  final InventoryRemoteSubmissionException? failure;
  final commands = <InventorySubmissionCommand>[];

  @override
  Future<InventorySubmissionReceipt> submit(
    InventorySubmissionCommand command, {
    OutboxSendCancellation? cancellation,
  }) async {
    commands.add(command);
    if (failure case final failure?) throw failure;
    return InventorySubmissionReceipt(submissionId: receipt!);
  }
}

final class _RejectingOutbox implements OutboxRepository {
  @override
  Future<void> enqueue(operation) => throw const OutboxEnqueueException(OutboxEnqueueFailure.capacityExceeded);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
