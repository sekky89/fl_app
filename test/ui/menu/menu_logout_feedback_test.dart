import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/l10n/app_localizations_delegates.dart';
import 'package:fl_app/ui/menu/screens/menu/menu_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/fixture_session_repository.dart';

void main() {
  testWidgets('failed logout keeps the menu and shows a retryable message', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MenuScreen(
            configuration: fixtureSessionConfiguration,
            onOpenRoute: ({required routeId, pathParameters = const [], queryParameters = const []}) {},
            onLogoutRequested: () async => false,
          ),
        ),
      ),
    );

    await tester.tap(find.byTooltip('Sign out'));
    await tester.pump();

    expect(find.text('Could not sign out. Please try again.'), findsOneWidget);
    expect(find.text('Choose a workflow to begin.'), findsOneWidget);
  });
}
