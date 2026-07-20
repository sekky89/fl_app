import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/ui/menu/menu_screen.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StartupScreen extends ConsumerStatefulWidget {
  const StartupScreen({super.key});
  @override
  ConsumerState<StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends ConsumerState<StartupScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(Future<void>.microtask(ref.read(sessionControllerProvider.notifier).bootstrap));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sessionControllerProvider);
    return switch (state.status) {
      SessionStatus.splash => const _BrandSplash(),
      SessionStatus.unauthenticated => const _LoginView(),
      SessionStatus.loading => const _SessionLoadingView(),
      SessionStatus.ready => _LoginSessionHost(configuration: state.configuration!),
      SessionStatus.configurationError => const _ConfigurationErrorView(),
    };
  }
}

class _LoginSessionHost extends ConsumerStatefulWidget {
  const _LoginSessionHost({required this.configuration});

  final SessionConfiguration configuration;

  @override
  ConsumerState<_LoginSessionHost> createState() => _LoginSessionHostState();
}

class _LoginSessionHostState extends ConsumerState<_LoginSessionHost> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(
        () => ref.read(outboxSessionSyncViewModelProvider(widget.configuration.currentUser.userId).notifier).start(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(outboxSessionSyncViewModelProvider(widget.configuration.currentUser.userId));
    return MenuScreen(configuration: widget.configuration);
  }
}

class _BrandSplash extends StatelessWidget {
  const _BrandSplash();
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Semantics(
      identifier: 'screen.splash',
      container: true,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.qr_code_scanner_rounded, size: 72, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: AppSpacing.medium),
            Text('FieldFlow', style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
    ),
  );
}

class _LoginView extends ConsumerWidget {
  const _LoginView();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: Semantics(
        identifier: 'screen.login',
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
                        automationId: 'login.submit',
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

class _SessionLoadingView extends StatelessWidget {
  const _SessionLoadingView();
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppLoadingIndicator(automationId: 'session.loading', size: 40),
            const SizedBox(height: AppSpacing.medium),
            Text(l10n.loadingSession),
          ],
        ),
      ),
    );
  }
}

class _ConfigurationErrorView extends ConsumerWidget {
  const _ConfigurationErrorView();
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
                  automationId: 'session.configuration_error',
                  variant: AppStateCardVariant.error,
                  title: l10n.configurationError,
                  actionLabel: l10n.retry,
                  onAction: ref.read(sessionControllerProvider.notifier).login,
                ),
                const SizedBox(height: AppSpacing.medium),
                Semantics(
                  identifier: 'session.configuration_error.logout',
                  button: true,
                  child: TextButton(
                    onPressed: ref.read(sessionControllerProvider.notifier).logout,
                    child: Text(l10n.logout),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
