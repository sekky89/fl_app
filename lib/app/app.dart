import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:fl_app/ui/core/ui/app_overlay_host.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Root application widget composing routing, themes, locale, and global feedback.
class App extends ConsumerWidget {
  /// Creates the application presentation root.
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final appLocale = ref.watch(appLocaleControllerProvider);
    return AppLocaleBinding(
      child: MaterialApp.router(
        locale: appLocale.locale,
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        theme: ds.AppTheme.light(),
        darkTheme: ds.AppTheme.dark(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => AppOverlayHost(child: child ?? const SizedBox.shrink()),
        routerConfig: router,
      ),
    );
  }
}
