import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_submission_gateway.freezed.dart';

/// Login-session values required when a flow creates a submission command.
@freezed
abstract class InventorySubmissionContext with _$InventorySubmissionContext {
  /// Captures session and action versions needed when building a command.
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
  /// Captures a command and rejects empty identity, version, or idempotency values.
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

  static void _requireValue(String value, String name) {
    if (value.isEmpty) throw ArgumentError.value(value, name, 'must not be empty');
  }
}

/// Typed result of a foreground inventory submission.
sealed class InventorySubmissionOutcome {
  const InventorySubmissionOutcome();
}

/// Server confirmation was obtained during the foreground request.
@freezed
abstract class InventorySubmissionConfirmed extends InventorySubmissionOutcome with _$InventorySubmissionConfirmed {
  /// Wraps the receipt obtained from the foreground request.
  const factory InventorySubmissionConfirmed(InventorySubmissionReceipt receipt) = _InventorySubmissionConfirmed;
  const InventorySubmissionConfirmed._() : super();
}

/// Normalized submission failures exposed to the inventory flow.
enum InventorySubmissionFailureKind {
  /// The server rejected the submission request.
  invalidRequest,

  /// The submission requires valid authentication.
  unauthorized,

  /// The authenticated user lacks permission for this operation.
  forbidden,

  /// The operation conflicts with current server state.
  conflict,

  /// The idempotency window closed before the prior outcome could be resolved.
  expiredOperation,

  /// The operation was cancelled before completion.
  cancelled,

  /// The operation exceeded its deadline.
  timeout,

  /// A connection to the remote service could not be completed.
  connection,

  /// The server temporarily limited request frequency.
  rateLimited,

  /// The remote service is temporarily unavailable.
  serviceUnavailable,

  /// The response or request cannot satisfy the expected submission contract.
  incompatibleContract,

  /// The failure could not be classified more precisely.
  unknown,
}

/// Server-side field validation normalized independently of generated API types.
@freezed
abstract class InventorySubmissionFieldError with _$InventorySubmissionFieldError {
  /// Captures server validation details and freezes interpolation parameters.
  factory InventorySubmissionFieldError({
    required String fieldId,
    required String code,
    String? targetItemId,
    @Default({}) Map<String, String> parameters,
  }) = _InventorySubmissionFieldError;
  InventorySubmissionFieldError._({required Map<String, String> parameters})
    : parameters = Map.unmodifiable(parameters);

  /// Unmodifiable interpolation values accompanying the server error code.
  final Map<String, String> parameters;
}

/// Submission failure carrying optional server field validation details.
final class InventorySubmissionException implements Exception {
  /// Captures the typed failure and its available diagnostic details.
  const InventorySubmissionException(this.kind, {this.code, this.fieldErrors = const []});

  /// Typed failure category consumed by the owning application state.
  final InventorySubmissionFailureKind kind;

  /// Optional stable adapter or server failure code.
  final String? code;

  /// Server validation details associated with the failed submission.
  final List<InventorySubmissionFieldError> fieldErrors;
}

/// Repository boundary for immediate foreground inventory submission.
abstract interface class InventorySubmissionGateway {
  /// Submits one logical command and returns its server-confirmed result.
  Future<InventorySubmissionOutcome> submit(InventorySubmissionCommand command);
}
