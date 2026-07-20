import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/ui/menu/menu_screen.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:fl_app/ui/outbox/outbox_storage_recovery_screen.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/session/login_session_navigation_view_model.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// App composition host for dependencies shared by one authenticated session.
class LoginSessionHost extends ConsumerStatefulWidget {
  const LoginSessionHost({required this.sessionId, super.key});

  final LoginSessionId sessionId;

  @override
  ConsumerState<LoginSessionHost> createState() => _LoginSessionHostState();
}

class _LoginSessionHostState extends ConsumerState<LoginSessionHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() async {
        if (!mounted) return;
        final configuration = ref.read(loginSessionConfigurationProvider(widget.sessionId));
        await _checkStorageAndStartSync(configuration.currentUser.userId);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final configuration = ref.watch(loginSessionConfigurationProvider(widget.sessionId));
    final recoveryState = ref.watch(outboxStorageRecoveryControllerProvider);
    if (recoveryState.phase != OutboxStorageRecoveryPhase.healthy) {
      return OutboxStorageRecoveryScreen(
        state: recoveryState,
        onRetry: () => _checkStorageAndStartSync(configuration.currentUser.userId),
        onResetConfirmed: () => _resetStorageAndStartSync(configuration.currentUser.userId),
      );
    }
    ref.watch(outboxSessionSyncViewModelProvider(configuration.currentUser.userId));
    final navigationProvider = loginSessionNavigationViewModelProvider(widget.sessionId);
    final navigationIntent = ref.watch(navigationProvider);
    return NavigationIntentExecutor(
      configuration: configuration,
      intent: navigationIntent,
      onConsumed: ref.read(navigationProvider.notifier).consume,
      logger: ref.watch(appLoggerProvider),
      child: MenuScreen(
        configuration: configuration,
        createFlowInstanceId: () => ref.read(uuidProvider).v4(),
        onOpenRoute: ({required routeId, pathParameters = const [], queryParameters = const []}) => ref
            .read(navigationProvider.notifier)
            .openRoute(routeId: routeId, pathParameters: pathParameters, queryParameters: queryParameters),
        onOpenDebugRoute: ref.read(navigationProvider.notifier).openDebugRoute,
        onLogoutRequested: (context) => _requestLogout(context, configuration.currentUser.userId),
      ),
    );
  }

  Future<void> _checkStorageAndStartSync(String userId) async {
    final healthy = await ref.read(outboxStorageRecoveryControllerProvider.notifier).check();
    if (!mounted || !healthy) return;
    await _startSyncAndRecheckStorage(userId);
  }

  Future<void> _resetStorageAndStartSync(String userId) async {
    final recovered = await ref
        .read(outboxStorageRecoveryControllerProvider.notifier)
        .resetAfterDataLossConfirmation();
    if (!mounted || !recovered) return;
    await _startSyncAndRecheckStorage(userId, restartAfterRecovery: true);
  }

  Future<void> _startSyncAndRecheckStorage(String userId, {bool restartAfterRecovery = false}) async {
    final provider = outboxSessionSyncViewModelProvider(userId);
    final notifier = ref.read(provider.notifier);
    if (restartAfterRecovery) {
      await notifier.restartAfterStorageRecovery();
    } else {
      await notifier.start();
    }
    if (!mounted) return;
    final syncState = ref.read(provider);
    if (syncState is OutboxSessionSyncFailed && syncState.stage == OutboxSessionSyncFailureStage.start) {
      await ref.read(outboxStorageRecoveryControllerProvider.notifier).check();
    }
  }

  Future<void> _requestLogout(BuildContext context, String userId) async {
    final provider = outboxSessionSyncViewModelProvider(userId);
    final notifier = ref.read(provider.notifier);
    await notifier.refreshCount();
    if (!context.mounted) return;
    final state = ref.read(provider);
    if (state is OutboxSessionSyncFailed) {
      showAppSnackbar(
        context: context,
        automationId: FeedbackAutomationIds.error,
        message: AppLocalizations.of(context).logoutQueueError,
      );
      return;
    }
    if (state.pendingCount == 0) {
      ref.read(sessionControllerProvider.notifier).logout();
      return;
    }

    final l10n = AppLocalizations.of(context);
    final confirmed = await showAppConfirmDialog(
      context: context,
      automationId: FeedbackAutomationIds.dialog,
      cancelAutomationId: FeedbackAutomationIds.dialogCancel,
      confirmAutomationId: FeedbackAutomationIds.dialogConfirm,
      title: l10n.logoutPendingTitle,
      message: l10n.logoutPendingMessage(state.pendingCount),
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.logoutDiscardAndContinue,
      isDestructive: true,
    );
    if (!confirmed) return;
    final discarded = await notifier.discardPending();
    if (!context.mounted) return;
    if (discarded) {
      ref.read(sessionControllerProvider.notifier).logout();
    } else {
      showAppSnackbar(
        context: context,
        automationId: FeedbackAutomationIds.error,
        message: AppLocalizations.of(context).logoutQueueError,
      );
    }
  }
}
