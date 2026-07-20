import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/app/startup/startup_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/ui/outbox/outbox_storage_recovery_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(startupControllerProvider);
    final recoveryState = ref.watch(outboxStorageRecoveryControllerProvider);
    if (_isOutboxFailure(state.failure) && recoveryState.phase == OutboxStorageRecoveryPhase.recoveryRequired) {
      return OutboxStorageRecoveryScreen(
        state: recoveryState,
        onRetry: ref.read(sessionControllerProvider.notifier).retryBootstrap,
        onResetConfirmed: () async {
          final recovered = await ref
              .read(outboxStorageRecoveryControllerProvider.notifier)
              .resetAfterDataLossConfirmation();
          if (recovered) await ref.read(sessionControllerProvider.notifier).retryBootstrap();
        },
      );
    }
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Semantics(
        identifier: ScreenAutomationIds.splash.value,
        container: true,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.large),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.qr_code_scanner_rounded, size: 72, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: AppSpacing.medium),
                  Text('FieldFlow', style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                  const SizedBox(height: AppSpacing.large),
                  Semantics(
                    identifier: SplashAutomationIds.status.value,
                    value: _diagnosticValue(state),
                    liveRegion: true,
                    child: state.failure != null
                        ? _StartupFailureContent(failure: state.failure!)
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const AppLoadingIndicator(automationId: SplashAutomationIds.loading),
                              const SizedBox(height: AppSpacing.medium),
                              Text(l10n.loadingSession, textAlign: TextAlign.center),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _StartupFailureContent extends ConsumerWidget {
  const _StartupFailureContent({required this.failure});

  final StartupFailure failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final retryable = failure.retryable;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppStateCard(
          automationId: SplashAutomationIds.error,
          actionAutomationId: retryable ? SplashAutomationIds.retry : null,
          variant: AppStateCardVariant.error,
          title: retryable ? l10n.globalServiceUnavailableTitle : l10n.globalFatalInitializationTitle,
          message: retryable ? l10n.globalServiceUnavailableMessage : l10n.globalFatalInitializationMessage,
          actionLabel: retryable ? l10n.retry : null,
          onAction: retryable
              ? () => unawaited(ref.read(sessionControllerProvider.notifier).retryBootstrap())
              : null,
        ),
        if (failure.canSignOut) ...[
          const SizedBox(height: AppSpacing.medium),
          AppButton(
            automationId: SplashAutomationIds.signOut,
            label: l10n.logout,
            variant: AppButtonVariant.secondary,
            onPressed: () => unawaited(ref.read(sessionControllerProvider.notifier).signOutAfterBootstrapFailure()),
          ),
        ],
      ],
    );
  }
}

String _diagnosticValue(StartupState state) {
  final step = state.activeStep?.name ?? state.failure?.step.name ?? 'none';
  final failure = state.failure?.kind.name ?? 'none';
  return 'phase=${state.phase.name};step=$step;failure=$failure';
}

bool _isOutboxFailure(StartupFailure? failure) =>
    failure?.kind == StartupFailureKind.outboxCorrupt || failure?.kind == StartupFailureKind.outboxUnavailable;
