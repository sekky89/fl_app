import 'package:fl_app/domain/inventory/inventory_models.dart';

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
  cancelled,
  timeout,
  connection,
  rateLimited,
  serviceUnavailable,
  incompatibleContract,
  outboxCapacityExceeded,
  localPersistence,
  unknown,
}

/// Server-side field validation normalized independently of generated API types.
final class InventorySubmissionFieldError {
  InventorySubmissionFieldError({
    this.targetItemId,
    required this.fieldId,
    required this.code,
    Map<String, String> parameters = const {},
  }) : parameters = Map.unmodifiable(parameters);

  /// Target line when the server can attribute the validation failure precisely.
  /// Null represents a request-wide field failure.
  final String? targetItemId;
  final String fieldId;
  final String code;
  final Map<String, String> parameters;
}

final class InventorySubmissionException implements Exception {
  const InventorySubmissionException(this.kind, {this.code, this.fieldErrors = const []});

  final InventorySubmissionFailureKind kind;
  final String? code;
  final List<InventorySubmissionFieldError> fieldErrors;
}

/// Repository boundary deciding between immediate execution and durable queueing.
abstract interface class InventorySubmissionGateway {
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command);
}
