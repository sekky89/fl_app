import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/app/providers/inventory_api_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/data/inventory/inventory_submission_command_codec.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_submission_providers.g.dart';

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

@Riverpod(keepAlive: true)
InventorySubmissionContext inventorySubmissionContext(Ref ref) {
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
InventorySubmissionGateway inventorySubmissionGateway(Ref ref) {
  return OfflineInventorySubmissionGateway(
    remote: ref.watch(inventoryRemoteSubmissionServiceProvider),
    outbox: ref.watch(outboxRepositoryHandleProvider).repository,
    codec: const InventorySubmissionCommandCodec(),
    retryPolicies: ref.watch(outboxRetryPoliciesProvider),
    logger: ref.watch(appLoggerProvider),
  );
}
