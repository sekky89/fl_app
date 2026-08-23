import 'package:flutter/material.dart';

import '../foundations/app_tokens.dart';
import '../automation/semantic_id.dart';

/// A presentational, application-blocking surface.
///
/// Queueing, priorities, localization, and business decisions intentionally
/// remain outside the design system.
class BlockingOverlay extends StatelessWidget {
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

  final SemanticId semanticId;
  final String title;
  final String message;
  final String primaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final SemanticId primaryActionSemanticId;
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;
  final SemanticId? secondaryActionSemanticId;

  @override
  Widget build(BuildContext context) {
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
                                key: ValueKey<String>(secondaryActionSemanticId!.value),
                                identifier: secondaryActionSemanticId!.value,
                                label: secondaryActionLabel!,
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
