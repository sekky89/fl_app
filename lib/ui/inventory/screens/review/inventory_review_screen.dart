import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/inventory/inventory_submission_gateway.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:fl_app/ui/inventory/screens/review/inventory_review_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders the flow-owned submission review and its result feedback.
class InventoryReviewScreen extends ConsumerWidget {
  /// Creates the review screen bound to the current inventory flow.
  const InventoryReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final provider = inventoryReviewViewModelProvider;
    final state = ref.watch(provider);
    final operationExpired = state.submissionFailureKind == InventorySubmissionFailureKind.expiredOperation;
    const screenId = WorkflowScreen.review;
    ref.watch(workflowScreenControllerProvider(screenId));

    final screenProvider = workflowScreenControllerProvider(screenId);
    return PopScope(
      canPop: state.phase != InventoryPhase.submitting && !operationExpired,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && (state.phase == InventoryPhase.reviewing || state.phase == InventoryPhase.submitFailure)) {
          ref.read(provider.notifier).returnToCounting();
        }
      },
      child: NavigationIntentExecutor(
        configuration: ref.watch(sessionViewProvider).configuration,
        intent: state.submissionNavigationIntent,
        onConsumed: ref.read(provider.notifier).consumeSubmissionNavigation,
        logger: ref.watch(appLoggerProvider),
        child: NavigationIntentExecutor(
          configuration: ref.watch(sessionViewProvider).configuration,
          intent: ref.watch(screenProvider.select((value) => value.navigationIntent)),
          onConsumed: ref.read(screenProvider.notifier).consumeNavigation,
          logger: ref.watch(appLoggerProvider),
          child: AppScreenFrame(
            semanticId: state.phase == InventoryPhase.completed
                ? ScreenSemanticIds.inventorySubmit
                : ScreenSemanticIds.inventoryReview,
            title: Text(l10n.inventoryReviewTitle),
            leading: ds.IconButton(
              semanticId: InventorySemanticIds.reviewBack,
              tooltip: l10n.backToEdit,
              onPressed: state.phase == InventoryPhase.submitting || operationExpired
                  ? null
                  : () {
                      ref.read(provider.notifier).returnToCounting();
                      ref.read(screenProvider.notifier).back();
                    },
              icon: const Icon(Icons.arrow_back),
            ),
            bottomNavigationBar:
                state.phase == InventoryPhase.reviewing ||
                    (state.phase == InventoryPhase.submitFailure && !operationExpired)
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
              InventoryPhase.completed => l10n.inventorySubmitSuccess,
              InventoryPhase.submitFailure =>
                operationExpired ? l10n.inventorySubmitExpired : l10n.inventorySubmitFailure,
              _ => l10n.inventoryReviewDescription,
            },
            loading: state.phase == InventoryPhase.submitting
                ? AppScreenLoading(
                    semanticId: InventorySemanticIds.submitLoading,
                    semanticsLabel: l10n.inventorySubmitting,
                  )
                : null,
            child: switch (state.phase) {
              InventoryPhase.completed => Center(
                child: Padding(
                  padding: const EdgeInsets.all(ds.AppSpacing.large),
                  child: ds.StateCard(
                    semanticId: InventorySemanticIds.submitSuccess,
                    variant: ds.StateCardVariant.empty,
                    title: l10n.inventorySubmitSuccess,
                    actionLabel: l10n.inventoryFinish,
                    actionSemanticId: InventorySemanticIds.submitFinish,
                    onAction: () => ref.read(screenProvider.notifier).resetToSessionRoot(),
                  ),
                ),
              ),
              _ => CustomScrollView(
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
                              title: operationExpired ? l10n.inventorySubmitExpired : l10n.inventorySubmitFailure,
                              actionLabel: operationExpired ? l10n.inventorySubmitExpiredExit : null,
                              actionSemanticId: operationExpired ? InventorySemanticIds.submitExpiredExit : null,
                              onAction: operationExpired
                                  ? () => ref.read(screenProvider.notifier).resetToSessionRoot()
                                  : null,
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
            },
          ),
        ),
      ),
    );
  }
}
