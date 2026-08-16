import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/responsive_content.dart';
import 'package:flutter/material.dart';

class OutboxStorageRecoveryScreen extends StatelessWidget {
  const OutboxStorageRecoveryScreen({
    required this.state,
    required this.onRetry,
    required this.onResetConfirmed,
    super.key,
  });

  final OutboxStorageRecoveryState state;
  final Future<void> Function() onRetry;
  final Future<void> Function() onResetConfirmed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isBusy =
        state.phase == OutboxStorageRecoveryPhase.checking || state.phase == OutboxStorageRecoveryPhase.resetting;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.outboxRecoveryTitle)),
      body: Semantics(
        identifier: ScreenSemanticIds.outboxStorageRecovery.value,
        container: true,
        value: _recoveryStateLabel(l10n, state),
        child: SafeArea(
          child: ResponsiveContent(
            child: isBusy
                ? Center(
                    child: ds.LoadingIndicator(
                      semanticId: OutboxStorageRecoverySemanticIds.loading,
                      semanticsLabel: state.phase == OutboxStorageRecoveryPhase.resetting
                          ? l10n.outboxRecoveryResetting
                          : l10n.outboxRecoveryChecking,
                    ),
                  )
                : _RecoveryActions(
                    failure: state.failure ?? OutboxStorageRecoveryFailure.unavailable,
                    onRetry: onRetry,
                    onResetConfirmed: onResetConfirmed,
                  ),
          ),
        ),
      ),
    );
  }
}

class _RecoveryActions extends StatelessWidget {
  const _RecoveryActions({required this.failure, required this.onRetry, required this.onResetConfirmed});

  final OutboxStorageRecoveryFailure failure;
  final Future<void> Function() onRetry;
  final Future<void> Function() onResetConfirmed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canReset =
        failure == OutboxStorageRecoveryFailure.corrupt || failure == OutboxStorageRecoveryFailure.resetFailed;
    final (title, message) = switch (failure) {
      OutboxStorageRecoveryFailure.corrupt => (l10n.outboxRecoveryCorruptTitle, l10n.outboxRecoveryCorruptMessage),
      OutboxStorageRecoveryFailure.unavailable => (
        l10n.outboxRecoveryUnavailableTitle,
        l10n.outboxRecoveryUnavailableMessage,
      ),
      OutboxStorageRecoveryFailure.resetFailed => (
        l10n.outboxRecoveryResetFailedTitle,
        l10n.outboxRecoveryResetFailedMessage,
      ),
    };
    return Semantics(
      identifier: OutboxStorageRecoverySemanticIds.status.value,
      container: true,
      value: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ds.StateCard(
            semanticId: OutboxStorageRecoverySemanticIds.error,
            variant: ds.StateCardVariant.error,
            title: title,
            message: message,
            actionLabel: l10n.retry,
            actionSemanticId: OutboxStorageRecoverySemanticIds.retry,
            onAction: onRetry,
          ),
          if (canReset) ...[
            const SizedBox(height: ds.AppSpacing.medium),
            Semantics(
              key: ValueKey<String>(OutboxStorageRecoverySemanticIds.reset.value),
              identifier: OutboxStorageRecoverySemanticIds.reset.value,
              label: l10n.outboxRecoveryReset,
              button: true,
              onTap: () => _confirmReset(context),
              excludeSemantics: true,
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _confirmReset(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.error,
                    foregroundColor: Theme.of(context).colorScheme.onError,
                  ),
                  child: Text(l10n.outboxRecoveryReset),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await ds.showConfirmDialog(
      context: context,
      semanticId: OutboxStorageRecoverySemanticIds.resetDialog,
      cancelSemanticId: OutboxStorageRecoverySemanticIds.resetCancel,
      confirmSemanticId: OutboxStorageRecoverySemanticIds.resetConfirm,
      title: l10n.outboxRecoveryResetDialogTitle,
      message: l10n.outboxRecoveryResetDialogMessage,
      cancelLabel: l10n.cancel,
      confirmLabel: l10n.outboxRecoveryResetConfirm,
      isDestructive: true,
    );
    if (confirmed) await onResetConfirmed();
  }
}

String _recoveryStateLabel(AppLocalizations l10n, OutboxStorageRecoveryState state) => switch (state.phase) {
  OutboxStorageRecoveryPhase.checking => l10n.outboxRecoveryChecking,
  OutboxStorageRecoveryPhase.resetting => l10n.outboxRecoveryResetting,
  OutboxStorageRecoveryPhase.healthy => l10n.outboxIdle,
  OutboxStorageRecoveryPhase.recoveryRequired => switch (state.failure) {
    OutboxStorageRecoveryFailure.corrupt => l10n.outboxRecoveryCorruptTitle,
    OutboxStorageRecoveryFailure.unavailable => l10n.outboxRecoveryUnavailableTitle,
    OutboxStorageRecoveryFailure.resetFailed => l10n.outboxRecoveryResetFailedTitle,
    null => l10n.outboxRecoveryUnavailableTitle,
  },
};
