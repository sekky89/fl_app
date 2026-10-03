import 'package:fl_app/app/composition/inventory/inventory_api_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/infrastructure/inventory/inventory_remote_submission_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'inventory_submission_providers.g.dart';

/// Resolves update metadata from the active validated login-session snapshot.
///
/// Throws [StateError] when the session or inventory action is unavailable.
@Riverpod(keepAlive: true)
InventorySubmissionContext configuredInventorySubmissionContext(Ref ref) {
  final configuration = ref.watch(sessionViewProvider.select((state) => state.configuration));
  if (configuration == null) {
    throw StateError('Inventory submission requires an active session configuration.');
  }
  final workflow = configuration.workflows.singleWhere((candidate) => candidate.workflowId == 'inventory');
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

/// Composes the online submission boundary for inventory updates.
@Riverpod(keepAlive: true)
InventorySubmissionGateway inventorySubmissionGateway(Ref ref) =>
    OnlineInventorySubmissionGateway(ref.watch(inventoryRemoteSubmissionServiceProvider));

/// Exposes configured submission metadata for the active consumer lifetime.
@riverpod
InventorySubmissionContext inventorySubmissionContext(Ref ref) =>
    ref.watch(configuredInventorySubmissionContextProvider);
