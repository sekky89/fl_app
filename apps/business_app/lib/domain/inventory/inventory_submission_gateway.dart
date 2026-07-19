import 'inventory_models.dart';

/// Stable business command shared by immediate API execution and outbox replay.
final class InventorySubmissionCommand {
  InventorySubmissionCommand({
    required this.request,
    required this.userId,
    required this.workflowId,
    required this.actionId,
    required this.configurationVersion,
    required this.actionContractVersion,
    required this.idempotencyKey,
    required this.retryPolicyId,
    required this.createdAt,
  }) {
    _requireValue(userId, 'userId');
    _requireValue(workflowId, 'workflowId');
    _requireValue(actionId, 'actionId');
    _requireValue(configurationVersion, 'configurationVersion');
    _requireValue(actionContractVersion, 'actionContractVersion');
    _requireValue(idempotencyKey, 'idempotencyKey');
    _requireValue(retryPolicyId, 'retryPolicyId');
  }

  final InventorySubmissionRequest request;
  final String userId;
  final String workflowId;
  final String actionId;
  final String configurationVersion;
  final String actionContractVersion;
  final String idempotencyKey;
  final String retryPolicyId;
  final DateTime createdAt;

  static void _requireValue(String value, String name) {
    if (value.isEmpty) throw ArgumentError.value(value, name, 'must not be empty');
  }
}

sealed class InventorySubmissionOutcome {
  const InventorySubmissionOutcome();
}

/// Server confirmation was obtained during the foreground request.
final class InventorySubmissionConfirmed extends InventorySubmissionOutcome {
  const InventorySubmissionConfirmed(this.receipt);

  final InventorySubmissionReceipt receipt;
}

/// The exact command was durably accepted by the local outbox.
final class InventorySubmissionQueued extends InventorySubmissionOutcome {
  const InventorySubmissionQueued({required this.operationId});

  final String operationId;
}

enum InventorySubmissionFailureKind {
  invalidRequest,
  unauthorized,
  forbidden,
  conflict,
  incompatibleContract,
  outboxCapacityExceeded,
  localPersistence,
  unknown,
}

final class InventorySubmissionException implements Exception {
  const InventorySubmissionException(this.kind, {this.code});

  final InventorySubmissionFailureKind kind;
  final String? code;
}

/// Repository boundary deciding between immediate execution and durable queueing.
abstract interface class InventorySubmissionGateway {
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command);
}
