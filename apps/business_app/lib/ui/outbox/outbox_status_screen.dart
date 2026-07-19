import 'package:design_system/design_system.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/responsive_content.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_status_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OutboxStatusScreen extends ConsumerWidget {
  const OutboxStatusScreen({required this.userId, super.key});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = outboxStatusViewModelProvider(userId);
    final state = ref.watch(provider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.outboxLabTitle)),
      body: Semantics(
        identifier: ScreenAutomationIds.outboxLab.value,
        container: true,
        child: ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.outboxLabDescription, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.large),
              if (state.isLoading && state.status == null)
                Semantics(
                  identifier: OutboxLabAutomationIds.loading.value,
                  value: 'loading',
                  child: const Center(child: CircularProgressIndicator()),
                )
              else ...[
                if (state.status case final status?) _StatusSummary(status: status),
                if (state.failure != null) ...[
                  const SizedBox(height: AppSpacing.medium),
                  AppStateCard(
                    automationId: OutboxLabAutomationIds.error.value,
                    variant: AppStateCardVariant.error,
                    title:
                        state.failure == OutboxStatusLoadFailure.retry ||
                            state.failure == OutboxStatusLoadFailure.discard
                        ? l10n.outboxActionError
                        : l10n.outboxLoadError,
                    actionLabel: l10n.retry,
                    onAction: () => ref.read(provider.notifier).refresh(),
                  ),
                ],
                const SizedBox(height: AppSpacing.large),
                Text(l10n.outboxFailedOperations, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.small),
                if (state.failedOperations.isEmpty)
                  AppStateCard(
                    automationId: OutboxLabAutomationIds.failedList.value,
                    variant: AppStateCardVariant.empty,
                    title: l10n.outboxNoFailures,
                  )
                else
                  Semantics(
                    identifier: OutboxLabAutomationIds.failedList.value,
                    container: true,
                    explicitChildNodes: true,
                    child: Column(
                      children: [
                        for (final operation in state.failedOperations)
                          _FailedOperationCard(
                            operation: operation,
                            isBusy: state.activeOperationId != null,
                            onRetry: () => ref.read(provider.notifier).retry(operation),
                            onDiscard: () => _confirmDiscard(context, ref, operation),
                          ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDiscard(BuildContext context, WidgetRef ref, FailedOutboxOperation operation) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => Semantics(
        identifier: FeedbackAutomationIds.dialog.value,
        container: true,
        child: AlertDialog(
          title: Text(AppLocalizations.of(dialogContext).outboxDiscardTitle),
          content: Text(AppLocalizations.of(dialogContext).outboxDiscardMessage),
          actions: [
            Semantics(
              identifier: FeedbackAutomationIds.dialogCancel.value,
              child: TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(AppLocalizations.of(dialogContext).cancel),
              ),
            ),
            Semantics(
              identifier: FeedbackAutomationIds.dialogConfirm.value,
              child: FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(AppLocalizations.of(dialogContext).discard),
              ),
            ),
          ],
        ),
      ),
    );
    if (confirmed == true) {
      await ref.read(outboxStatusViewModelProvider(userId).notifier).discard(operation);
    }
  }
}

class _StatusSummary extends StatelessWidget {
  const _StatusSummary({required this.status});

  final OutboxQueueStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      identifier: OutboxLabAutomationIds.status.value,
      container: true,
      value: 'pending=${status.pendingCount};failed=${status.failedCount};synchronizing=${status.isSynchronizing}',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Wrap(
            spacing: AppSpacing.large,
            runSpacing: AppSpacing.small,
            children: [
              Semantics(
                identifier: OutboxLabAutomationIds.pendingCount.value,
                value: '${status.pendingCount}',
                child: Text(l10n.outboxPendingCount(status.pendingCount)),
              ),
              Semantics(
                identifier: OutboxLabAutomationIds.failedCount.value,
                value: '${status.failedCount}',
                child: Text(l10n.outboxFailedCount(status.failedCount)),
              ),
              Semantics(
                identifier: OutboxLabAutomationIds.synchronizing.value,
                value: status.isSynchronizing ? 'synchronizing' : 'idle',
                child: Text(status.isSynchronizing ? l10n.outboxSynchronizing : l10n.outboxIdle),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FailedOperationCard extends StatelessWidget {
  const _FailedOperationCard({
    required this.operation,
    required this.isBusy,
    required this.onRetry,
    required this.onDiscard,
  });

  final FailedOutboxOperation operation;
  final bool isBusy;
  final VoidCallback onRetry;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failureCode = operation.failureCode;
    return Semantics(
      identifier: OutboxLabAutomationIds.failedItem.value,
      container: true,
      value: '${operation.type};${operation.failureKind.name};retryable=${operation.canRetry}',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.outboxOperationSummary(operation.type, operation.attempts),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (failureCode != null) ...[
                const SizedBox(height: AppSpacing.xSmall),
                Text(l10n.outboxFailureCode(failureCode)),
              ],
              const SizedBox(height: AppSpacing.small),
              Wrap(
                spacing: AppSpacing.small,
                runSpacing: AppSpacing.small,
                alignment: WrapAlignment.end,
                children: [
                  Semantics(
                    identifier: OutboxLabAutomationIds.retry.value,
                    child: OutlinedButton.icon(
                      onPressed: operation.canRetry && !isBusy ? onRetry : null,
                      icon: const Icon(Icons.refresh),
                      label: Text(l10n.outboxRetryOperation),
                    ),
                  ),
                  Semantics(
                    identifier: OutboxLabAutomationIds.discard.value,
                    child: TextButton.icon(
                      onPressed: isBusy ? null : onDiscard,
                      icon: const Icon(Icons.delete_outline),
                      label: Text(l10n.outboxDiscardOperation),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
