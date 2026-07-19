import 'package:fl_app/app.dart';
import 'package:fl_app/bootstrap/marionette_bootstrap.dart';
import 'package:fl_app/core/logging/app_logging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  initializeAppBinding();
  final logging = kDebugMode ? AppLogging.create() : null;
  logging?.installFlutterErrorHandlers();

  runApp(
    ProviderScope(
      observers: [if (logging != null) logging.providerObserver],
      overrides: [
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
