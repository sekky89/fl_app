import 'dart:convert';

import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/outbox/outbox_operation.dart';
import 'package:fl_app/domain/outbox/outbox_operation_codec.dart';

final class InventorySubmissionCommandCodec implements OutboxOperationCodec<InventorySubmissionCommand> {
  const InventorySubmissionCommandCodec();

  static const _schemaVersion = 2;

  @override
  String get operationType => 'inventory.submission.v2';

  @override
  OutboxOperation encode(InventorySubmissionCommand command) => OutboxOperation(
    operationId: command.request.operationId,
    userId: command.userId,
    type: operationType,
    payloadJson: jsonEncode({
      'schemaVersion': _schemaVersion,
      'workflowId': command.workflowId,
      'actionId': command.actionId,
      'actionContractVersion': command.actionContractVersion,
      'shelfId': command.request.shelfId,
      'lines': [
        for (final line in command.request.lines)
          {'productId': line.productId, 'expectedVersion': line.expectedVersion, 'quantity': line.quantity},
      ],
    }),
    configVersion: command.configurationVersion,
    idempotencyKey: command.idempotencyKey,
    retryPolicyId: command.retryPolicyId,
    state: OutboxOperationState.pending,
    attempts: 0,
    createdAt: command.createdAt,
  );

  @override
  InventorySubmissionCommand decode(OutboxOperation operation) {
    if (operation.type != operationType) {
      throw OutboxCodecException(OutboxCodecFailure.unsupportedType, operationId: operation.operationId);
    }

    try {
      final payload = jsonDecode(operation.payloadJson) as Map<String, Object?>;
      if (payload['schemaVersion'] != _schemaVersion) {
        throw OutboxCodecException(OutboxCodecFailure.incompatibleVersion, operationId: operation.operationId);
      }
      final lines = (payload['lines'] as List<Object?>)
          .map((value) {
            final line = value as Map<String, Object?>;
            return InventorySubmissionLine(
              productId: line['productId']! as String,
              expectedVersion: line['expectedVersion']! as String,
              quantity: line['quantity']! as int,
            );
          })
          .toList(growable: false);
      return InventorySubmissionCommand(
        request: InventorySubmissionRequest(
          operationId: operation.operationId,
          shelfId: payload['shelfId']! as String,
          lines: lines,
        ),
        userId: operation.userId,
        workflowId: payload['workflowId']! as String,
        actionId: payload['actionId']! as String,
        configurationVersion: operation.configVersion,
        actionContractVersion: payload['actionContractVersion']! as String,
        idempotencyKey: operation.idempotencyKey,
        retryPolicyId: operation.retryPolicyId,
        createdAt: operation.createdAt,
      );
    } on OutboxCodecException {
      rethrow;
    } on Object {
      throw OutboxCodecException(OutboxCodecFailure.malformedPayload, operationId: operation.operationId);
    }
  }
}
