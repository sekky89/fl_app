import 'package:design_system/design_system.dart' as ds;
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/l10n/app_localizations_delegates.dart';
import 'package:fl_app/routing/app_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Root application widget composing routing, themes, and locale.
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
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
  }
}
