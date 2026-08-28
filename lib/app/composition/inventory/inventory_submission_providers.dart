import 'package:fl_app/app/composition/outbox/outbox_composition_providers.dart';
import 'package:fl_app/usecase/inventory/use_cases/submit_inventory_use_case.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/data/inventory/inventory_submission_command_codec.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_submission_providers.g.dart';

@Riverpod(keepAlive: true)
InventorySubmissionContext configuredInventorySubmissionContext(Ref ref) {
  final configuration = ref.watch(sessionControllerProvider.select((state) => state.configuration));
  if (configuration == null) throw StateError('Inventory submission requires a ready login session.');
  final workflow = configuration.workflows.singleWhere((candidate) => candidate.workflowId == 'inventory');
  if (workflow.actions.isEmpty) throw StateError('Inventory workflow has no submission action.');
  return InventorySubmissionContext(
    userId: configuration.currentUser.userId,
    workflowId: workflow.workflowId,
    actionId: workflow.actions.first.actionId,
    configurationVersion: configuration.configurationVersion,
    actionContractVersion: 'inventory-submission-v2',
    retryPolicyId: 'lock-retry',
  );
}

@Riverpod(keepAlive: true)
SubmitInventoryUseCase inventorySubmissionUseCase(Ref ref) {
  final gateway = OfflineInventorySubmissionGateway(
    remote: ref.watch(inventoryRemoteSubmissionServiceProvider),
    outbox: ref.watch(outboxRepositoryHandleProvider).repository,
    codec: const InventorySubmissionCommandCodec(),
    retryPolicies: ref.watch(outboxRetryPoliciesProvider),
    logger: ref.watch(appLoggerProvider),
  );
  return SubmitInventoryUseCase(gateway);
}

/// Application action consumed by the Inventory flow state owner.
@riverpod
SubmitInventoryUseCase submitInventoryUseCase(Ref ref) => ref.watch(inventorySubmissionUseCaseProvider);

/// Login-session metadata consumed when the Inventory flow submits.
@riverpod
InventorySubmissionContext inventorySubmissionContext(Ref ref) =>
    ref.watch(configuredInventorySubmissionContextProvider);
