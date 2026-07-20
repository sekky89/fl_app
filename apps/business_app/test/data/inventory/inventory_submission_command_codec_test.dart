import 'dart:convert';

import 'package:fl_app/data/inventory/inventory_submission_command_codec.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_operation_codec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const codec = InventorySubmissionCommandCodec();

  test('round-trips the minimal command while retaining replay metadata', () {
    final command = _command();

    final operation = codec.encode(command);
    final decoded = codec.decode(operation);

    expect(operation.operationId, command.request.operationId);
    expect(operation.idempotencyKey, command.idempotencyKey);
    expect(operation.configVersion, command.configurationVersion);
    expect(operation.retryPolicyId, command.retryPolicyId);
    expect(decoded.workflowId, command.workflowId);
    expect(decoded.actionId, command.actionId);
    expect(decoded.actionContractVersion, command.actionContractVersion);
    expect(decoded.request.shelfId, command.request.shelfId);
    expect(decoded.request.lines.map((line) => (line.productId, line.expectedVersion, line.quantity)), [
      ('product-1', 'v1', 3),
    ]);
  });

  test('rejects an incompatible payload schema', () {
    final encoded = codec.encode(_command());
    final payload = jsonDecode(encoded.payloadJson) as Map<String, Object?>..['schemaVersion'] = 99;
    final incompatible = _copy(encoded, payloadJson: jsonEncode(payload));

    expect(
      () => codec.decode(incompatible),
      throwsA(
        isA<OutboxCodecException>().having((error) => error.failure, 'failure', OutboxCodecFailure.incompatibleVersion),
      ),
    );
  });
}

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
  idempotencyKey: 'key-1',
  retryPolicyId: 'standard',
  createdAt: DateTime.utc(2026, 7, 20),
);

OutboxOperation _copy(OutboxOperation source, {required String payloadJson}) => OutboxOperation(
  operationId: source.operationId,
  userId: source.userId,
  type: source.type,
  payloadJson: payloadJson,
  configVersion: source.configVersion,
  idempotencyKey: source.idempotencyKey,
  retryPolicyId: source.retryPolicyId,
  state: source.state,
  attempts: source.attempts,
  createdAt: source.createdAt,
);
