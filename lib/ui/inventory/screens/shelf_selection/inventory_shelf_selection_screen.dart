import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:fl_app/ui/inventory/model/inventory_screen_types.dart';
import 'package:fl_app/ui/inventory/screens/shelf_selection/inventory_shelf_selection_view_model.dart';
import 'package:fl_app/routing/scopes/workflow_scope_ids.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';

class InventoryShelfSelectionScreen extends ConsumerStatefulWidget {
  const InventoryShelfSelectionScreen({required this.workflowId, required this.flowInstanceId, super.key});

  final String workflowId;
  final FlowInstanceId flowInstanceId;

  @override
  ConsumerState<InventoryShelfSelectionScreen> createState() => _InventoryShelfSelectionScreenState();
}

class _InventoryShelfSelectionScreenState extends ConsumerState<InventoryShelfSelectionScreen> {
  bool _allowExit = false;

  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() {
        if (mounted) {
          unawaited(ref.read(inventoryShelfSelectionViewModelProvider(widget.flowInstanceId).notifier).loadShelves());
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final provider = inventoryShelfSelectionViewModelProvider(widget.flowInstanceId);
    final state = ref.watch(provider);
    final screenId = ScreenInstanceId(flowInstanceId: widget.flowInstanceId, value: 'shelf-list');
    ref.watch(workflowScreenControllerProvider(screenId));

    final pageState = switch (state.phase) {
      InventoryPhase.loadFailure => AppScreenFailure(
        title: l10n.loadError,
        retryLabel: l10n.retry,
        onRetry: () => unawaited(ref.read(provider.notifier).loadShelves()),
        semanticId: FeedbackSemanticIds.error,
      ),
      _ => AppScreenReady(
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
                    identifier: InventorySemanticIds.listItem.value,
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
        loading: state.phase == InventoryPhase.initial || state.phase == InventoryPhase.loadingShelves
            ? AppScreenLoading(
                semanticsLabel: l10n.inventorySelectShelfDescription,
                semanticId: FeedbackSemanticIds.loading,
              )
            : null,
      ),
    };

    final screenProvider = workflowScreenControllerProvider(screenId);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: ref.watch(screenProvider.select((value) => value.navigationIntent)),
      onConsumed: ref.read(screenProvider.notifier).consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      onBackResult: _handleBackResult,
      child: PopScope(
        canPop: _allowExit,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) unawaited(_exitFlow());
        },
        child: AppScreenFrame(
          semanticId: ScreenSemanticIds.inventoryList,
          title: Text(l10n.inventorySelectShelfTitle),
          leading: Semantics(
            identifier: InventorySemanticIds.flowBack.value,
            child: BackButton(onPressed: () => unawaited(_exitFlow())),
          ),
          state: pageState,
        ),
      ),
    );
  }

  Future<void> _exitFlow() async {
    if (_allowExit) return;
    setState(() => _allowExit = true);
    final screenId = ScreenInstanceId(flowInstanceId: widget.flowInstanceId, value: 'shelf-list');
    ref.read(workflowScreenControllerProvider(screenId).notifier).back();
  }

  void _handleBackResult(bool didPop) {
    if (didPop || !mounted) return;
    setState(() {
      _allowExit = false;
    });
  }

  Future<void> _selectShelf(String shelfId) async {
    final provider = inventoryShelfSelectionViewModelProvider(widget.flowInstanceId);
    await ref.read(provider.notifier).selectShelf(shelfId);
    if (!mounted || ref.read(provider).phase != InventoryPhase.counting) return;
    final configuration = ref.read(sessionViewProvider).configuration!;
    final workflow = configuration.workflows.singleWhere((value) => value.workflowId == widget.workflowId);
    final screenId = ScreenInstanceId(flowInstanceId: widget.flowInstanceId, value: 'shelf-list');
    ref
        .read(workflowScreenControllerProvider(screenId).notifier)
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
