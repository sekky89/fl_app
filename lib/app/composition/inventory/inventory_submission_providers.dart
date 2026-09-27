import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';
import 'package:fl_app/usecase/inventory/use_cases/submit_inventory_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_submission_providers.g.dart';

@Riverpod(keepAlive: true)
InventorySubmissionContext configuredInventorySubmissionContext(Ref ref) {
  final configuration = ref.watch(sessionControllerProvider.select((state) => state.configuration));
  if (configuration == null) {
    throw StateError('Inventory submission requires an active session configuration.');
  }
  final workflow = configuration.workflows.singleWhere(
    (candidate) => candidate.workflowId == 'inventory',
  );
  if (workflow.actions.isEmpty) {
    throw StateError('Inventory workflow has no configured action.');
  }
  return InventorySubmissionContext(
    userId: configuration.currentUser.userId,
    workflowId: workflow.workflowId,
    actionId: workflow.actions.first.actionId,
    configurationVersion: configuration.configurationVersion,
    actionContractVersion: 'inventory-submission-v2',
  );
}

@Riverpod(keepAlive: true)
SubmitInventoryUseCase inventorySubmissionUseCase(Ref ref) => SubmitInventoryUseCase(
  OnlineInventorySubmissionGateway(ref.watch(inventoryRemoteSubmissionServiceProvider)),
);

@riverpod
SubmitInventoryUseCase submitInventoryUseCase(Ref ref) => ref.watch(inventorySubmissionUseCaseProvider);

@riverpod
InventorySubmissionContext inventorySubmissionContext(Ref ref) =>
    ref.watch(configuredInventorySubmissionContextProvider);
