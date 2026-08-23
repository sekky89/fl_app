import 'package:fl_app/data/session/fake_session_repository.dart';
import 'package:fl_app/app/providers/validation_probe_config_provider.dart';
import 'package:fl_app/app/logging/development_trace_logging.dart';
import 'package:fl_app/application/session/use_cases/load_session_configuration_use_case.dart';
import 'package:fl_app/domain/session/session_repository.dart';
import 'package:fl_app/ui/core/ui/app_overlay_controller.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'session_providers.g.dart';

@Riverpod(keepAlive: true)
SessionRepository sessionRepository(Ref ref) {
  const repository = FakeSessionRepository();
  if (!kDebugMode) return repository;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? repository : SessionRepositoryDevelopmentTraceProxy(repository, runtime);
}

@Riverpod(keepAlive: true)
LoadSessionConfigurationUseCase loadSessionConfigurationUseCase(Ref ref) {
  final useCase = LoadSessionConfigurationUseCase(ref.watch(sessionRepositoryProvider));
  if (!kDebugMode) return useCase;
  final runtime = ref.watch(developmentTraceRuntimeProvider);
  return runtime == null ? useCase : LoadSessionConfigurationUseCaseDevelopmentTraceProxy(useCase, runtime);
}

@Riverpod(keepAlive: true)
Uuid uuid(Ref ref) => const Uuid();

@Riverpod(keepAlive: true)
Duration splashDelay(Ref ref) => const Duration(milliseconds: 450);

typedef SessionActivation = void Function();

/// App-level orchestration executed immediately before a login session loads.
@Riverpod(keepAlive: true)
SessionActivation sessionActivation(Ref ref) =>
    () => ref.read(validationProbeConfigControllerProvider.notifier).activatePending();

typedef SessionTermination = void Function(String userId);

/// App composition cleanup that must run before login-session state is cleared.
@Riverpod(keepAlive: true)
SessionTermination sessionTermination(Ref ref) => (userId) {
  ref.read(appOverlayControllerProvider.notifier).discardForLogout(userId);
  ref.invalidate(outboxSessionSyncViewModelProvider(userId));
  ref.invalidate(inventoryViewModelProvider);
};

typedef BusinessFlowTermination = void Function(FlowInstanceId flowInstanceId);

@Riverpod(keepAlive: true)
BusinessFlowTermination businessFlowTermination(Ref ref) => (flowInstanceId) {
  // Page providers auto-dispose with their route listeners. Flow feature state
  // without a direct host is discarded after flow-exit navigation settles.
  if (!ref.mounted) return;
  ref.invalidate(inventoryViewModelProvider(flowInstanceId));
};
