import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import '../foundations/app_tokens.dart';
import '../automation/automation_id.dart';
import 'app_button.dart';

/// A presentational, application-blocking surface.
///
/// Queueing, priorities, localization, and business decisions intentionally
/// remain outside the design system.
class AppBlockingOverlay extends StatelessWidget {
  const AppBlockingOverlay({
    required this.automationId,
    required this.title,
    required this.message,
    required this.primaryActionLabel,
    required this.onPrimaryAction,
    required this.primaryActionAutomationId,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.secondaryActionAutomationId,
    super.key,
  }) : assert(
         (secondaryActionLabel == null) == (onSecondaryAction == null),
         'secondaryActionLabel and onSecondaryAction must both be supplied or omitted.',
       ),
       assert(
         (secondaryActionLabel == null) == (secondaryActionAutomationId == null),
         'secondaryActionAutomationId is required exactly when a secondary action is present.',
       );

  final AutomationId automationId;
  final String title;
  final String message;
  final String primaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final AutomationId primaryActionAutomationId;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;
  final AutomationId? secondaryActionAutomationId;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      identifier: automationId.value,
      container: true,
      explicitChildNodes: true,
      scopesRoute: true,
      namesRoute: true,
      label: title,
      child: Stack(
        children: [
          const Positioned.fill(child: ModalBarrier(dismissible: false, color: Colors.black54)),
          Positioned.fill(
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.large),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Material(
                      color: Theme.of(context).colorScheme.surface,
                      elevation: 8,
                      borderRadius: BorderRadius.circular(AppRadii.large),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.large),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(title, style: Theme.of(context).textTheme.headlineSmall),
                            const SizedBox(height: AppSpacing.medium),
                            Text(message),
                            const SizedBox(height: AppSpacing.large),
                            if (secondaryActionLabel != null) ...[
                              AppButton(
                                automationId: secondaryActionAutomationId!,
                                label: secondaryActionLabel!,
                                onPressed: onSecondaryAction,
                                variant: AppButtonVariant.secondary,
                                expand: true,
                              ),
                              const SizedBox(height: AppSpacing.small),
                            ],
                            AppButton(
                              automationId: primaryActionAutomationId,
                              label: primaryActionLabel,
                              onPressed: onPrimaryAction,
                              expand: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

@widgetbook.UseCase(name: 'Actions', type: AppBlockingOverlay)
Widget appBlockingOverlayUseCase(BuildContext context) {
  final hasSecondaryAction = context.knobs.boolean(label: 'Secondary action', initialValue: true);
  return AppBlockingOverlay(
    automationId: const AutomationId('catalog.blocking-overlay'),
    title: context.knobs.string(label: 'Title', initialValue: 'Update required'),
    message: context.knobs.string(
      label: 'Message',
      initialValue: 'Install the latest version to continue.',
      maxLines: 4,
    ),
    primaryActionLabel: context.knobs.string(label: 'Primary action label', initialValue: 'Update'),
    onPrimaryAction: () {},
    primaryActionAutomationId: const AutomationId('catalog.blocking-overlay.primary'),
    secondaryActionLabel: hasSecondaryAction
        ? context.knobs.string(label: 'Secondary action label', initialValue: 'Later')
        : null,
    onSecondaryAction: hasSecondaryAction ? () {} : null,
    secondaryActionAutomationId: hasSecondaryAction ? const AutomationId('catalog.blocking-overlay.secondary') : null,
  );
}
