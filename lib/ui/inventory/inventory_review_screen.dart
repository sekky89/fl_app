import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/ui/app_page_frame.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/view_models/workflow_page_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class InventoryReviewScreen extends ConsumerWidget {
  const InventoryReviewScreen({required this.flowInstanceId, super.key});

  final FlowInstanceId flowInstanceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = inventoryViewModelProvider(flowInstanceId);
    final state = ref.watch(provider);
    final pageId = PageInstanceId(flowInstanceId: flowInstanceId, value: 'review');
    ref.watch(workflowPageViewModelProvider(pageId));

    final pageProvider = workflowPageViewModelProvider(pageId);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionControllerProvider).configuration,
      intent: state.submissionNavigationIntent,
      onConsumed: ref.read(provider.notifier).consumeSubmissionNavigation,
      logger: ref.watch(appLoggerProvider),
      child: NavigationIntentExecutor(
        configuration: ref.watch(sessionControllerProvider).configuration,
        intent: ref.watch(pageProvider.select((value) => value.navigationIntent)),
        onConsumed: ref.read(pageProvider.notifier).consumeNavigation,
        logger: ref.watch(appLoggerProvider),
        child: AppPageFrame(
          semanticId: state.phase == InventoryPhase.completed
              ? ScreenSemanticIds.inventorySubmit
              : ScreenSemanticIds.inventoryReview,
          title: Text(l10n.inventoryReviewTitle),
          leading: ds.IconButton(
            semanticId: InventorySemanticIds.reviewBack,
            tooltip: l10n.backToEdit,
            onPressed: state.phase == InventoryPhase.submitting
                ? null
                : () {
                    ref.read(provider.notifier).returnToCounting();
                    ref.read(pageProvider.notifier).back();
                  },
            icon: const Icon(Icons.arrow_back),
          ),
          bottomNavigationBar: state.phase == InventoryPhase.reviewing || state.phase == InventoryPhase.submitFailure
              ? SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(ds.AppSpacing.medium),
                    child: Semantics(
                      key: ValueKey<String>(InventorySemanticIds.reviewSubmit.value),
                      identifier: InventorySemanticIds.reviewSubmit.value,
                      label: l10n.inventorySubmit,
                      button: true,
                      onTap: () => unawaited(ref.read(provider.notifier).submit()),
                      excludeSemantics: true,
                      child: SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => unawaited(ref.read(provider.notifier).submit()),
                          child: Text(l10n.inventorySubmit),
                        ),
                      ),
                    ),
                  ),
                )
              : null,
          semanticsValue: switch (state.phase) {
            InventoryPhase.submitting => l10n.inventorySubmitting,
            InventoryPhase.completed =>
              state.queuedOperationId == null ? l10n.inventorySubmitSuccess : l10n.inventorySubmitQueued,
            InventoryPhase.submitFailure =>
              state.submissionFailureKind == InventorySubmissionFailureKind.outboxCapacityExceeded
                  ? l10n.inventoryOutboxCapacityExceeded
                  : l10n.inventorySubmitFailure,
            _ => l10n.inventoryReviewDescription,
          },
          state: switch (state.phase) {
            InventoryPhase.submitting => AppPageLoading(
              semanticId: InventorySemanticIds.submitLoading,
              semanticsLabel: l10n.inventorySubmitting,
            ),
            InventoryPhase.completed => AppPageReady(
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(ds.AppSpacing.large),
                  child: ds.StateCard(
                    semanticId: InventorySemanticIds.submitSuccess,
                    variant: ds.StateCardVariant.empty,
                    title: state.queuedOperationId == null ? l10n.inventorySubmitSuccess : l10n.inventorySubmitQueued,
                    actionLabel: l10n.inventoryFinish,
                    actionSemanticId: InventorySemanticIds.submitFinish,
                    onAction: () => ref.read(pageProvider.notifier).resetToSessionRoot(),
                  ),
                ),
              ),
            ),
            _ => AppPageReady(
              CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      ds.AppSpacing.medium,
                      ds.AppSpacing.medium,
                      ds.AppSpacing.medium,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(l10n.inventoryReviewDescription, style: Theme.of(context).textTheme.bodyLarge),
                          if (state.phase == InventoryPhase.submitFailure) ...[
                            const SizedBox(height: ds.AppSpacing.medium),
                            ds.StateCard(
                              semanticId: InventorySemanticIds.submitError,
                              variant: ds.StateCardVariant.error,
                              title:
                                  state.submissionFailureKind == InventorySubmissionFailureKind.outboxCapacityExceeded
                                  ? l10n.inventoryOutboxCapacityExceeded
                                  : l10n.inventorySubmitFailure,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(ds.AppSpacing.medium),
                    sliver: SliverList.separated(
                      itemCount: state.lines.length,
                      separatorBuilder: (_, _) => const Divider(),
                      itemBuilder: (context, index) {
                        final line = state.lines[index];
                        return ListTile(
                          title: Text(line.product.name),
                          subtitle: Text(
                            l10n.inventoryExpectedQuantity(line.product.expectedQuantity, line.product.unit),
                          ),
                          trailing: Text('${line.countedQuantity} ${line.product.unit}'),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          },
        ),
      ),
    );
  }
}
