import 'package:design_system/src/automation/semantic_id.dart';
import 'package:design_system/src/foundations/app_tokens.dart';
import 'package:material_ui/material_ui.dart';
// Dev-only catalog support; Widgetbook remains a package dev dependency.
// ignore: depend_on_referenced_packages
import 'package:widgetbook/widgetbook.dart';
// Catalog metadata stays in dev dependencies and is excluded from production exports.
// ignore: depend_on_referenced_packages
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

/// A presentational, application-blocking surface.
///
/// Queueing, priorities, localization, and business decisions intentionally
/// remain outside the design system.
class BlockingOverlay extends StatelessWidget {
  /// Creates a blocking surface; optional secondary action values must agree.
  const BlockingOverlay({
    required this.semanticId,
    required this.title,
    required this.message,
    required this.primaryActionLabel,
    required this.onPrimaryAction,
    required this.primaryActionSemanticId,
    this.secondaryActionLabel,
    this.onSecondaryAction,
    this.secondaryActionSemanticId,
    super.key,
  }) : assert(
         (secondaryActionLabel == null) == (onSecondaryAction == null),
         'secondaryActionLabel and onSecondaryAction must both be supplied or omitted.',
       ),
       assert(
         (secondaryActionLabel == null) == (secondaryActionSemanticId == null),
         'secondaryActionSemanticId is required exactly when a secondary action is present.',
       );

  /// Stable identifier exposed to accessibility and automation tools.
  final SemanticId semanticId;

  /// Caller-provided heading; localization belongs to the caller.
  final String title;

  /// Caller-provided supporting text rendered below the heading.
  final String message;

  /// Visible text for the primary action.
  final String primaryActionLabel;

  /// Primary handler; null renders the action disabled.
  final VoidCallback? onPrimaryAction;

  /// Stable identifier of the primary action.
  final SemanticId primaryActionSemanticId;

  /// Secondary action text; requires its handler and identifier together.
  final String? secondaryActionLabel;

  /// Optional secondary handler supplied with its label and identifier.
  final VoidCallback? onSecondaryAction;

  /// Stable identifier supplied when a secondary action is present.
  final SemanticId? secondaryActionSemanticId;

  @override
  Widget build(BuildContext context) {
    final resolvedActionId = secondaryActionSemanticId;
    return Semantics(
      identifier: semanticId.value,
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
                              Semantics(
                                key: ValueKey<String>(resolvedActionId!.value),
                                identifier: resolvedActionId.value,
                                label: secondaryActionLabel,
                                button: true,
                                enabled: onSecondaryAction != null,
                                onTap: onSecondaryAction,
                                excludeSemantics: true,
                                child: SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton(
                                    onPressed: onSecondaryAction,
                                    child: Text(secondaryActionLabel!),
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppSpacing.small),
                            ],
                            Semantics(
                              key: ValueKey<String>(primaryActionSemanticId.value),
                              identifier: primaryActionSemanticId.value,
                              label: primaryActionLabel,
                              button: true,
                              enabled: onPrimaryAction != null,
                              onTap: onPrimaryAction,
                              excludeSemantics: true,
                              child: SizedBox(
                                width: double.infinity,
                                child: FilledButton(onPressed: onPrimaryAction, child: Text(primaryActionLabel)),
                              ),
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

/// Widgetbook entry point for exercising this component under the active theme.
@widgetbook.UseCase(name: 'Actions', type: BlockingOverlay, path: '[Components]')
Widget blockingOverlayUseCase(BuildContext context) {
  final hasSecondaryAction = context.knobs.boolean(label: 'Secondary action', initialValue: true);
  return BlockingOverlay(
    semanticId: const SemanticId('catalog.blocking-overlay'),
    title: context.knobs.string(label: 'Title', initialValue: 'Update required'),
    message: context.knobs.string(
      label: 'Message',
      initialValue: 'Install the latest version to continue.',
      maxLines: 4,
    ),
    primaryActionLabel: context.knobs.string(label: 'Primary action label', initialValue: 'Update'),
    onPrimaryAction: () {},
    primaryActionSemanticId: const SemanticId('catalog.blocking-overlay.primary'),
    secondaryActionLabel: hasSecondaryAction
        ? context.knobs.string(label: 'Secondary action label', initialValue: 'Later')
        : null,
    onSecondaryAction: hasSecondaryAction ? () {} : null,
    secondaryActionSemanticId: hasSecondaryAction ? const SemanticId('catalog.blocking-overlay.secondary') : null,
  );
}
