import 'package:fl_app/domain/inventory/inventory_models.dart';

/// Stable business command used for an immediate API submission.
final class InventorySubmissionCommand {
  InventorySubmissionCommand({
    required this.request,
    required this.userId,
    required this.workflowId,
    required this.actionId,
    required this.configurationVersion,
    required this.actionContractVersion,
    required this.idempotencyKey,
    required this.createdAt,
  }) {
    _requireValue(userId, 'userId');
    _requireValue(workflowId, 'workflowId');
    _requireValue(actionId, 'actionId');
    _requireValue(configurationVersion, 'configurationVersion');
    _requireValue(actionContractVersion, 'actionContractVersion');
    _requireValue(idempotencyKey, 'idempotencyKey');
  }

  final InventorySubmissionRequest request;
  final String userId;
  final String workflowId;
  final String actionId;
  final String configurationVersion;
  final String actionContractVersion;
  final String idempotencyKey;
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
