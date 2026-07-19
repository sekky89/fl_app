import 'package:design_system/design_system.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/business_flow_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_page_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_scope_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/providers/session_providers.dart';

class WorkflowStep1Screen extends ConsumerStatefulWidget {
  const WorkflowStep1Screen({required this.workflowId, required this.flowInstanceId, super.key});

  final String workflowId;
  final FlowInstanceId flowInstanceId;

  @override
  ConsumerState<WorkflowStep1Screen> createState() => _WorkflowStep1ScreenState();
}

class _WorkflowStep1ScreenState extends ConsumerState<WorkflowStep1Screen> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (mounted) ref.read(inventoryViewModelProvider(widget.flowInstanceId.value).notifier).loadShelves();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = inventoryViewModelProvider(widget.flowInstanceId.value);
    final state = ref.watch(provider);
    final pageId = PageInstanceId(flowInstanceId: widget.flowInstanceId, value: 'shelf-list');
    ref.watch(workflowPageViewModelProvider(pageId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.inventorySelectShelfTitle)),
      body: Semantics(
        identifier: ScreenAutomationIds.inventoryList.value,
        container: true,
        child: switch (state.phase) {
          InventoryPhase.initial || InventoryPhase.loadingShelves => Center(
            child: AppLoadingIndicator(automationId: FeedbackAutomationIds.loading.value),
          ),
          InventoryPhase.loadFailure => Center(
            child: AppStateCard(
              automationId: FeedbackAutomationIds.error.value,
              variant: AppStateCardVariant.error,
              title: l10n.loadError,
              actionLabel: l10n.retry,
              onAction: ref.read(provider.notifier).loadShelves,
            ),
          ),
          _ => CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.medium, AppSpacing.medium, AppSpacing.medium, 0),
                sliver: SliverToBoxAdapter(
                  child: Text(l10n.inventorySelectShelfDescription, style: Theme.of(context).textTheme.bodyLarge),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.medium),
                sliver: SliverList.separated(
                  itemCount: state.shelves.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.small),
                  itemBuilder: (context, index) {
                    final shelf = state.shelves[index];
                    void selectShelf() => _selectShelf(shelf.id);
                    return Semantics(
                      identifier: InventoryAutomationIds.listItem.value,
                      label: shelf.name,
                      value: l10n.inventoryShelfLocations(shelf.locationCount),
                      button: true,
                      onTap: selectShelf,
                      child: Card(
                        child: ListTile(
                          minTileHeight: 76,
                          leading: const Icon(Icons.shelves),
                          title: Text(shelf.name),
                          subtitle: Text(l10n.inventoryShelfLocations(shelf.locationCount)),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: selectShelf,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        },
      ),
    );
  }

  Future<void> _selectShelf(String shelfId) async {
    final provider = inventoryViewModelProvider(widget.flowInstanceId.value);
    await ref.read(provider.notifier).selectShelf(shelfId);
    if (!mounted || ref.read(provider).phase != InventoryPhase.counting) return;
    ref.read(businessFlowViewModelProvider(widget.flowInstanceId).notifier).selectItem(shelfId);
    final configuration = ref.read(sessionControllerProvider).configuration!;
    final workflow = configuration.workflows.singleWhere((value) => value.workflowId == widget.workflowId);
    await context.push(
      resolveRouteLocation(configuration, workflow.step2.routeId, {
        'workflowId': widget.workflowId,
        'flowInstanceId': widget.flowInstanceId.value,
        'step1ItemId': shelfId,
      }),
    );
  }
}
