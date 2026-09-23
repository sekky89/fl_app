import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_inventory_use_case.freezed.dart';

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
