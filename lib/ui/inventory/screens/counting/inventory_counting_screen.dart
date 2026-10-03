import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/session/business_screen_id.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/navigation_intent_executor.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/screen/workflow_screen_controller.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:fl_app/ui/core/ui/navigation_intent.dart';
import 'package:fl_app/ui/core/ui/ui_effect.dart';
import 'package:fl_app/ui/inventory/flow/contracts/inventory_screen_flow_contracts.dart';
import 'package:fl_app/ui/inventory/screens/counting/inventory_counting_view_model.dart';
import 'package:fl_app/ui/inventory/screens/counting/widgets/inventory_scan_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders count inputs and owns form, focus, scroll, and discard-dialog resources.
class InventoryCountingScreen extends ConsumerStatefulWidget {
  /// Creates counting for the workflow and preceding shelf route identity.
  const InventoryCountingScreen({required this.workflowId, required this.step1ItemId, super.key});

  /// Session workflow identity used when resolving typed business routes.
  final String workflowId;

  /// Selected shelf route identity supplied by the preceding workflow step.
  final String step1ItemId;

  @override
  ConsumerState<InventoryCountingScreen> createState() => _InventoryCountingScreenState();
}

class _InventoryCountingScreenState extends ConsumerState<InventoryCountingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fieldKeys = <String, GlobalKey>{};
  final _focusNodes = <String, FocusNode>{};
  final _scrollController = ScrollController();

  WorkflowScreen get _screenId => WorkflowScreen.counting;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final screenId = _screenId;
    final inventoryProvider = inventoryCountingViewModelProvider;
    final summary = ref.watch(
      inventoryProvider.select(
        (state) => (
          phase: state.counting.phase,
          lineCount: state.counting.lines.length,
          isDirty: state.counting.isDirty,
          quantityError: state.counting.quantityFields
              .map((field) => field.errorCode)
              .whereType<InventoryQuantityErrorCode>()
              .firstOrNull,
          hasServerQuantityError: state.counting.submissionFieldErrors.any((error) => error.fieldId == 'quantity'),
        ),
      ),
    );
    ref.listen(inventoryProvider.select((state) => state.counting.submissionFieldErrors), (previous, next) {
      if (next.isNotEmpty) _focusFirstInvalidField(ref.read(inventoryProvider).counting);
    });
    ref.watch(workflowScreenControllerProvider(screenId));

    final screenProvider = workflowScreenControllerProvider(screenId);
    return NavigationIntentExecutor(
      configuration: ref.watch(sessionViewProvider).configuration,
      intent: ref.watch(screenProvider.select((value) => value.navigationIntent)),
      onConsumed: ref.read(screenProvider.notifier).consumeNavigation,
      logger: ref.watch(appLoggerProvider),
      child: UiEffectListener<ConfirmDiscardCountingEffect>(
        effect: ref.watch(inventoryProvider.select((state) => state.dialogEffect)),
        onEffect: (dialogContext, effect) async {
          final dialogL10n = AppLocalizations.of(dialogContext);
          final discard = await ds.showConfirmDialog(
            context: dialogContext,
            semanticId: FeedbackSemanticIds.dialog,
            cancelSemanticId: FeedbackSemanticIds.dialogCancel,
            confirmSemanticId: FeedbackSemanticIds.dialogConfirm,
            title: dialogL10n.inventoryDiscardTitle,
            message: dialogL10n.inventoryDiscardMessage,
            cancelLabel: dialogL10n.cancel,
            confirmLabel: dialogL10n.discard,
            isDestructive: true,
          );
          if (!dialogContext.mounted) return;
          ref.read(inventoryProvider.notifier).resolveDiscardConfirmation(effect.id, discard: discard);
        },
        onConsumed: ref.read(inventoryProvider.notifier).consumeDialog,
        child: PopScope(
          canPop: !summary.isDirty,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            ref.read(inventoryProvider.notifier).requestDiscardConfirmation();
          },
          child: AppScreenFrame(
            semanticId: ScreenSemanticIds.inventoryEdit,
            title: Text(l10n.inventoryCountingTitle),
            bottomNavigationBar: summary.phase == InventoryPhase.counting
                ? SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(ds.AppSpacing.medium),
                      child: Semantics(
                        key: ValueKey<String>(InventorySemanticIds.reviewSubmit.value),
                        identifier: InventorySemanticIds.reviewSubmit.value,
                        label: l10n.inventoryReviewAction,
                        button: true,
                        onTap: () => _review(context, ref),
                        excludeSemantics: true,
                        child: SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () => _review(context, ref),
                            child: Text(l10n.inventoryReviewAction),
                          ),
                        ),
                      ),
                    ),
                  )
                : null,
            loading: summary.phase == InventoryPhase.loadingProducts
                ? const AppScreenLoading(semanticId: FeedbackSemanticIds.loading)
                : null,
            child: Form(
              key: _formKey,
              child: CustomScrollView(
                controller: _scrollController,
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
                          Text(l10n.inventoryCountingDescription, style: Theme.of(context).textTheme.bodyLarge),
                          const SizedBox(height: ds.AppSpacing.medium),
                          Semantics(
                            key: ValueKey<String>(InventorySemanticIds.scanOpen.value),
                            identifier: InventorySemanticIds.scanOpen.value,
                            label: l10n.inventorySimulateScan,
                            button: true,
                            enabled: summary.lineCount != 0,
                            onTap: summary.lineCount == 0 ? null : () => _openScanner(context, ref),
                            excludeSemantics: true,
                            child: OutlinedButton(
                              onPressed: summary.lineCount == 0 ? null : () => _openScanner(context, ref),
                              child: Text(l10n.inventorySimulateScan),
                            ),
                          ),
                          if (summary.phase == InventoryPhase.loadFailure) ...[
                            const SizedBox(height: ds.AppSpacing.medium),
                            ds.StateCard(
                              semanticId: FeedbackSemanticIds.error,
                              variant: ds.StateCardVariant.error,
                              title: l10n.loadError,
                              actionLabel: l10n.retry,
                              actionSemanticId: FeedbackSemanticIds.errorRetry,
                              onAction: () => unawaited(ref.read(inventoryProvider.notifier).retryProducts()),
                            ),
                          ],
                          if (summary.quantityError != null || summary.hasServerQuantityError) ...[
                            const SizedBox(height: ds.AppSpacing.medium),
                            _ValidationSummary(
                              errorCode: summary.quantityError,
                              hasServerQuantityError: summary.hasServerQuantityError,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(ds.AppSpacing.medium),
                    sliver: SliverList.separated(
                      itemCount: summary.lineCount,
                      separatorBuilder: (_, _) => const SizedBox(height: ds.AppSpacing.small),
                      itemBuilder: (context, index) {
                        final productId = ref.read(inventoryProvider).counting.lines[index].product.id;
                        return Consumer(
                          key: ValueKey(productId),
                          builder: (context, rowRef, _) {
                            final row = rowRef.watch(
                              inventoryProvider.select(
                                (state) => (
                                  line: state.counting.linesByProductId[productId],
                                  field: state.counting.quantityFieldFor(productId),
                                  showAllValidationErrors:
                                      state.counting.validationIssues.isNotEmpty ||
                                      state.counting.submissionFieldErrors.isNotEmpty,
                                ),
                              ),
                            );
                            if (row.line == null || row.field == null) return const SizedBox.shrink();
                            return _InventoryLineCard(
                              line: row.line!,
                              quantityField: row.field!,
                              showAllValidationErrors: row.showAllValidationErrors,
                              onFieldMounted: _registerField,
                              onFieldUnmounted: _unregisterField,
                              onChanged: (value) =>
                                  rowRef.read(inventoryProvider.notifier).setQuantityInput(productId, value),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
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

  Future<void> _openScanner(BuildContext context, WidgetRef ref) async {
    final inventoryProvider = inventoryCountingViewModelProvider;
    final state = ref.read(inventoryProvider).counting;
    final line = state.lines.firstWhere(
      (candidate) => candidate.countedQuantity == null,
      orElse: () => state.lines.first,
    );
    await ds.showBottomSheet<void>(
      context: context,
      semanticId: InventorySemanticIds.scanSheet,
      isScrollControlled: true,
      builder: (_) => InventoryScanSheet(productCode: line.product.code),
    );
  }

  void _review(BuildContext context, WidgetRef ref) {
    final inventoryProvider = inventoryCountingViewModelProvider;
    _formKey.currentState?.validate();
    if (ref.read(inventoryProvider.notifier).beginReview() != InventoryActionResult.accepted) {
      _focusFirstInvalidField(ref.read(inventoryProvider).counting);
      return;
    }
    final configuration = ref.read(sessionViewProvider).configuration!;
    final routeId = configuration.routes
        .singleWhere((route) => route.screenId == BusinessScreenIds.inventoryReview)
        .routeId;
    const screenId = WorkflowScreen.counting;
    ref
        .read(workflowScreenControllerProvider(screenId).notifier)
        .openRoute(
          routeId: routeId,
          pathParameters: [RouteParameter(name: 'workflowId', value: widget.workflowId)],
        );
  }

  void _focusFirstInvalidField(InventoryCountingState inventory) {
    final invalidProductId = inventory.quantityFields
        .where((field) => field.errorCode != null && field.errorCode != InventoryQuantityErrorCode.serverRejected)
        .map((field) => field.productId)
        .firstOrNull;
    final invalidLine = invalidProductId == null ? null : inventory.linesByProductId[invalidProductId];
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
    required this.quantityField,
    required this.showAllValidationErrors,
    required this.onFieldMounted,
    required this.onFieldUnmounted,
    required this.onChanged,
  });

  final InventoryCountLine line;
  final InventoryQuantityFieldState quantityField;
  final bool showAllValidationErrors;
  final void Function(String productId, GlobalKey fieldKey, FocusNode focusNode) onFieldMounted;
  final void Function(String productId, GlobalKey fieldKey, FocusNode focusNode) onFieldUnmounted;
  final ValueChanged<String> onChanged;

  @override
  State<_InventoryLineCard> createState() => _InventoryLineCardState();
}

class _InventoryLineCardState extends State<_InventoryLineCard> {
  final GlobalKey<State<StatefulWidget>> _fieldKey = GlobalKey();
  final _focusNode = FocusNode();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.quantityField.rawValue);
    widget.onFieldMounted(widget.line.product.id, _fieldKey, _focusNode);
  }

  @override
  void didUpdateWidget(covariant _InventoryLineCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.line.product.id == widget.line.product.id) {
      _synchronizeController();
      return;
    }
    oldWidget.onFieldUnmounted(oldWidget.line.product.id, _fieldKey, _focusNode);
    widget.onFieldMounted(widget.line.product.id, _fieldKey, _focusNode);
    _synchronizeController();
  }

  @override
  void dispose() {
    widget.onFieldUnmounted(widget.line.product.id, _fieldKey, _focusNode);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      identifier: InventorySemanticIds.listItem.value,
      label: widget.line.product.name,
      value: widget.quantityField.rawValue,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(widget.line.product.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: ds.AppSpacing.xSmall),
              Text(l10n.inventoryExpectedQuantity(widget.line.product.expectedQuantity, widget.line.product.unit)),
              const SizedBox(height: ds.AppSpacing.medium),
              TextFormField(
                key: _fieldKey,
                focusNode: _focusNode,
                controller: _controller,
                keyboardType: const TextInputType.numberWithOptions(signed: true),
                decoration: InputDecoration(
                  labelText: l10n.inventoryCountedQuantity,
                  suffixText: widget.line.product.unit,
                ),
                autovalidateMode: widget.showAllValidationErrors
                    ? AutovalidateMode.always
                    : AutovalidateMode.onUserInteraction,
                validator: (_) => _quantityErrorMessage(l10n, widget.quantityField.errorCode),
                onChanged: widget.onChanged,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _synchronizeController() {
    final next = widget.quantityField.rawValue;
    if (_controller.text == next) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.quantityField.rawValue != next || _controller.text == next) return;
      _controller.value = TextEditingValue(
        text: next,
        selection: TextSelection.collapsed(offset: next.length),
      );
    });
  }
}

class _ValidationSummary extends StatelessWidget {
  const _ValidationSummary({required this.errorCode, required this.hasServerQuantityError});

  final InventoryQuantityErrorCode? errorCode;
  final bool hasServerQuantityError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final message = hasServerQuantityError
        ? l10n.inventoryServerQuantityRejected
        : errorCode == InventoryQuantityErrorCode.invalidFormat
        ? l10n.inventoryQuantityInvalidFormat
        : errorCode == InventoryQuantityErrorCode.negative
        ? l10n.inventoryQuantityNegative
        : l10n.inventoryQuantityRequired;
    return ds.StateCard(semanticId: InventorySemanticIds.editError, variant: ds.StateCardVariant.error, title: message);
  }
}

String? _quantityErrorMessage(AppLocalizations l10n, InventoryQuantityErrorCode? errorCode) => switch (errorCode) {
  InventoryQuantityErrorCode.required => l10n.inventoryQuantityRequired,
  InventoryQuantityErrorCode.invalidFormat => l10n.inventoryQuantityInvalidFormat,
  InventoryQuantityErrorCode.negative => l10n.inventoryQuantityNegative,
  InventoryQuantityErrorCode.serverRejected => l10n.inventoryServerQuantityRejected,
  null => null,
};
