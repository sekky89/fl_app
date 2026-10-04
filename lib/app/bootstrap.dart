// Auth0Configuration is an immutable, value-equal startup snapshot and is a stable family key.
// ignore_for_file: provider_parameters

import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/composition/auth/auth0_composition_providers.dart';
import 'package:fl_app/app/composition/core/app_config_provider.dart';
import 'package:fl_app/app/composition/feedback/user_feedback_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/app/composition/session/session_providers.dart';
import 'package:fl_app/app/config/platform_app_config_loader.dart';
import 'package:fl_app/app/locale/app_locale_provider.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:fl_app/infrastructure/api/api_client_factory.dart';
import 'package:fl_app/infrastructure/auth/auth0_configuration.dart';
import 'package:fl_app/infrastructure/feedback/user_feedback_factory.dart';
import 'package:fl_app/infrastructure/logging/app_logging.dart';
import 'package:fl_app/infrastructure/logging/crashlytics_release_telemetry.dart';
import 'package:fl_app/infrastructure/session/api_session_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:marionette_flutter/marionette_flutter.dart';
import 'package:riverpod_devtools/riverpod_devtools.dart';

/// Initializes platform bindings, telemetry, and services before mounting the app.
///
/// [configLoader] supplies the environment configuration used during startup.
Future<void> bootstrap({AppConfigLoader configLoader = const PlatformAppConfigLoader()}) async {
  if (kDebugMode) {
    MarionetteBinding.ensureInitialized();
  } else {
    WidgetsFlutterBinding.ensureInitialized();
  }
  final logging = kDebugMode ? AppLogging.create() : null;
  final releaseTelemetry = await ReleaseTelemetryRecorder.initialize(
    initializeSink: kReleaseMode ? initializeCrashlyticsReleaseTelemetry : () async => const NoopReleaseTelemetrySink(),
  );
  if (logging case final developmentLogging?) {
    developmentLogging.installFlutterErrorHandlers(releaseTelemetry: releaseTelemetry);
  } else {
    installReleaseFlutterErrorHandlers(releaseTelemetry);
  }
  final feedback = createUserFeedbackServices();

  runApp(
    ProviderScope(
      observers: [
        if (kDebugMode) RiverpodDevToolsObserver(),
        if (logging != null) createDevelopmentProviderObserver(logging.talker),
      ],
      overrides: [
        startupConfigurationLoaderProvider.overrideWithValue(configLoader.load),
        startupAuthenticationServiceResolverProvider.overrideWith(
          (ref) =>
              (configuration) => ref.read(
                auth0AuthenticationServiceProvider(
                  Auth0Configuration(
                    domain: configuration.auth0Domain,
                    clientId: configuration.auth0ClientId,
                    audience: configuration.auth0Audience,
                    organizationId: configuration.auth0OrganizationId,
                  ),
                ),
              ),
        ),
        startupAuthenticationServiceProvider.overrideWith((ref) {
          final configuration = ref.watch(appConfigProvider);
          return ref.watch(
            auth0AuthenticationServiceProvider(
              Auth0Configuration(
                domain: configuration.auth0Domain,
                clientId: configuration.auth0ClientId,
                audience: configuration.auth0Audience,
                organizationId: configuration.auth0OrganizationId,
              ),
            ),
          );
        }),
        sessionRepositoryResolverProvider.overrideWith(
          (ref) => (configuration) => ApiSessionRepository(
            clientFactory: ApiClientFactory(
              logger: ref.read(appLoggerProvider),
              accessToken: ref.read(startupAuthenticationServiceResolverProvider)(configuration).accessToken,
            ),
            baseUrl: configuration.apiBaseUrl.toString(),
            acceptLanguage: () => ref.read(appLocaleControllerProvider).acceptLanguage,
          ),
        ),
        startupRequiredSdkInitializerProvider.overrideWith((ref) => ref.read(audioFeedbackServiceProvider).initialize),
        audioFeedbackServiceProvider.overrideWith((ref) {
          ref.onDispose(feedback.audio.dispose);
          return feedback.audio;
        }),
        hapticFeedbackServiceProvider.overrideWithValue(feedback.haptic),
        if (logging != null) appLoggerProvider.overrideWithValue(logging.logger),
        if (logging == null) appLoggerProvider.overrideWithValue(ReleaseTelemetryAppLogger(releaseTelemetry)),
        if (logging != null) navigatorObserversProvider.overrideWithValue([logging.routeObserver]),
        if (logging != null) developmentDioDiagnosticsProvider.overrideWithValue(logging.dioDiagnostics),
      ],
      child: const App(),
    ),
  );
}
