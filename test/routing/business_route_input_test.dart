import 'package:fl_app/app/composition/receiving/receiving_providers.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/session/session_controller.dart';
import 'package:fl_app/domain/logistics/logistics_models.dart';
import 'package:fl_app/domain/receiving/receiving_repository.dart';
import 'package:fl_app/domain/session/session_configuration.dart';
import 'package:fl_app/l10n/app_localizations.dart';
import 'package:fl_app/l10n/app_localizations_delegates.dart';
import 'package:fl_app/routing/business_screen_registry.dart';
import 'package:fl_app/ui/receiving/screens/work/receiving_work_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fixture_session_repository.dart';

void main() {
  for (final query in [
    'partnerId=1',
    'partnerId=0&candidateId=2',
    'partnerId=-1&candidateId=2',
    'partnerId=1.5&candidateId=2',
    'partnerId=9007199254740992&candidateId=2',
    'partnerId=1&partnerId=2&candidateId=2',
  ]) {
    testWidgets('invalid input is rejected before Repository access: $query', (tester) async {
      final repository = _Repository();
      await _show(tester, repository, '/work?$query');
      expect(find.byType(ReceivingWorkScreen), findsNothing);
      expect(repository.scopes, isEmpty);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('query identifiers create a self-loading typed screen', (tester) async {
    final repository = _Repository();
    await _show(tester, repository, '/work?partnerId=7&candidateId=10');
    final screen = tester.widget<ReceivingWorkScreen>(find.byType(ReceivingWorkScreen));
    expect(screen.partnerId, 7);
    expect(screen.candidateId, 10);
    expect(repository.scopes, [7]);
    expect(find.text('Route-owned item'), findsOneWidget);
  });
}

Future<void> _show(WidgetTester tester, _Repository repository, String location) async {
  final router = GoRouter(
    initialLocation: location,
    routes: [
      buildRegisteredBusinessRoute(
        const RouteDefinition(
          routeId: 'work',
          screenId: 'receiving_work',
          path: '/work',
          presentation: RoutePresentation.page,
          scope: RouteScope.page,
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        receivingRepositoryProvider.overrideWith((ref) => repository),
        sessionViewProvider.overrideWith(
          (ref) => SessionState.ready(
            appConfig: AppConfig(
              flavor: AppFlavor.dev,
              apiBaseUrl: Uri.parse('https://example.test'),
              auth0Domain: 'example.test',
              auth0ClientId: 'test',
            ),
            configuration: fixtureSessionConfiguration,
          ),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

final class _Repository implements ReceivingRepository {
  final List<int> scopes = [];
  @override
  Future<LogisticsMasters> masters() async => const LogisticsMasters();
  @override
  Future<List<LogisticsCandidate>> arrivals(int partnerId) async {
    scopes.add(partnerId);
    return const [
      LogisticsCandidate(
        id: 10,
        voucherId: 1,
        voucherNumber: 'R1',
        itemVariantId: 1,
        itemLabel: 'Route-owned item',
        quantity: 1,
      ),
    ];
  }

  @override
  Never noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('Unexpected dependency call: ${invocation.memberName}');
}
