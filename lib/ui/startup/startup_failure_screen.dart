import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Presents recovery actions only when application startup fails.
class StartupFailureScreen extends ConsumerWidget {
  /// Creates startup failure feedback for the current bootstrap attempt.
  const StartupFailureScreen({required this.failure, super.key});

  /// Failure that determines the available recovery actions.
  final StartupFailure failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final retryable = failure.retryable;
    return Scaffold(
      body: Semantics(
        identifier: ScreenSemanticIds.startupFailure.value,
        container: true,
        liveRegion: true,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(ds.AppSpacing.medium),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ds.StateCard(
                    semanticId: StartupFailureSemanticIds.error,
                    actionSemanticId: retryable ? StartupFailureSemanticIds.retry : null,
                    variant: ds.StateCardVariant.error,
                    title: retryable ? l10n.globalServiceUnavailableTitle : l10n.globalFatalInitializationTitle,
                    message: retryable ? l10n.globalServiceUnavailableMessage : l10n.globalFatalInitializationMessage,
                    actionLabel: retryable ? l10n.retry : null,
                    onAction: retryable
                        ? () => unawaited(ref.read(bootstrapStoreProvider.notifier).retryBootstrap())
                        : null,
                  ),
                  if (failure.canSignOut) ...[
                    const SizedBox(height: ds.AppSpacing.medium),
                    Semantics(
                      identifier: StartupFailureSemanticIds.signOut.value,
                      label: l10n.logout,
                      button: true,
                      onTap: () => unawaited(ref.read(bootstrapStoreProvider.notifier).signOutAfterBootstrapFailure()),
                      excludeSemantics: true,
                      child: OutlinedButton(
                        onPressed: () =>
                            unawaited(ref.read(bootstrapStoreProvider.notifier).signOutAfterBootstrapFailure()),
                        child: Text(l10n.logout),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
