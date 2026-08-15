import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_tokens.dart';
import '../automation/automation_id.dart';

enum AppButtonVariant { primary, secondary, destructive }

/// The standard application action button.
///
/// [automationId] is stable and locale-independent. A loading button is
/// disabled until the caller supplies [isLoading] as false again.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.automationId,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.leading,
    this.expand = false,
    super.key,
  });

  final AutomationId automationId;
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final Widget? leading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;
    final child = AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      child: isLoading
          ? const SizedBox.square(
              key: ValueKey<String>('loading'),
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            )
          : Row(
              key: const ValueKey<String>('label'),
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[
                  leading!,
                  const SizedBox(width: AppSpacing.small),
                ],
                Flexible(child: Text(label, textAlign: TextAlign.center)),
              ],
            ),
    );
    const style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll<Size>(Size(48, 48)),
      shape: WidgetStatePropertyAll<OutlinedBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(AppRadii.medium)),
        ),
      ),
    );
    final button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: effectiveOnPressed,
        style: style,
        child: child,
      ),
      AppButtonVariant.destructive => FilledButton(
        onPressed: effectiveOnPressed,
        style: style.merge(
          FilledButton.styleFrom(
            backgroundColor: Theme.of(context).colorScheme.error,
            foregroundColor: Theme.of(context).colorScheme.onError,
          ),
        ),
        child: child,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: effectiveOnPressed,
        style: style,
        child: child,
      ),
    };

    return Semantics(
      key: ValueKey<String>(automationId.value),
      identifier: automationId.value,
      label: label,
      value: isLoading
          ? 'loading'
          : (effectiveOnPressed == null ? 'disabled' : 'idle'),
      button: true,
      enabled: effectiveOnPressed != null,
      onTap: effectiveOnPressed,
      child: ExcludeSemantics(
        child: SizedBox(width: expand ? double.infinity : null, child: button),
      ),
    );
  }
}

@widgetbook.UseCase(name: 'Playground', type: AppButton)
Widget appButtonPlayground(BuildContext context) => AppButton(
  automationId: const AutomationId('catalog.app-button'),
  label: context.knobs.string(label: 'Label', initialValue: 'Label'),
  onPressed: context.knobs.boolean(label: 'Enabled', initialValue: true)
      ? () {}
      : null,
  variant: context.knobs.object.dropdown<AppButtonVariant>(
    label: 'Variant',
    options: AppButtonVariant.values,
    initialOption: AppButtonVariant.primary,
  ),
  isLoading: context.knobs.boolean(label: 'Loading', initialValue: false),
  leading: context.knobs.boolean(label: 'Leading icon', initialValue: false)
      ? const Icon(Icons.widgets_outlined)
      : null,
  expand: context.knobs.boolean(label: 'Expand', initialValue: false),
);
