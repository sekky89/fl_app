import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Presents startup progress and recovery actions before session navigation.
class SplashScreen extends ConsumerWidget {
  /// Creates the startup progress and recovery screen.
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionViewProvider);
    final state = session is SessionSplash ? session : const SessionSplash();
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Semantics(
        identifier: ScreenSemanticIds.splash.value,
        container: true,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(ds.AppSpacing.large),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.qr_code_scanner_rounded, size: 72, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: ds.AppSpacing.medium),
                  Text(l10n.appTitle, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                  const SizedBox(height: ds.AppSpacing.large),
                  Semantics(
                    identifier: SplashSemanticIds.status.value,
                    value: _startupStatusLabel(l10n, state),
                    liveRegion: true,
                    child: state.failure != null
                        ? _StartupFailureContent(failure: state.failure!)
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const ds.LoadingIndicator(semanticId: SplashSemanticIds.loading),
                              const SizedBox(height: ds.AppSpacing.medium),
                              Text(l10n.loadingSession, textAlign: TextAlign.center),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _StartupFailureContent extends ConsumerWidget {
  const _StartupFailureContent({required this.failure});

  final StartupFailure failure;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final retryable = failure.retryable;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ds.StateCard(
          semanticId: SplashSemanticIds.error,
          actionSemanticId: retryable ? SplashSemanticIds.retry : null,
          variant: ds.StateCardVariant.error,
          title: retryable ? l10n.globalServiceUnavailableTitle : l10n.globalFatalInitializationTitle,
          message: retryable ? l10n.globalServiceUnavailableMessage : l10n.globalFatalInitializationMessage,
          actionLabel: retryable ? l10n.retry : null,
          onAction: retryable ? () => unawaited(ref.read(bootstrapStoreProvider.notifier).retryBootstrap()) : null,
        ),
        if (failure.canSignOut) ...[
          const SizedBox(height: ds.AppSpacing.medium),
          Semantics(
            key: ValueKey<String>(SplashSemanticIds.signOut.value),
            identifier: SplashSemanticIds.signOut.value,
            label: l10n.logout,
            button: true,
            onTap: () => unawaited(ref.read(bootstrapStoreProvider.notifier).signOutAfterBootstrapFailure()),
            excludeSemantics: true,
            child: OutlinedButton(
              onPressed: () => unawaited(ref.read(bootstrapStoreProvider.notifier).signOutAfterBootstrapFailure()),
              child: Text(l10n.logout),
            ),
          ),
        ],
      ],
    );
  }
}

String _startupStatusLabel(AppLocalizations l10n, SessionSplash state) => state.failure == null
    ? l10n.loadingSession
    : state.failure!.retryable
    ? l10n.globalServiceUnavailableTitle
    : l10n.globalFatalInitializationTitle;
