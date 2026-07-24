import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_page_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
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
        child: Scaffold(
          appBar: AppBar(
            title: Text(l10n.inventoryReviewTitle),
            leading: AppIconButton(
              automationId: InventoryAutomationIds.reviewBack,
              tooltip: l10n.backToEdit,
              onPressed: state.phase == InventoryPhase.submitting
                  ? null
                  : () {
                      ref.read(provider.notifier).returnToCounting();
                      ref.read(pageProvider.notifier).back();
                    },
              icon: const Icon(Icons.arrow_back),
            ),
          ),
          bottomNavigationBar: state.phase == InventoryPhase.reviewing || state.phase == InventoryPhase.submitFailure
              ? SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    child: AppButton(
                      automationId: InventoryAutomationIds.reviewSubmit,
                      label: l10n.inventorySubmit,
                      expand: true,
                      onPressed: () => unawaited(ref.read(provider.notifier).submit()),
                    ),
                  ),
                )
              : null,
          body: Semantics(
            identifier: state.phase == InventoryPhase.completed
                ? ScreenAutomationIds.inventorySubmit.value
                : ScreenAutomationIds.inventoryReview.value,
            container: true,
            value: switch (state.phase) {
              InventoryPhase.submitting => l10n.inventorySubmitting,
              InventoryPhase.completed =>
                state.queuedOperationId == null ? l10n.inventorySubmitSuccess : l10n.inventorySubmitQueued,
              InventoryPhase.submitFailure =>
                state.submissionFailureKind == InventorySubmissionFailureKind.outboxCapacityExceeded
                    ? l10n.inventoryOutboxCapacityExceeded
                    : l10n.inventorySubmitFailure,
              _ => l10n.inventoryReviewDescription,
            },
            child: switch (state.phase) {
              InventoryPhase.submitting => Center(
                child: AppLoadingIndicator(
                  automationId: InventoryAutomationIds.submitLoading,
                  semanticsLabel: l10n.inventorySubmitting,
                ),
              ),
              InventoryPhase.completed => Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.large),
                  child: AppStateCard(
                    automationId: InventoryAutomationIds.submitSuccess,
                    variant: AppStateCardVariant.empty,
                    title: state.queuedOperationId == null ? l10n.inventorySubmitSuccess : l10n.inventorySubmitQueued,
                    actionLabel: l10n.inventoryFinish,
                    actionAutomationId: InventoryAutomationIds.submitFinish,
                    onAction: () => ref.read(pageProvider.notifier).resetToSessionRoot(),
                  ),
                ),
              ),
              _ => CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.medium, AppSpacing.medium, AppSpacing.medium, 0),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(l10n.inventoryReviewDescription, style: Theme.of(context).textTheme.bodyLarge),
                          if (state.phase == InventoryPhase.submitFailure) ...[
                            const SizedBox(height: AppSpacing.medium),
                            AppStateCard(
                              automationId: InventoryAutomationIds.submitError,
                              variant: AppStateCardVariant.error,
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
                    padding: const EdgeInsets.all(AppSpacing.medium),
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
            },
          ),
        ),
      ),
    );
  }
}
