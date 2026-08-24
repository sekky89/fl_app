import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/domain/outbox/outbox_status_repository.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/ui/responsive_content.dart';
import 'package:fl_app/ui/outbox/pages/status/outbox_status_page_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OutboxStatusPage extends ConsumerWidget {
  const OutboxStatusPage({required this.userId, super.key});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = outboxStatusPageControllerProvider(userId);
    final state = ref.watch(provider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.outboxLabTitle)),
      body: Semantics(
        identifier: ScreenSemanticIds.outboxLab.value,
        container: true,
        child: ResponsiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.outboxLabDescription, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: ds.AppSpacing.large),
              if (state.isLoading && state.status == null)
                Center(
                  child: ds.LoadingIndicator(
                    semanticId: OutboxLabSemanticIds.loading,
                    semanticsLabel: l10n.loadingSession,
                  ),
                )
              else ...[
                if (state.status case final status?) _StatusSummary(status: status),
                if (state.failure != null) ...[
                  const SizedBox(height: ds.AppSpacing.medium),
                  ds.StateCard(
                    semanticId: OutboxLabSemanticIds.error,
                    actionSemanticId: FeedbackSemanticIds.errorRetry,
                    variant: ds.StateCardVariant.error,
                    title:
                        state.failure == OutboxStatusLoadFailure.retry ||
                            state.failure == OutboxStatusLoadFailure.discard
                        ? l10n.outboxActionError
                        : l10n.outboxLoadError,
                    actionLabel: l10n.retry,
                    onAction: () => ref.read(provider.notifier).refresh(),
                  ),
                ],
                const SizedBox(height: ds.AppSpacing.large),
                Text(l10n.outboxFailedOperations, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: ds.AppSpacing.small),
                if (state.failedOperations.isEmpty)
                  ds.StateCard(
                    semanticId: OutboxLabSemanticIds.failedList,
                    variant: ds.StateCardVariant.empty,
                    title: l10n.outboxNoFailures,
                  )
                else
                  Semantics(
                    identifier: OutboxLabSemanticIds.failedList.value,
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
    final confirmed = await ds.showConfirmDialog(
      context: context,
      semanticId: FeedbackSemanticIds.dialog,
      cancelSemanticId: FeedbackSemanticIds.dialogCancel,
      confirmSemanticId: FeedbackSemanticIds.dialogConfirm,
      title: AppLocalizations.of(context).outboxDiscardTitle,
      message: AppLocalizations.of(context).outboxDiscardMessage,
      cancelLabel: AppLocalizations.of(context).cancel,
      confirmLabel: AppLocalizations.of(context).discard,
      isDestructive: true,
    );
    if (confirmed) {
      await ref.read(outboxStatusPageControllerProvider(userId).notifier).discard(operation);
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
      identifier: OutboxLabSemanticIds.status.value,
      container: true,
      value: [
        l10n.outboxPendingCount(status.pendingCount),
        l10n.outboxFailedCount(status.failedCount),
        status.isSynchronizing ? l10n.outboxSynchronizing : l10n.outboxIdle,
      ].join(', '),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          child: Wrap(
            spacing: ds.AppSpacing.large,
            runSpacing: ds.AppSpacing.small,
            children: [
              Semantics(
                identifier: OutboxLabSemanticIds.pendingCount.value,
                value: l10n.outboxPendingCount(status.pendingCount),
                child: Text(l10n.outboxPendingCount(status.pendingCount)),
              ),
              Semantics(
                identifier: OutboxLabSemanticIds.failedCount.value,
                value: l10n.outboxFailedCount(status.failedCount),
                child: Text(l10n.outboxFailedCount(status.failedCount)),
              ),
              Semantics(
                identifier: OutboxLabSemanticIds.synchronizing.value,
                value: status.isSynchronizing ? l10n.outboxSynchronizing : l10n.outboxIdle,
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
    final summary = l10n.outboxOperationSummary(operation.type, operation.attempts);
    return Semantics(
      identifier: OutboxLabSemanticIds.failedItem.value,
      container: true,
      value: failureCode == null ? summary : '$summary, ${l10n.outboxFailureCode(failureCode)}',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(summary, style: Theme.of(context).textTheme.titleMedium),
              if (failureCode != null) ...[
                const SizedBox(height: ds.AppSpacing.xSmall),
                Text(l10n.outboxFailureCode(failureCode)),
              ],
              const SizedBox(height: ds.AppSpacing.small),
              Wrap(
                spacing: ds.AppSpacing.small,
                runSpacing: ds.AppSpacing.small,
                alignment: WrapAlignment.end,
                children: [
                  Semantics(
                    identifier: OutboxLabSemanticIds.retry.value,
                    child: OutlinedButton.icon(
                      onPressed: operation.canRetry && !isBusy ? onRetry : null,
                      icon: const Icon(Icons.refresh),
                      label: Text(l10n.outboxRetryOperation),
                    ),
                  ),
                  Semantics(
                    identifier: OutboxLabSemanticIds.discard.value,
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
