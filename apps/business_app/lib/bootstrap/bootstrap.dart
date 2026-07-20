import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/providers/app_config_provider.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/bootstrap/marionette_bootstrap.dart';
import 'package:fl_app/bootstrap/app_config.dart';
import 'package:fl_app/app/feedback/user_feedback_factory.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> bootstrap({AppConfigLoader configLoader = const PlatformAppConfigLoader()}) async {
  initializeAppBinding();
  final config = await configLoader.load();
  final logging = kDebugMode ? AppLogging.create() : null;
  logging?.installFlutterErrorHandlers();
  final feedback = createUserFeedbackServices();
  await feedback.audio.initialize();

  runApp(
    ProviderScope(
      observers: [if (logging != null) logging.providerObserver],
      overrides: [
        appConfigProvider.overrideWithValue(config),
        outboxSessionSyncServiceProvider.overrideWith(createOutboxSessionSyncService),
        audioFeedbackServiceProvider.overrideWithValue(feedback.audio),
        hapticFeedbackServiceProvider.overrideWithValue(feedback.haptic),
        if (logging != null) appLoggerProvider.overrideWithValue(logging.logger),
        if (logging != null) navigatorObserversProvider.overrideWithValue([logging.routeObserver]),
        if (logging != null) developmentDioDiagnosticsProvider.overrideWithValue(logging.dioDiagnostics),
        if (logging != null) appPerformanceLoggerProvider.overrideWithValue(logging.performanceLogger),
        if (logging != null) appIsolateRunnerProvider.overrideWithValue(logging.isolateRunner),
      ],
      child: const App(),
    ),
  );
}
