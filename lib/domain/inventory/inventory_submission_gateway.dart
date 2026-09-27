import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_submission_gateway.freezed.dart';

/// Login-session values required when a flow creates a submission command.
@freezed
abstract class InventorySubmissionContext with _$InventorySubmissionContext {
  const factory InventorySubmissionContext({
    required String userId,
    required String workflowId,
    required String actionId,
    required String configurationVersion,
    required String actionContractVersion,
  }) = _InventorySubmissionContext;
}

/// Stable business command used for an immediate API submission.
@freezed
abstract class InventorySubmissionCommand with _$InventorySubmissionCommand {
  InventorySubmissionCommand._({
    required String userId,
    required String workflowId,
    required String actionId,
    required String configurationVersion,
    required String actionContractVersion,
    required String idempotencyKey,
  }) {
    _requireValue(userId, 'userId');
    _requireValue(workflowId, 'workflowId');
    _requireValue(actionId, 'actionId');
    _requireValue(configurationVersion, 'configurationVersion');
    _requireValue(actionContractVersion, 'actionContractVersion');
    _requireValue(idempotencyKey, 'idempotencyKey');
  }

  factory InventorySubmissionCommand({
    required InventorySubmissionRequest request,
    required String userId,
    required String workflowId,
    required String actionId,
    required String configurationVersion,
    required String actionContractVersion,
    required String idempotencyKey,
    required DateTime createdAt,
  }) = _InventorySubmissionCommand;

  static void _requireValue(String value, String name) {
    if (value.isEmpty) throw ArgumentError.value(value, name, 'must not be empty');
  }
}

sealed class InventorySubmissionOutcome {
  const InventorySubmissionOutcome();
}

/// Server confirmation was obtained during the foreground request.
@freezed
abstract class InventorySubmissionConfirmed extends InventorySubmissionOutcome with _$InventorySubmissionConfirmed {
  const InventorySubmissionConfirmed._() : super();

  const factory InventorySubmissionConfirmed(InventorySubmissionReceipt receipt) = _InventorySubmissionConfirmed;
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
@freezed
abstract class InventorySubmissionFieldError with _$InventorySubmissionFieldError {
  InventorySubmissionFieldError._({required Map<String, String> parameters})
    : parameters = Map.unmodifiable(parameters);

  factory InventorySubmissionFieldError({
    String? targetItemId,
    required String fieldId,
    required String code,
    @Default({}) Map<String, String> parameters,
  }) = _InventorySubmissionFieldError;

  /// Target line when the server can attribute the validation failure precisely.
  /// Null represents a request-wide field failure.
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
