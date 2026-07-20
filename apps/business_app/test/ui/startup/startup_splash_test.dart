import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/config/app_config.dart';
import 'package:fl_app/ui/core/automation/automation_ids.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('retryable startup failure remains on Splash and retry completes bootstrap', (tester) async {
    var attempts = 0;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          startupConfigurationLoaderProvider.overrideWithValue(() async {
            attempts++;
            if (attempts == 1) throw StateError('fixture unavailable');
            return _configuration;
          }),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(ScreenAutomationIds.splash.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(SplashAutomationIds.error.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(SplashAutomationIds.retry.value), findsOneWidget);
    final status = tester.widget<Semantics>(find.bySemanticsIdentifier(SplashAutomationIds.status.value));
    expect(status.properties.value, contains('failure=unknown'));

    await tester.tap(find.bySemanticsIdentifier(SplashAutomationIds.retry.value));
    await tester.pumpAndSettle();

    expect(attempts, 2);
    expect(find.bySemanticsIdentifier(ScreenAutomationIds.login.value), findsOneWidget);
  });

  testWidgets('invalid configuration is classified as fatal without retry', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          splashDelayProvider.overrideWithValue(Duration.zero),
          startupConfigurationLoaderProvider.overrideWithValue(
            () async => throw const FormatException('invalid fixture configuration'),
          ),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.bySemanticsIdentifier(SplashAutomationIds.error.value), findsOneWidget);
    expect(find.bySemanticsIdentifier(SplashAutomationIds.retry.value), findsNothing);
    final status = tester.widget<Semantics>(find.bySemanticsIdentifier(SplashAutomationIds.status.value));
    expect(status.properties.value, contains('failure=invalidConfiguration'));
  });
}

final _configuration = AppConfig(
  flavor: AppFlavor.dev,
  apiBaseUrl: Uri.parse('https://example.invalid'),
  auth0Domain: 'example.invalid',
  auth0ClientId: 'client',
);
