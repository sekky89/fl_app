import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Semantics(
        identifier: ScreenAutomationIds.login.value,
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
                      const SizedBox(height: ds.AppSpacing.large),
                      ds.Button(
                        automationId: LoginAutomationIds.submit,
                        label: l10n.loginAction,
                        leading: const Icon(Icons.login),
                        expand: true,
                        onPressed: ref.read(sessionControllerProvider.notifier).login,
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

class SessionLoadingScreen extends StatelessWidget {
  const SessionLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ds.LoadingIndicator(automationId: LoginAutomationIds.sessionLoading, size: 40),
            const SizedBox(height: ds.AppSpacing.medium),
            Text(l10n.loadingSession),
          ],
        ),
      ),
    );
  }
}

class ConfigurationErrorScreen extends ConsumerWidget {
  const ConfigurationErrorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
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
                  automationId: LoginAutomationIds.error,
                  actionAutomationId: FeedbackAutomationIds.errorRetry,
                  variant: ds.StateCardVariant.error,
                  title: l10n.configurationError,
                  actionLabel: l10n.retry,
                  onAction: ref.read(sessionControllerProvider.notifier).login,
                ),
                const SizedBox(height: ds.AppSpacing.medium),
                ds.Button(
                  automationId: LoginAutomationIds.configurationLogout,
                  label: l10n.logout,
                  variant: ds.ButtonVariant.secondary,
                  onPressed: ref.read(sessionControllerProvider.notifier).logout,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
