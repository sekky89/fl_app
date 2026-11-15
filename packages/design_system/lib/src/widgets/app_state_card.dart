import 'package:design_system/src/automation/semantic_id.dart';
import 'package:design_system/src/foundations/app_tokens.dart';
import 'package:material_ui/material_ui.dart';
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// Selects the presentation and observable state of a content-area card.
enum StateCardVariant {
  /// No content is available yet.
  empty,

  /// Content could not be loaded or an operation failed.
  error,
}

/// A non-blocking empty or error state suitable for lists and content areas.
class StateCard extends StatelessWidget {
  /// Creates a feedback card; optional action values must be supplied together.
  const StateCard({
    required this.semanticId,
    required this.variant,
    required this.title,
    this.message,
    this.actionLabel,
    this.actionSemanticId,
    this.onAction,
    this.icon,
    super.key,
  }) : assert(
         (actionLabel == null) == (onAction == null),
         'actionLabel and onAction must either both be provided or both be omitted.',
       ),
       assert(
         (actionLabel == null) == (actionSemanticId == null),
         'actionSemanticId is required exactly when an action is present.',
       );

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Selects empty-state or error-state colors, icon, and observable semantics.
  final StateCardVariant variant;

  /// Caller-provided heading; localization belongs to the caller.
  final String title;

  /// Caller-provided supporting text; omitted when no explanation is needed.
  final String? message;

  /// Optional action text supplied together with its handler and identifier.
  final String? actionLabel;

  /// Stable action identifier supplied when an action is present.
  final SemanticId? actionSemanticId;

  /// Optional caller-owned action handler.
  final VoidCallback? onAction;

  /// Visual icon; state surfaces choose a default when omitted.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final resolvedActionId = actionSemanticId;
    final colorScheme = Theme.of(context).colorScheme;
    final isError = variant == StateCardVariant.error;
    final foreground = isError ? colorScheme.onErrorContainer : colorScheme.onSurfaceVariant;
    final background = isError ? colorScheme.errorContainer : colorScheme.surfaceContainerHighest;
    final effectiveIcon = icon ?? (isError ? Icons.error_outline : Icons.inbox_outlined);

    return Semantics(
      key: ValueKey<String>(semanticId.value),
      identifier: semanticId.value,
      container: true,
      liveRegion: isError,
      value: isError ? 'error' : 'empty',
      child: Card(
        color: background,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(effectiveIcon, color: foreground, size: 40),
              const SizedBox(height: AppSpacing.medium),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: foreground),
                textAlign: TextAlign.center,
              ),
              if (message != null) ...[
                const SizedBox(height: AppSpacing.small),
                Text(
                  message!,
                  style: TextStyle(color: foreground),
                  textAlign: TextAlign.center,
                ),
              ],
              if (actionLabel != null) ...[
                const SizedBox(height: AppSpacing.medium),
                Semantics(
                  key: ValueKey<String>(resolvedActionId!.value),
                  identifier: resolvedActionId.value,
                  label: actionLabel,
                  button: true,
                  enabled: onAction != null,
                  onTap: onAction,
                  excludeSemantics: true,
                  child: OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Empty or error', type: StateCard, path: '[Components]')
Widget stateCardUseCase(BuildContext context) {
  final hasAction = context.knobs.boolean(label: 'Action', initialValue: true);
  return StateCard(
    semanticId: const SemanticId('catalog.state-card'),
    variant: context.knobs.object.dropdown<StateCardVariant>(
      label: 'Variant',
      options: StateCardVariant.values,
      initialOption: StateCardVariant.empty,
    ),
    title: context.knobs.string(label: 'Title', initialValue: 'No items yet'),
    message: context.knobs.stringOrNull(label: 'Message', initialValue: 'Items will appear here after they are added.'),
    actionLabel: hasAction ? context.knobs.string(label: 'Action label', initialValue: 'Retry') : null,
    actionSemanticId: hasAction ? const SemanticId('catalog.state-card.action') : null,
    onAction: hasAction ? () {} : null,
  );
}
