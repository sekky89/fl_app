import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/ui/inventory/inventory_scan_sheet.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_page_view_model.dart';
import 'package:fl_app/ui/workflow/view_models/workflow_scope_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class WorkflowStep2Screen extends ConsumerStatefulWidget {
  const WorkflowStep2Screen({
    required this.workflowId,
    required this.flowInstanceId,
    required this.step1ItemId,
    super.key,
  });

  final String workflowId;
  final FlowInstanceId flowInstanceId;
  final String step1ItemId;

  @override
  ConsumerState<WorkflowStep2Screen> createState() => _WorkflowStep2ScreenState();
}

class _WorkflowStep2ScreenState extends ConsumerState<WorkflowStep2Screen> {
  final _fieldKeys = <String, GlobalKey>{};
  final _focusNodes = <String, FocusNode>{};
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final inventoryProvider = inventoryViewModelProvider(widget.flowInstanceId.value);
    final inventory = ref.watch(inventoryProvider);
    ref.listen(inventoryProvider.select((state) => state.submissionFieldErrors), (previous, next) {
      if (next.isNotEmpty) _focusFirstInvalidField(ref.read(inventoryProvider));
    });
    final pageId = PageInstanceId(flowInstanceId: widget.flowInstanceId, value: 'count-${widget.step1ItemId}');
    final pageState = ref.watch(workflowPageViewModelProvider(pageId));

