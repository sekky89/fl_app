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

  @override
  void dispose() {
    for (final node in _focusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final inventoryProvider = inventoryViewModelProvider(widget.flowInstanceId.value);
    final inventory = ref.watch(inventoryProvider);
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
                            if (inventory.validationIssues.isNotEmpty) ...[
                              const SizedBox(height: AppSpacing.medium),
                              _ValidationSummary(issues: inventory.validationIssues),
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
                            fieldKey: _fieldKeys.putIfAbsent(line.product.id, GlobalKey.new),
                            focusNode: _focusNodes.putIfAbsent(line.product.id, FocusNode.new),
                            line: line,
                            onChanged: (value) {
                              ref.read(workflowPageViewModelProvider(pageId).notifier).setDirty(value: true);
                              final quantity = int.tryParse(value);
                              if (quantity != null) {
                                ref.read(inventoryProvider.notifier).setCountedQuantity(line.product.id, quantity);
                              }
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
    context.push(
      resolveScreenLocation(configuration, 'inventory_review', {
        'workflowId': widget.workflowId,
        'flowInstanceId': widget.flowInstanceId.value,
      }),
    );
  }

  void _focusFirstInvalidField(InventoryState inventory) {
    final invalidLine = inventory.lines.where((line) {
      final quantity = line.countedQuantity;
      return quantity == null || quantity < 0;
    }).firstOrNull;
    if (invalidLine == null) return;
    final productId = invalidLine.product.id;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final fieldContext = _fieldKeys[productId]?.currentContext;
      if (fieldContext != null) {
        // Keep the validation summary above the field visible where possible,
        // including narrow screens with a large text scale.
        await Scrollable.ensureVisible(fieldContext, alignment: 0.85);
      }
      if (mounted) _focusNodes[productId]?.requestFocus();
    });
  }
}

class _InventoryLineCard extends StatelessWidget {
  const _InventoryLineCard({
    required this.fieldKey,
    required this.focusNode,
    required this.line,
    required this.onChanged,
  });

  final GlobalKey fieldKey;
  final FocusNode focusNode;
  final InventoryCountLine line;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      identifier: InventoryAutomationIds.listItem.value,
      label: line.product.name,
      value: line.countedQuantity?.toString() ?? '',
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(line.product.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xSmall),
              Text(l10n.inventoryExpectedQuantity(line.product.expectedQuantity, line.product.unit)),
              const SizedBox(height: AppSpacing.medium),
              TextFormField(
                key: fieldKey,
                focusNode: focusNode,
                initialValue: line.countedQuantity?.toString(),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l10n.inventoryCountedQuantity, suffixText: line.product.unit),
                onChanged: onChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ValidationSummary extends StatelessWidget {
  const _ValidationSummary({required this.issues});

  final List<InventoryValidationIssue> issues;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final message = issues.contains(InventoryValidationIssue.quantityNegative)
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
