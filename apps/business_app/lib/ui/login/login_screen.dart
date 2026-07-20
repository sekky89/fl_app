import 'package:design_system/design_system.dart';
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
            padding: const EdgeInsets.all(AppSpacing.large),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xLarge),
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
                      const SizedBox(height: AppSpacing.large),
                      Text(
                        l10n.loginTitle,
                        style: Theme.of(context).textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.small),
                      Text(l10n.loginDescription, textAlign: TextAlign.center),
                      const SizedBox(height: AppSpacing.large),
                      AppButton(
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
            const AppLoadingIndicator(automationId: LoginAutomationIds.sessionLoading, size: 40),
            const SizedBox(height: AppSpacing.medium),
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
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppStateCard(
                  automationId: LoginAutomationIds.error,
                  actionAutomationId: FeedbackAutomationIds.errorRetry,
                  variant: AppStateCardVariant.error,
                  title: l10n.configurationError,
                  actionLabel: l10n.retry,
                  onAction: ref.read(sessionControllerProvider.notifier).login,
                ),
                const SizedBox(height: AppSpacing.medium),
                AppButton(
                  automationId: LoginAutomationIds.configurationLogout,
                  label: l10n.logout,
                  variant: AppButtonVariant.secondary,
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
