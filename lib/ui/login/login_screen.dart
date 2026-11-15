import 'dart:async';

import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Presents authentication actions and authentication progress.
class LoginScreen extends ConsumerWidget {
  /// Creates the authentication screen with session-owned actions.
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Semantics(
        identifier: ScreenSemanticIds.login.value,
        container: true,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(ds.AppSpacing.large),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(ds.AppSpacing.xLarge),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CircleAvatar(
                        radius: 34,
                        backgroundColor: colors.primaryContainer,
                        foregroundColor: colors.onPrimaryContainer,
                        child: const Icon(Icons.qr_code_scanner_rounded, size: 36),
                      ),
                      const SizedBox(height: ds.AppSpacing.large),
                      Text(
                        l10n.loginTitle,
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: ds.AppSpacing.small),
                      Text(l10n.loginDescription, textAlign: TextAlign.center),
                      if (ref.watch(sessionViewProvider) case SessionUnauthenticated(
                        authenticationFailure: final failure?,
                      )) ...[
                        const SizedBox(height: ds.AppSpacing.medium),
                        ds.StateCard(
                          semanticId: LoginSemanticIds.error,
                          variant: ds.StateCardVariant.error,
                          title: failure == AuthenticationFailureKind.invalidConfiguration
                              ? l10n.globalFatalInitializationTitle
                              : l10n.globalServiceUnavailableTitle,
                          message: failure == AuthenticationFailureKind.invalidConfiguration
                              ? l10n.globalFatalInitializationMessage
                              : l10n.globalServiceUnavailableMessage,
                        ),
                      ],
                      const SizedBox(height: ds.AppSpacing.large),
                      Semantics(
                        key: ValueKey<String>(LoginSemanticIds.submit.value),
                        identifier: LoginSemanticIds.submit.value,
                        label: l10n.loginAction,
                        button: true,
                        onTap: () => unawaited(ref.read(bootstrapStoreProvider.notifier).authenticate()),
                        excludeSemantics: true,
                        child: FilledButton.icon(
                          onPressed: () => unawaited(ref.read(bootstrapStoreProvider.notifier).authenticate()),
                          icon: const Icon(Icons.login),
                          label: Text(l10n.loginAction),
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
    );
  }
}

/// Blocks navigation while the login-session configuration is loaded.
class SessionLoadingScreen extends StatelessWidget {
  /// Creates the blocking session-configuration progress screen.
  const SessionLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ds.LoadingIndicator(semanticId: LoginSemanticIds.sessionLoading, size: 40),
            const SizedBox(height: ds.AppSpacing.medium),
            Text(l10n.loadingSession),
          ],
        ),
      ),
    );
  }
}

/// Presents session-configuration failure and a logout recovery action.
class ConfigurationErrorScreen extends ConsumerWidget {
  /// Creates the session-configuration recovery screen.
  const ConfigurationErrorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(sessionViewProvider);
    Future<void> logout() async {
      final completed = await ref.read(bootstrapStoreProvider.notifier).logout();
      if (!completed && context.mounted) {
        ds.showSnackbar(context: context, semanticId: FeedbackSemanticIds.error, message: l10n.logoutFailed);
      }
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(ds.AppSpacing.medium),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ds.StateCard(
                  semanticId: LoginSemanticIds.error,
                  actionSemanticId: FeedbackSemanticIds.errorRetry,
                  variant: ds.StateCardVariant.error,
                  title: session is SessionLoadError && session.kind == SessionLoadFailureKind.unavailable
                      ? l10n.globalServiceUnavailableTitle
                      : l10n.configurationError,
                  actionLabel: l10n.retry,
                  onAction: () {
                    if (ref.read(bootstrapStoreProvider) case BootstrapAuthenticated()) {
                      ref.read(loginSessionStoreProvider.notifier).retrySessionLoad();
                    }
                  },
                ),
                const SizedBox(height: ds.AppSpacing.medium),
                Semantics(
                  key: ValueKey<String>(LoginSemanticIds.configurationLogout.value),
                  identifier: LoginSemanticIds.configurationLogout.value,
                  label: l10n.logout,
                  button: true,
                  onTap: () => unawaited(logout()),
                  excludeSemantics: true,
                  child: OutlinedButton(onPressed: () => unawaited(logout()), child: Text(l10n.logout)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
