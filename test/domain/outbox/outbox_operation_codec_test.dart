import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_operation_codec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('codec contract preserves replay identity and rejects another operation type', () {
    const codec = _StringCommandCodec();
    final operation = codec.encode('payload');

    expect(operation.type, codec.operationType);
    expect(operation.operationId, 'operation-1');
    expect(operation.idempotencyKey, 'idempotency-1');
    expect(codec.decode(operation), 'payload');
    expect(
      () => codec.decode(
        OutboxOperation(
          operationId: operation.operationId,
          userId: operation.userId,
          type: 'another-type',
          payloadJson: operation.payloadJson,
          configVersion: operation.configVersion,
          idempotencyKey: operation.idempotencyKey,
          retryPolicyId: operation.retryPolicyId,
          state: operation.state,
          attempts: operation.attempts,
          createdAt: operation.createdAt,
        ),
      ),
      throwsA(isA<OutboxCodecException>()),
    );
  });
}

final class _StringCommandCodec implements OutboxOperationCodec<String> {
  const _StringCommandCodec();

  @override
  String get operationType => 'test-command-v1';

  @override
  OutboxOperation encode(String command) => OutboxOperation(
    operationId: 'operation-1',
    userId: 'user-1',
    type: operationType,
    payloadJson: command,
    configVersion: 'config-1',
    idempotencyKey: 'idempotency-1',
    retryPolicyId: 'standard',
    state: OutboxOperationState.pending,
    attempts: 0,
    createdAt: DateTime.utc(2026),
  );

  @override
  String decode(OutboxOperation operation) {
    if (operation.type != operationType) {
      throw OutboxCodecException(OutboxCodecFailure.unsupportedType, operationId: operation.operationId);
    }
    return operation.payloadJson;
  }
}
