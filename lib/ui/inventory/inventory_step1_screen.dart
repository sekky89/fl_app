import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/ui/app_page_frame.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_page_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';

class InventoryStep1Screen extends ConsumerStatefulWidget {
  const InventoryStep1Screen({required this.workflowId, required this.flowInstanceId, super.key});

  final String workflowId;
  final FlowInstanceId flowInstanceId;

  @override
  ConsumerState<InventoryStep1Screen> createState() => _InventoryStep1ScreenState();
}

class _InventoryStep1ScreenState extends ConsumerState<InventoryStep1Screen> {
  bool _allowExit = false;
  BusinessFlowTermination? _terminateFlow;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() {
        if (mounted) {
          unawaited(ref.read(inventoryViewModelProvider(widget.flowInstanceId).notifier).loadShelves());
        }
      }),
    );
  }

  @override
  void dispose() {
    final terminateFlow = _terminateFlow;
    if (terminateFlow != null) {
      final flowInstanceId = widget.flowInstanceId;
      unawaited(Future<void>.microtask(() => terminateFlow(flowInstanceId)));
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = inventoryViewModelProvider(widget.flowInstanceId);
    final state = ref.watch(provider);
    final pageId = PageInstanceId(flowInstanceId: widget.flowInstanceId, value: 'shelf-list');
    ref.watch(workflowPageViewModelProvider(pageId));

    final pageState = switch (state.phase) {
      InventoryPhase.initial || InventoryPhase.loadingShelves => AppPageLoading(
        semanticsLabel: l10n.inventorySelectShelfDescription,
        automationId: FeedbackAutomationIds.loading,
      ),
      InventoryPhase.loadFailure => AppPageFailure(
        title: l10n.loadError,
        retryLabel: l10n.retry,
        onRetry: () => unawaited(ref.read(provider.notifier).loadShelves()),
        automationId: FeedbackAutomationIds.error,
      ),
      _ => AppPageReady(
        CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(ds.AppSpacing.medium, ds.AppSpacing.medium, ds.AppSpacing.medium, 0),
              sliver: SliverToBoxAdapter(
                child: Text(l10n.inventorySelectShelfDescription, style: Theme.of(context).textTheme.bodyLarge),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(ds.AppSpacing.medium),
              sliver: SliverList.separated(
                itemCount: state.shelves.length,
                separatorBuilder: (_, _) => const SizedBox(height: ds.AppSpacing.small),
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
      ),
    };

    final pageProvider = workflowPageViewModelProvider(pageId);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionControllerProvider).configuration,
      intent: ref.watch(pageProvider.select((value) => value.navigationIntent)),
      onConsumed: ref.read(pageProvider.notifier).consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      onBackResult: _handleBackResult,
      child: PopScope(
        canPop: _allowExit,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) unawaited(_exitFlow());
        },
        child: AppPageFrame(
          automationId: ScreenAutomationIds.inventoryList,
          title: Text(l10n.inventorySelectShelfTitle),
          leading: Semantics(
            identifier: InventoryAutomationIds.flowBack.value,
            child: BackButton(onPressed: () => unawaited(_exitFlow())),
          ),
          state: pageState,
        ),
      ),
    );
  }

  Future<void> _exitFlow() async {
    if (_allowExit) return;
    _terminateFlow = ref.read(businessFlowTerminationProvider);
    setState(() => _allowExit = true);
    final pageId = PageInstanceId(flowInstanceId: widget.flowInstanceId, value: 'shelf-list');
    ref.read(workflowPageViewModelProvider(pageId).notifier).back();
  }

  void _handleBackResult(bool didPop) {
    if (didPop || !mounted) return;
    setState(() {
      _allowExit = false;
      _terminateFlow = null;
    });
  }

  Future<void> _selectShelf(String shelfId) async {
    final provider = inventoryViewModelProvider(widget.flowInstanceId);
    await ref.read(provider.notifier).selectShelf(shelfId);
    if (!mounted || ref.read(provider).phase != InventoryPhase.counting) return;
    final configuration = ref.read(sessionControllerProvider).configuration!;
    final workflow = configuration.workflows.singleWhere((value) => value.workflowId == widget.workflowId);
    final pageId = PageInstanceId(flowInstanceId: widget.flowInstanceId, value: 'shelf-list');
    ref
        .read(workflowPageViewModelProvider(pageId).notifier)
        .openRoute(
          routeId: workflow.step2.routeId,
          pathParameters: [
            RouteParameter(name: 'workflowId', value: widget.workflowId),
            RouteParameter(name: 'flowInstanceId', value: widget.flowInstanceId.value),
            RouteParameter(name: 'step1ItemId', value: shelfId),
          ],
        );
  }
}
