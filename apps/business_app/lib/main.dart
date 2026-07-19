import 'package:fl_app/app.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/bootstrap/marionette_bootstrap.dart';
import 'package:fl_app/core/feedback/user_feedback_factory.dart';
import 'package:fl_app/core/logging/app_logging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';

Future<void> main() async {
  initializeAppBinding();
  final logging = kDebugMode ? AppLogging.create() : null;
  logging?.installFlutterErrorHandlers();
  final feedback = createUserFeedbackServices();
  await feedback.audio.initialize();

  runApp(
    ProviderScope(
      observers: [if (logging != null) logging.providerObserver],
      overrides: [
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
