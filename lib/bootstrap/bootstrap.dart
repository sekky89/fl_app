import 'package:fl_app/app/app.dart';
import 'package:fl_app/app/outbox/outbox_storage_recovery_controller.dart';
import 'package:fl_app/app/providers/outbox_composition_providers.dart';
import 'package:fl_app/app/providers/inventory_submission_providers.dart';
import 'package:fl_app/app/providers/user_feedback_providers.dart';
import 'package:fl_app/app/startup/startup_providers.dart';
import 'package:fl_app/data/logging/crashlytics_release_telemetry.dart';
import 'package:fl_app/bootstrap/marionette_bootstrap.dart';
import 'package:fl_app/bootstrap/app_config.dart';
import 'package:fl_app/app/feedback/user_feedback_factory.dart';
import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/app/logging/development_trace_logging.dart';
import 'package:fl_app/domain/outbox/outbox_storage_integrity.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/ui/outbox/view_models/outbox_session_sync_view_model.dart';
import 'package:fl_app/ui/inventory/view_models/inventory_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_devtools/riverpod_devtools.dart';

Future<void> bootstrap({AppConfigLoader configLoader = const PlatformAppConfigLoader()}) async {
  initializeAppBinding();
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
      observers: [if (kDebugMode) RiverpodDevToolsObserver(), if (logging != null) logging.providerObserver],
      overrides: [
        startupConfigurationLoaderProvider.overrideWithValue(configLoader.load),
        startupOutboxInitializerProvider.overrideWith(
          (ref) => () async {
            final healthy = await ref.read(outboxStorageRecoveryControllerProvider.notifier).check();
            if (healthy) return;
            final failure = ref.read(outboxStorageRecoveryControllerProvider).failure;
            throw OutboxStorageIntegrityException(
              failure == OutboxStorageRecoveryFailure.corrupt
                  ? OutboxStorageIntegrityFailure.corrupt
                  : OutboxStorageIntegrityFailure.unavailable,
            );
          },
        ),
        startupRequiredSdkInitializerProvider.overrideWith((ref) => ref.read(audioFeedbackServiceProvider).initialize),
        outboxSessionSyncServiceProvider.overrideWith(createOutboxSessionSyncService),
        submitInventoryUseCaseProvider.overrideWith((ref) => ref.watch(inventorySubmissionUseCaseProvider)),
        inventorySubmissionContextProvider.overrideWith(
          (ref) => ref.watch(configuredInventorySubmissionContextProvider),
        ),
        audioFeedbackServiceProvider.overrideWith((ref) {
          ref.onDispose(feedback.audio.dispose);
          return feedback.audio;
        }),
        hapticFeedbackServiceProvider.overrideWithValue(feedback.haptic),
        if (logging != null) appLoggerProvider.overrideWithValue(logging.logger),
        if (logging == null) appLoggerProvider.overrideWithValue(ReleaseTelemetryAppLogger(releaseTelemetry)),
        if (logging != null) navigatorObserversProvider.overrideWithValue([logging.routeObserver]),
        if (logging != null) developmentDioDiagnosticsProvider.overrideWithValue(logging.dioDiagnostics),
        if (logging != null) appPerformanceLoggerProvider.overrideWithValue(logging.performanceLogger),
        if (logging != null)
          developmentTraceRuntimeProvider.overrideWithValue(
            DevelopmentTraceRuntime(DevelopmentTraceAppLogSink(logging.logger)),
          ),
      ],
      child: const App(),
    ),
  );
}
