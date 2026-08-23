import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/domain/observability/development_trace.dart';

part 'submit_inventory_use_case.g.dart';

final class InventorySubmissionContext {
  const InventorySubmissionContext({
    required this.userId,
    required this.workflowId,
    required this.actionId,
    required this.configurationVersion,
    required this.actionContractVersion,
    required this.retryPolicyId,
  });

  final String userId;
  final String workflowId;
  final String actionId;
  final String configurationVersion;
  final String actionContractVersion;
  final String retryPolicyId;
}

/// Application action boundary for submitting one inventory command.
///
/// The gateway decides whether the command is confirmed online or durably
/// queued. Presentation state only depends on this action contract.
@DevelopmentTrace()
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
