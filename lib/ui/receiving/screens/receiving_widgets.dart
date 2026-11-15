import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:material_ui/material_ui.dart';

/// Layout and accessible feedback shared only within the receiving feature.
class ReceivingPage extends StatelessWidget {
  /// Composes a stage's independent body without owning business state.
  const ReceivingPage({
    required this.id,
    required this.title,
    required this.busy,
    required this.body,
    required this.back,
    required this.retry,
    this.error,
    this.saved = false,
    super.key,
  });

  /// Stage root identity.
  final ds.SemanticId id;

  /// Localized stage heading.
  final String title;

  /// Whether the flow is waiting for an operation.
  final bool busy;

  /// Independent stage content.
  final Widget body;

  /// Typed back intent callback.
  final VoidCallback back;

  /// Explicit read retry callback.
  final VoidCallback retry;

  /// Domain or local validation failure.
  final String? error;

  /// Whether a partial result was confirmed.
  final bool saved;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScreenFrame(
      semanticId: id,
      title: Text(title),
      leading: ds.IconButton(
        semanticId: LogisticsSemanticIds.back,
        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        icon: const Icon(Icons.arrow_back),
        onPressed: busy ? null : back,
      ),
      loading: busy ? const AppScreenLoading(semanticId: FeedbackSemanticIds.loading) : null,
      child: Column(
        children: [
          if (error != null)
            ds.StateCard(
              semanticId: FeedbackSemanticIds.error,
              variant: ds.StateCardVariant.error,
              title: _error(error!, l10n),
              actionLabel: l10n.logisticsRetryLoading,
              actionSemanticId: FeedbackSemanticIds.errorRetry,
              onAction: retry,
            ),
          if (saved)
            Semantics(
              identifier: LogisticsSemanticIds.notice.value,
              liveRegion: true,
              child: Text(l10n.logisticsSavedSuccessfully),
            ),
          Expanded(child: body),
        ],
      ),
    );
  }
}

/// Identified action styled by the application theme.
class ReceivingAction extends StatelessWidget {
  /// Creates a stage-owned action.
  const ReceivingAction({
    required this.id,
    required this.label,
    required this.enabled,
    required this.onPressed,
    super.key,
  });

  /// Stable action identity.
  final ds.SemanticId id;

  /// Localized label.
  final String label;

  /// Whether the action is available.
  final bool enabled;

  /// View-owned dispatch.
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: ds.AppSpacing.small),
    child: Semantics(
      identifier: id.value,
      child: FilledButton(onPressed: enabled ? onPressed : null, child: Text(label)),
    ),
  );
}

/// Referenced master selection; business values remain outside the Widget.
class ReceivingSelect extends StatelessWidget {
  /// Creates a controlled master input.
  const ReceivingSelect({
    required this.id,
    required this.label,
    required this.values,
    required this.value,
    required this.enabled,
    required this.onChanged,
    super.key,
  });

  /// Stable field identity.
  final ds.SemanticId id;

  /// Localized field label.
  final String label;

  /// Current eligible masters.
  final List<LogisticsMaster> values;

  /// Selected identity.
  final int? value;

  /// Whether editing is available.
  final bool enabled;

  /// Screen-owned input dispatch.
  final ValueChanged<int?> onChanged;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: ds.AppSpacing.small),
    child: Semantics(
      identifier: id.value,
      child: DropdownButtonFormField<int>(
        key: ValueKey((id.value, value)),
        initialValue: values.any((row) => row.id == value) ? value : null,
        decoration: InputDecoration(labelText: label),
        isExpanded: true,
        items: [for (final row in values) DropdownMenuItem(value: row.id, child: Text(row.label))],
        onChanged: enabled ? onChanged : null,
      ),
    ),
  );
}

/// Widget-owned text controller; screen input state remains authoritative.
class ReceivingField extends StatefulWidget {
  /// Creates a value-bound input.
  const ReceivingField({
    required this.id,
    required this.label,
    required this.value,
    required this.enabled,
    required this.onChanged,
    this.numeric = false,
    super.key,
  });

  /// Stable input identity.
  final ds.SemanticId id;

  /// Localized label.
  final String label;

  /// Screen-owned text value.
  final String value;

  /// Whether editing is available.
  final bool enabled;

  /// Input dispatch.
  final ValueChanged<String> onChanged;

  /// Integer input keyboard hint.
  final bool numeric;
  @override
  State<ReceivingField> createState() => _ReceivingFieldState();
}

class _ReceivingFieldState extends State<ReceivingField> {
  late final TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(ReceivingField oldWidget) {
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
    padding: const EdgeInsets.symmetric(vertical: ds.AppSpacing.small),
    child: Semantics(
      identifier: widget.id.value,
      child: TextFormField(
        controller: _controller,
        enabled: widget.enabled,
        decoration: InputDecoration(labelText: widget.label),
        keyboardType: widget.numeric ? TextInputType.number : TextInputType.text,
        onChanged: widget.onChanged,
      ),
    ),
  );
}

/// Displays the actual declared step quantities for the selected detail.
class ReceivingProgress extends StatelessWidget {
  /// Reads a persisted immutable plan projection.
  const ReceivingProgress({required this.order, super.key});

  /// Current work progress.
  final LogisticsWorkOrder? order;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final step in order?.steps ?? <LogisticsWorkStep>[])
          Text('${_kind(step.kind, l10n)}: ${step.completedQuantity} / ${order!.quantity}'),
      ],
    );
  }
}

String _kind(String kind, AppLocalizations l10n) => switch (kind) {
  'receiving' => l10n.logisticsReceiving,
  'putaway' => l10n.logisticsPutaway,
  'picking' => l10n.logisticsPicking,
  'labeling' => l10n.logisticsLabeling,
  'sorting' => l10n.logisticsSorting,
  'container_sorting' => l10n.logisticsContainerSorting,
  'shipping' => l10n.logisticsShipping,
  _ => l10n.logisticsPrepareWork,
};
String _error(String code, AppLocalizations l10n) => switch (code) {
  'invalid_input' => l10n.logisticsCheckTheRequiredSelectionsAndQuantity,
  'unexpected_failure' => l10n.logisticsErrorUnexpected,
  'logistics.execution_conflict' => l10n.logisticsErrorExecutionConflict,
  'request.version_conflict' => l10n.logisticsErrorVersionConflict,
  'request.in_progress' => l10n.logisticsErrorInProgress,
  'request.expired_idempotency_key' => l10n.logisticsErrorExpiredOperation,
  _ => l10n.logisticsTheOperationFailedRetryOrReload,
};
