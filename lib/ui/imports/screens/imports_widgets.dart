import 'dart:async';
import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';

/// Presentation primitives shared only by this flow's screens.
class FlowFrame extends StatelessWidget {
  /// Creates the flow frame value.
  const FlowFrame({
    required this.title,
    required this.screenId,
    required this.busy,
    required this.error,
    required this.notice,
    required this.slivers,
    super.key,
  });

  /// Identifies the visible stage to accessibility and automation.
  final ds.SemanticId screenId;

  /// Localized screen title.
  final String title;

  /// Whether an operation currently prevents duplicate actions.
  final bool busy;

  /// Typed failure code presented using localized guidance.
  final String? error;

  /// Observable completion feedback.
  final String? notice;

  /// Static controls and lazily constructed data rows.
  final List<Widget> slivers;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(title: ds.AppBarTitle(child: Text(title))),
        body: Semantics(
          identifier: screenId.value,
          container: true,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(ds.AppSpacing.medium),
                sliver: SliverList.list(
                  children: [
                    if (busy)
                      ds.LoadingIndicator(
                        semanticId: LoginSemanticIds.sessionLoading,
                        semanticsLabel: l10n.loadingSession,
                      ),
                    if (error != null)
                      ds.StateCard(
                        semanticId: LogisticsSemanticIds.error,
                        variant: ds.StateCardVariant.error,
                        title: flowErrorMessage(error!, l10n),
                      ),
                    if (notice != null)
                      Semantics(
                        identifier: LogisticsSemanticIds.success.value,
                        liveRegion: true,
                        child: Text(
                          notice == 'submitted'
                              ? l10n.logisticsCsvSubmittedCheckImportStatus
                              : l10n.logisticsSavedSuccessfully,
                        ),
                      ),
                  ],
                ),
              ),
              ...slivers,
            ],
          ),
        ),
      ),
    );
  }
}

/// Padded static controls preceding or following lazy data rows.
Widget flowControls(List<Widget> children) => SliverPadding(
  padding: const EdgeInsets.all(ds.AppSpacing.medium),
  sliver: SliverList.list(children: children),
);

/// A controlled master selector that retains its value when a change is rejected.
class FlowSelect extends StatelessWidget {
  /// Creates the flow select value.
  const FlowSelect({
    required this.id,
    required this.label,
    required this.values,
    required this.value,
    required this.enabled,
    required this.onChanged,
    super.key,
  });

  /// Stable control identifier.
  final ds.SemanticId id;

  /// Label.
  final String label;

  /// Values.
  final List<LogisticsMaster> values;

  /// Value.
  final int? value;

  /// Enabled.
  final bool enabled;

  /// Screen-facing input callback.
  final ValueChanged<int?> onChanged;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: ds.AppSpacing.medium),
    child: Semantics(
      identifier: id.value,
      child: InputDecorator(
        decoration: InputDecoration(labelText: label),
        child: DropdownButton<int>(
          value: values.any((v) => v.id == value) ? value : null,
          isExpanded: true,
          underline: const SizedBox.shrink(),
          items: [
            for (final item in values)
              DropdownMenuItem(
                value: item.id,
                child: Text(item.label, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: enabled ? onChanged : null,
        ),
      ),
    ),
  );
}

/// An input whose controller lifetime belongs only to the widget.
class FlowInput extends StatefulWidget {
  /// Creates the flow input value.
  const FlowInput({
    required this.id,
    required this.label,
    required this.value,
    required this.enabled,
    required this.onChanged,
    super.key,
    this.numeric = false,
    this.multiline = false,
  });

  /// Stable control identifier.
  final ds.SemanticId id;

  /// Label.
  final String label;

  /// Value.
  final String value;

  /// Enabled.
  final bool enabled;

  /// Screen-facing input callback.
  final ValueChanged<String> onChanged;

  /// Numeric.
  final bool numeric;

  /// Multiline.
  final bool multiline;
  @override
  State<FlowInput> createState() => _FlowInputState();
}

class _FlowInputState extends State<FlowInput> {
  late final TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(FlowInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_controller.text != widget.value) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: ds.AppSpacing.medium),
    child: Semantics(
      identifier: widget.id.value,
      child: TextField(
        controller: _controller,
        enabled: widget.enabled,
        decoration: InputDecoration(labelText: widget.label),
        keyboardType: widget.numeric
            ? const TextInputType.numberWithOptions(decimal: true)
            : widget.multiline
            ? TextInputType.multiline
            : TextInputType.text,
        maxLines: widget.multiline ? 5 : 1,
        onChanged: widget.onChanged,
      ),
    ),
  );
}

