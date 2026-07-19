import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/app/providers/validation_lab_providers.dart';
import 'package:fl_app/data/inventory/fixture_inventory_submission_service.dart';
import 'package:fl_app/data/inventory/inventory_submission_command_codec.dart';
import 'package:fl_app/data/inventory/offline_inventory_submission_gateway.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

final inventorySubmissionContextProvider = Provider<InventorySubmissionContext>((ref) {
  final configuration = ref.watch(sessionControllerProvider.select((state) => state.configuration));
  if (configuration == null) throw StateError('Inventory submission requires a ready login session.');
  final workflow = configuration.workflows.singleWhere((candidate) => candidate.workflowId == 'inventory');
  if (workflow.actions.isEmpty) throw StateError('Inventory workflow has no submission action.');
  return InventorySubmissionContext(
    userId: configuration.currentUser.userId,
    workflowId: workflow.workflowId,
    actionId: workflow.actions.first.actionId,
    configurationVersion: configuration.configurationVersion,
    actionContractVersion: 'inventory-submission-v1',
    retryPolicyId: 'lock-retry',
  );
});

final inventorySubmissionGatewayProvider = Provider<InventorySubmissionGateway>((ref) {
  final outcome = ref.watch(validationLabControllerProvider.select((state) => state.activeSendOutcome));
  return OfflineInventorySubmissionGateway(
    remote: FixtureInventorySubmissionService(outcome),
    outbox: ref.watch(outboxRepositoryHandleProvider).repository,
    codec: const InventorySubmissionCommandCodec(),
    retryPolicies: ref.watch(outboxRetryPoliciesProvider),
  );
});
