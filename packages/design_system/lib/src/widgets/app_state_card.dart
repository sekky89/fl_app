import 'package:flutter/material.dart';
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_tokens.dart';
import '../automation/semantic_id.dart';

enum StateCardVariant { empty, error }

/// A non-blocking empty or error state suitable for lists and content areas.
class StateCard extends StatelessWidget {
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

  final SemanticId semanticId;
  final StateCardVariant variant;
  final String title;
  final String? message;
  final String? actionLabel;
  final SemanticId? actionSemanticId;
  final VoidCallback? onAction;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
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
                  key: ValueKey<String>(actionSemanticId!.value),
                  identifier: actionSemanticId!.value,
                  label: actionLabel!,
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
