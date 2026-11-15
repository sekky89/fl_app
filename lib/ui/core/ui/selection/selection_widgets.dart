import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:fl_app/ui/core/ui/app_screen_frame.dart';
import 'package:material_ui/material_ui.dart';

/// Layout and accessible feedback for shared selection screens.
class SelectionPage extends StatelessWidget {
  /// Composes a stage's independent body without owning business state.
  const SelectionPage({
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

/// Widget-owned text controller; screen input state remains authoritative.
class SelectionSearchField extends StatefulWidget {
  /// Creates a value-bound input.
  const SelectionSearchField({
    required this.id,
    required this.label,
    required this.value,
    required this.enabled,
    required this.onChanged,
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

  @override
  State<SelectionSearchField> createState() => _SelectionSearchFieldState();
}

class _SelectionSearchFieldState extends State<SelectionSearchField> {
  late final TextEditingController _controller;
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(SelectionSearchField oldWidget) {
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
        keyboardType: TextInputType.text,
        onChanged: widget.onChanged,
      ),
    ),
  );
}

String _error(String code, AppLocalizations l10n) => switch (code) {
  'invalid_input' => l10n.logisticsCheckTheRequiredSelectionsAndQuantity,
  'unexpected_failure' => l10n.logisticsErrorUnexpected,
  'logistics.execution_conflict' => l10n.logisticsErrorExecutionConflict,
  'request.version_conflict' => l10n.logisticsErrorVersionConflict,
  'request.in_progress' => l10n.logisticsErrorInProgress,
  'request.expired_idempotency_key' => l10n.logisticsErrorExpiredOperation,
  _ => l10n.logisticsTheOperationFailedRetryOrReload,
};
