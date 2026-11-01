import 'dart:async';

import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/config/app_config.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/ui/core/automation/semantic_ids.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/gauge_evidence.dart';

void main() {
  testWidgets('bootstrap uses the shared session loading screen', (tester) async {
    final configuration = Completer<AppConfig>();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [startupConfigurationLoaderProvider.overrideWithValue(() => configuration.future)],
        child: const App(),
      ),
    );
    await tester.pump();

    expect(find.bySemanticsIdentifier(LoginSemanticIds.sessionLoading.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.startupFailure.value), findsNothing);

    configuration.complete(_configuration);
    await tester.pumpAndSettle();
    expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsOneWidget);
  });

  testWidgets('retryable startup failure offers recovery and retry completes bootstrap', (tester) async {
    await withGaugeEvidence(tester, (capture) async {
      var attempts = 0;
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            startupConfigurationLoaderProvider.overrideWithValue(() async {
              attempts++;
              if (attempts == 1) throw StateError('fixture unavailable');
              return _configuration;
            }),
          ],
          child: gaugeEvidenceBoundary(const App()),
        ),
      );
      await tester.pumpAndSettle();
      await capture('screen');

      expect(find.bySemanticsIdentifier(ScreenSemanticIds.startupFailure.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(StartupFailureSemanticIds.error.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(StartupFailureSemanticIds.retry.value), findsOneWidget);
      expect(find.text('Service unavailable'), findsOneWidget);

      await tester.tap(find.bySemanticsIdentifier(StartupFailureSemanticIds.retry.value));
      await tester.pumpAndSettle();
      await capture('screen');

      expect(attempts, 2);
      expect(find.bySemanticsIdentifier(ScreenSemanticIds.login.value), findsOneWidget);
    });
  });

  testWidgets('invalid configuration is classified as fatal without retry', (tester) async {
    await withGaugeEvidence(tester, (capture) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            startupConfigurationLoaderProvider.overrideWithValue(
              () async => throw const FormatException('invalid fixture configuration'),
            ),
          ],
          child: gaugeEvidenceBoundary(const App()),
        ),
      );
      await tester.pumpAndSettle();
      await capture('screen');

      expect(find.bySemanticsIdentifier(StartupFailureSemanticIds.error.value), findsOneWidget);
      expect(find.bySemanticsIdentifier(StartupFailureSemanticIds.retry.value), findsNothing);
      expect(find.text('Could not start the app'), findsOneWidget);
    });
  });
}

final _configuration = AppConfig(
  flavor: AppFlavor.dev,
  apiBaseUrl: Uri.parse('https://example.invalid'),
  auth0Domain: 'example.invalid',
  auth0ClientId: 'client',
);