/// An identified operation button with duplicate-action protection.
class FlowAction extends StatelessWidget {
  /// Creates the flow action value.
  const FlowAction({required this.id, required this.label, required this.enabled, required this.action, super.key});

  /// Stable control identifier.
  final ds.SemanticId id;

  /// Label.
  final String label;

  /// Enabled.
  final bool enabled;

  /// Function.
  final Future<void> Function() action;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: ds.AppSpacing.small),
    child: Semantics(
      identifier: id.value,
      child: FilledButton(onPressed: enabled ? () => unawaited(action()) : null, child: Text(label)),
    ),
  );
}

/// Maps known operation conflicts to recovery guidance without renewing a key.
String flowErrorMessage(String code, AppLocalizations l10n) => switch (code) {
  'unexpected_failure' => l10n.logisticsErrorUnexpected,
  'invalid_input' => l10n.logisticsCheckTheRequiredSelectionsAndQuantity,
  'logistics.execution_conflict' => l10n.logisticsErrorExecutionConflict,
  'request.version_conflict' => l10n.logisticsErrorVersionConflict,
  'stock.count_conflict' => l10n.logisticsErrorCountConflict,
  'stock.reservation_transferred' => l10n.logisticsErrorReservationTransferred,
  'request.in_progress' => l10n.logisticsErrorInProgress,
  'request.expired_idempotency_key' => l10n.logisticsErrorExpiredOperation,
  _ => l10n.logisticsTheOperationFailedRetryOrReload,
};

/// Returns a localized label for each declared CSV field.
String csvFieldLabel(LogisticsCsvField field, AppLocalizations l10n) => switch (field) {
  LogisticsCsvField.voucherNumber => l10n.logisticsVoucherNumber,
  LogisticsCsvField.plannedShipmentDate => l10n.logisticsPlannedShipmentDate,
  LogisticsCsvField.plannedReceiptDate => l10n.logisticsPlannedReceiptDate,
  LogisticsCsvField.plannedWorkDate => l10n.logisticsPlannedWorkDate,
  LogisticsCsvField.deliveryFromOffice => l10n.logisticsOriginOfficeId,
  LogisticsCsvField.deliveryToOffice => l10n.logisticsDestinationOfficeId,
  LogisticsCsvField.finalDeliveryOffice => l10n.logisticsFinalDestinationOfficeId,
  LogisticsCsvField.remarks => l10n.logisticsRemarks,
  LogisticsCsvField.itemVariant => l10n.logisticsItemVariantId,
  LogisticsCsvField.packageQuantity => l10n.logisticsPackageQuantity,
  LogisticsCsvField.looseQuantity => l10n.logisticsLooseQuantity,
  LogisticsCsvField.unitsPerPackage => l10n.logisticsUnitsPerPackage,
  LogisticsCsvField.unitWeight => l10n.logisticsUnitWeight,
  LogisticsCsvField.transactionLineNumber => l10n.logisticsTransactionLineNumber,
  LogisticsCsvField.stockType => l10n.logisticsLogisticsStockType,
  LogisticsCsvField.transactionImportKey => l10n.logisticsTransactionImportKey,
  LogisticsCsvField.voucherImportKey => l10n.logisticsVoucherImportKey,
  LogisticsCsvField.detailImportKey => l10n.logisticsDetailImportKey,
};

/// Returns localized feedback for each import job state.
String importStateLabel(String state, AppLocalizations l10n) => switch (state) {
  'pending_upload' => l10n.logisticsImportPendingUpload,
  'queued' => l10n.logisticsImportQueued,
  'processing' => l10n.logisticsImportProcessing,
  'completed' => l10n.logisticsImportCompleted,
  'failed' => l10n.logisticsImportFailed,
  _ => l10n.logisticsImportUnknown,
};
