import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';

final class InventorySubmissionContext {
  const InventorySubmissionContext({
    required this.userId,
    required this.workflowId,
    required this.actionId,
    required this.configurationVersion,
    required this.actionContractVersion,
  });

  final String userId;
  final String workflowId;
  final String actionId;
  final String configurationVersion;
  final String actionContractVersion;
}

/// Application action boundary for submitting one inventory command.
///
/// The gateway performs an immediate online submission.
abstract interface class SubmitInventoryUseCase {
  const factory SubmitInventoryUseCase(InventorySubmissionGateway gateway) = _SubmitInventoryUseCase;

  Future<InventorySubmissionOutcome> execute(InventorySubmissionCommand command);
}

final class _SubmitInventoryUseCase implements SubmitInventoryUseCase {
  const _SubmitInventoryUseCase(this._gateway);

  final InventorySubmissionGateway _gateway;

  @override
  Future<InventorySubmissionOutcome> execute(InventorySubmissionCommand command) => _gateway.submit(command);
}