    return PopScope(
      canPop: !pageState.isDirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final discard = await _confirmDiscard(context, l10n);
        if (!discard || !context.mounted) return;
        await ref.read(inventoryProvider.notifier).loadShelves();
        if (!context.mounted) return;
        ref.read(workflowPageViewModelProvider(pageId).notifier).setDirty(value: false);
        await Future<void>.delayed(Duration.zero);
        if (context.mounted) context.pop();
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.inventoryCountingTitle)),
        bottomNavigationBar: inventory.phase == InventoryPhase.counting
            ? SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.medium),
                  child: AppButton(
                    automationId: InventoryAutomationIds.reviewSubmit.value,
                    label: l10n.inventoryReviewAction,
                    expand: true,
                    onPressed: () => _review(context, ref),
                  ),
                ),
              )
            : null,
        body: Semantics(
          identifier: ScreenAutomationIds.inventoryEdit.value,
          container: true,
          child: inventory.phase == InventoryPhase.loadingProducts
              ? Center(child: AppLoadingIndicator(automationId: FeedbackAutomationIds.loading.value))
              : CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(AppSpacing.medium, AppSpacing.medium, AppSpacing.medium, 0),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(l10n.inventoryCountingDescription, style: Theme.of(context).textTheme.bodyLarge),
                            const SizedBox(height: AppSpacing.medium),
                            AppButton(
                              automationId: InventoryAutomationIds.scanOpen.value,
                              label: l10n.inventorySimulateScan,
                              variant: AppButtonVariant.secondary,
                              onPressed: inventory.lines.isEmpty ? null : () => _openScanner(context, ref, pageId),
                            ),
                            if (inventory.validationIssues.isNotEmpty ||
                                inventory.submissionFieldErrors.isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.medium),
                              _ValidationSummary(
                                issues: inventory.validationIssues,
                                hasServerQuantityError: inventory.submissionFieldErrors.any(
                                  (error) => error.fieldId == 'quantity',
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.all(AppSpacing.medium),
                      sliver: SliverList.separated(
                        itemCount: inventory.lines.length,
                        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.small),
                        itemBuilder: (context, index) {
                          final line = inventory.lines[index];
                          return _InventoryLineCard(
                            key: ValueKey(line.product.id),
                            line: line,
                            onFieldMounted: _registerField,
                            onFieldUnmounted: _unregisterField,
                            onChanged: (value) {
                              ref.read(workflowPageViewModelProvider(pageId).notifier).setDirty(value: true);
                              ref
                                  .read(inventoryProvider.notifier)
                                  .setCountedQuantity(line.product.id, int.tryParse(value));
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  void _registerField(String productId, GlobalKey fieldKey, FocusNode focusNode) {
    _fieldKeys[productId] = fieldKey;
    _focusNodes[productId] = focusNode;
  }

  void _unregisterField(String productId, GlobalKey fieldKey, FocusNode focusNode) {
    if (identical(_fieldKeys[productId], fieldKey)) _fieldKeys.remove(productId);
    if (identical(_focusNodes[productId], focusNode)) _focusNodes.remove(productId);
  }

  Future<void> _openScanner(BuildContext context, WidgetRef ref, PageInstanceId pageId) async {
    final inventoryProvider = inventoryViewModelProvider(widget.flowInstanceId.value);
    final state = ref.read(inventoryProvider);
    final line = state.lines.firstWhere(
      (candidate) => candidate.countedQuantity == null,
      orElse: () => state.lines.first,
    );
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => InventoryScanSheet(
        flowInstanceId: widget.flowInstanceId.value,
        productCode: line.product.code,
        onAccepted: () => ref.read(workflowPageViewModelProvider(pageId).notifier).setDirty(value: true),
      ),
    );
  }

  void _review(BuildContext context, WidgetRef ref) {
    final inventoryProvider = inventoryViewModelProvider(widget.flowInstanceId.value);
    if (ref.read(inventoryProvider.notifier).beginReview() != InventoryActionResult.accepted) {
      _focusFirstInvalidField(ref.read(inventoryProvider));
      return;
    }
    final configuration = ref.read(sessionControllerProvider).configuration!;
    unawaited(
      context.push(
        resolveScreenLocation(configuration, 'inventory_review', {
          'workflowId': widget.workflowId,
          'flowInstanceId': widget.flowInstanceId.value,
        }),
      ),
    );
  }

  void _focusFirstInvalidField(InventoryState inventory) {
    final invalidLine = inventory.lines.where((line) {
      final quantity = line.countedQuantity;
      return quantity == null || quantity < 0;
    }).firstOrNull;
    final serverTargetId = inventory.submissionFieldErrors
        .where((error) => error.fieldId == 'quantity')
        .map((error) => error.targetItemId)
        .whereType<String>()
        .firstOrNull;
    final serverTargetLine = serverTargetId == null
        ? (inventory.submissionFieldErrors.any((error) => error.fieldId == 'quantity')
              ? inventory.lines.firstOrNull
              : null)
        : inventory.lines.where((line) => line.product.id == serverTargetId).firstOrNull;
    final targetLine = invalidLine ?? serverTargetLine;
    if (targetLine == null) return;
    final productId = targetLine.product.id;
    final index = inventory.lines.indexOf(targetLine);
    final indexByProductId = <String, int>{
      for (var lineIndex = 0; lineIndex < inventory.lines.length; lineIndex++)
        inventory.lines[lineIndex].product.id: lineIndex,
    };
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_revealAndFocus(productId, index, inventory.lines.length, indexByProductId));
    });
  }

  Future<void> _revealAndFocus(String productId, int index, int itemCount, Map<String, int> indexByProductId) async {
    if (!mounted) return;
    if (_fieldKeys[productId]?.currentContext == null && _scrollController.hasClients && itemCount > 1) {
      // A virtualized row has no context until it is built. Use the sliver's
      // current extent estimate to build the target neighborhood first, then
      // use ensureVisible for the exact offset once the row exists.
      final targetOffset = _scrollController.position.maxScrollExtent * index / (itemCount - 1);
      await _scrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
      if (!mounted) return;
      await WidgetsBinding.instance.endOfFrame;

      // Variable-height rows can make the first proportional estimate miss.
      // Narrow the scroll-offset range using the indices that the sliver has
      // actually mounted until the target row is materialized.
      var lowerOffset = 0.0;
      var upperOffset = _scrollController.position.maxScrollExtent;
      for (var attempt = 0; attempt < 20 && _fieldKeys[productId]?.currentContext == null; attempt++) {
        final visibleIndices =
            _fieldKeys.entries
                .where((entry) => entry.value.currentContext != null)
                .map((entry) => indexByProductId[entry.key])
                .whereType<int>()
                .toList(growable: false)
              ..sort();
        if (visibleIndices.isEmpty) break;
        final currentOffset = _scrollController.offset;
        if (index < visibleIndices.first) {
          upperOffset = currentOffset;
        } else if (index > visibleIndices.last) {
          lowerOffset = currentOffset;
        } else {
          break;
        }
        final nextOffset = (lowerOffset + upperOffset) / 2;
        if ((nextOffset - currentOffset).abs() < 0.5) break;
        _scrollController.jumpTo(nextOffset);
        await WidgetsBinding.instance.endOfFrame;
        if (!mounted) return;
      }
    }
    final fieldContext = _fieldKeys[productId]?.currentContext;
    if (fieldContext != null && fieldContext.mounted) {
      await Scrollable.ensureVisible(fieldContext, alignment: 0.85);
    }
    if (mounted) _focusNodes[productId]?.requestFocus();
  }
}

class _InventoryLineCard extends StatefulWidget {
  const _InventoryLineCard({
    required this.line,
    required this.onFieldMounted,
    required this.onFieldUnmounted,
    required this.onChanged,
    super.key,
  });

  final InventoryCountLine line;
  final void Function(String productId, GlobalKey fieldKey, FocusNode focusNode) onFieldMounted;
  final void Function(String productId, GlobalKey fieldKey, FocusNode focusNode) onFieldUnmounted;
  final ValueChanged<String> onChanged;

  @override
  State<_InventoryLineCard> createState() => _InventoryLineCardState();
}

class _InventoryLineCardState extends State<_InventoryLineCard> {
  final _fieldKey = GlobalKey();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.onFieldMounted(widget.line.product.id, _fieldKey, _focusNode);
  }

  @override
  void didUpdateWidget(covariant _InventoryLineCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.line.product.id == widget.line.product.id) return;
    oldWidget.onFieldUnmounted(oldWidget.line.product.id, _fieldKey, _focusNode);
    widget.onFieldMounted(widget.line.product.id, _fieldKey, _focusNode);
  }

  @override
  void dispose() {
    widget.onFieldUnmounted(widget.line.product.id, _fieldKey, _focusNode);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      identifier: InventoryAutomationIds.listItem.value,
      label: widget.line.product.name,
      value: widget.line.countedQuantity?.toString() ?? '',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(widget.line.product.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xSmall),
              Text(l10n.inventoryExpectedQuantity(widget.line.product.expectedQuantity, widget.line.product.unit)),
              const SizedBox(height: AppSpacing.medium),
              TextFormField(
                key: _fieldKey,
                focusNode: _focusNode,
                initialValue: widget.line.countedQuantity?.toString(),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.inventoryCountedQuantity,
                  suffixText: widget.line.product.unit,
                ),
                onChanged: widget.onChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ValidationSummary extends StatelessWidget {
  const _ValidationSummary({required this.issues, required this.hasServerQuantityError});

  final List<InventoryValidationIssue> issues;
  final bool hasServerQuantityError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final message = hasServerQuantityError
        ? l10n.inventoryServerQuantityRejected
        : issues.contains(InventoryValidationIssue.quantityNegative)
        ? l10n.inventoryQuantityNegative
        : l10n.inventoryQuantityRequired;
    return AppStateCard(
      automationId: InventoryAutomationIds.editError.value,
      variant: AppStateCardVariant.error,
      title: message,
    );
  }
}

Future<bool> _confirmDiscard(BuildContext context, AppLocalizations l10n) async {
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.inventoryDiscardTitle),
          content: Text(l10n.inventoryDiscardMessage),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
            FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.discard)),
          ],
        ),
      ) ??
      false;
}
