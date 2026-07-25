import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_tokens.dart';
import '../automation/automation_id.dart';
import 'app_button.dart';

enum AppStateCardVariant { empty, error }

/// A non-blocking empty or error state suitable for lists and content areas.
class AppStateCard extends StatelessWidget {
  const AppStateCard({
    required this.automationId,
    required this.variant,
    required this.title,
    this.message,
    this.actionLabel,
    this.actionAutomationId,
    this.onAction,
    this.icon,
    super.key,
  }) : assert(
         (actionLabel == null) == (onAction == null),
         'actionLabel and onAction must either both be provided or both be omitted.',
       ),
       assert(
         (actionLabel == null) == (actionAutomationId == null),
         'actionAutomationId is required exactly when an action is present.',
       );

  final AutomationId automationId;
  final AppStateCardVariant variant;
  final String title;
  final String? message;
  final String? actionLabel;
  final AutomationId? actionAutomationId;
  final VoidCallback? onAction;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isError = variant == AppStateCardVariant.error;
    final foreground = isError ? colorScheme.onErrorContainer : colorScheme.onSurfaceVariant;
    final background = isError ? colorScheme.errorContainer : colorScheme.surfaceContainerHighest;
    final effectiveIcon = icon ?? (isError ? Icons.error_outline : Icons.inbox_outlined);

    return Semantics(
      key: ValueKey<String>(automationId.value),
      identifier: automationId.value,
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
                AppButton(
                  automationId: actionAutomationId!,
                  label: actionLabel!,
                  onPressed: onAction,
                  variant: AppButtonVariant.secondary,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

@widgetbook.UseCase(name: 'Empty or error', type: AppStateCard)
Widget appStateCardUseCase(BuildContext context) {
  final hasAction = context.knobs.boolean(label: 'Action', initialValue: true);
  return AppStateCard(
    automationId: const AutomationId('catalog.state-card'),
    variant: context.knobs.object.dropdown<AppStateCardVariant>(
      label: 'Variant',
      options: AppStateCardVariant.values,
      initialOption: AppStateCardVariant.empty,
    ),
    title: context.knobs.string(label: 'Title', initialValue: 'No items yet'),
    message: context.knobs.stringOrNull(label: 'Message', initialValue: 'Items will appear here after they are added.'),
    actionLabel: hasAction ? context.knobs.string(label: 'Action label', initialValue: 'Retry') : null,
    actionAutomationId: hasAction ? const AutomationId('catalog.state-card.action') : null,
    onAction: hasAction ? () {} : null,
  );
}
