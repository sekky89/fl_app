import 'dart:developer';

import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker/talker.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

export 'package:fl_app/domain/observability/app_observability.dart';

part 'app_logging.g.dart';

@Riverpod(keepAlive: true)
AppLogger appLogger(Ref ref) => const NoopAppLogger();

@Riverpod(keepAlive: true)
List<NavigatorObserver> navigatorObservers(Ref ref) => const [];

@Riverpod(keepAlive: true)
DevelopmentDioDiagnostics? developmentDioDiagnostics(Ref ref) => null;

@Riverpod(keepAlive: true)
AppPerformanceLogger appPerformanceLogger(Ref ref) => const NoopAppPerformanceLogger();

class NoopAppLogger implements AppLogger {
  const NoopAppLogger();

  @override
  void debug(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void error(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) {}

  @override
  void info(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void warning(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}
}

class ReleaseTelemetryAppLogger implements AppLogger {
  const ReleaseTelemetryAppLogger(this._recorder);

  final ReleaseTelemetryRecorder _recorder;

  @override
  void debug(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void error(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) => _recorder.recordNonFatal(event, error, stackTrace, context: context);

  @override
  void info(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void warning(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}
}

class TalkerAppLogger implements AppLogger {
  const TalkerAppLogger(this._talker);

  final Talker _talker;

  @override
  void debug(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) =>
      _talker.debug(_message(event, context));

  @override
  void error(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) {
    _talker.error(_message(event, context), error, stackTrace);
  }

  @override
  void info(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) =>
      _talker.info(_message(event, context));

  @override
  void warning(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) =>
      _talker.warning(_message(event, context));

  String _message(AppLogEvent event, AppLogContext context) {
    final values = <String>[
      event.id,
      if (context.operationId case final value?) 'operationId=${value.value}',
      if (context.flowId case final value?) 'flowId=${value.value}',
      for (final entry in context.attributes.entries.toList()..sort((a, b) => a.key.compareTo(b.key)))
        '${entry.key}=${entry.value}',
    ];
    return values.join(' ');
  }
}

class NoopAppPerformanceLogger implements AppPerformanceLogger {
  const NoopAppPerformanceLogger();

  @override
  Future<T> trace<T>(
    AppPerformanceBoundary boundary,
    Future<T> Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  }) => action();

  @override
  T traceSync<T>(
    AppPerformanceBoundary boundary,
    T Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  }) => action();
}

class TalkerPerformanceLogger implements AppPerformanceLogger {
  const TalkerPerformanceLogger(this._talker, {this.slowThreshold = const Duration(milliseconds: 100)});

  final Talker _talker;
  final Duration slowThreshold;

  @override
  Future<T> trace<T>(
    AppPerformanceBoundary boundary,
    Future<T> Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  }) async {
    final stopwatch = Stopwatch()..start();
    final timelineTask = TimelineTask()..start(boundary.id, arguments: _timelineArguments(context));
    try {
      return await action();
    } finally {
      stopwatch.stop();
      timelineTask.finish(arguments: {'elapsedMs': stopwatch.elapsedMilliseconds});
      _record(boundary, stopwatch.elapsed, context);
    }
  }

  @override
  T traceSync<T>(
    AppPerformanceBoundary boundary,
    T Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  }) {
    final stopwatch = Stopwatch()..start();
    Timeline.startSync(boundary.id, arguments: _timelineArguments(context));
    try {
      return action();
    } finally {
      stopwatch.stop();
      Timeline.finishSync();
      _record(boundary, stopwatch.elapsed, context);
    }
  }

  void _record(AppPerformanceBoundary boundary, Duration elapsed, AppLogContext context) {
    final suffix = TalkerAppLogger(
      _talker,
    )._message(AppLogEvent.apiPerformanceProbeCompleted, context).split(' ').skip(1).join(' ');
    final message =
        'performance.${boundary.id} elapsedMs=${elapsed.inMicroseconds / 1000}${suffix.isEmpty ? '' : ' $suffix'}';
    if (elapsed >= slowThreshold) {
      _talker.warning(message);
    } else {
      _talker.debug(message);
    }
  }

  Map<String, Object> _timelineArguments(AppLogContext context) => {
    if (context.operationId case final value?) 'operationId': value.value,
    if (context.flowId case final value?) 'flowId': value.value,
  };
}

class AppLogging {
  AppLogging._(this.talker)
    : logger = TalkerAppLogger(talker),
      providerObserver = TalkerRiverpodObserver(
        talker: talker,
        settings: const TalkerRiverpodLoggerSettings(
          enabled: !kReleaseMode,
          printProviderAdded: true,
          printProviderUpdated: true,
          printProviderDisposed: true,
          printProviderFailed: true,
          printStateFullData: true,
          printFailFullData: true,
        ),
      ),
      routeObserver = SafeTalkerRouteObserver(talker),
      dioDiagnostics = DevelopmentDioDiagnostics(talker),
      performanceLogger = TalkerPerformanceLogger(talker);

  factory AppLogging.create() {
    return AppLogging._(
      Talker(
        settings: TalkerSettings(
          enabled: !kReleaseMode,
          useConsoleLogs: !kReleaseMode,
          useHistory: !kReleaseMode,
          maxHistoryItems: 500,
        ),
      ),
    );
  }

  final Talker talker;
  final AppLogger logger;
  final ProviderObserver providerObserver;
  final NavigatorObserver routeObserver;
  final DevelopmentDioDiagnostics dioDiagnostics;
  final AppPerformanceLogger performanceLogger;

  void installFlutterErrorHandlers({ReleaseTelemetryRecorder? releaseTelemetry}) {
    final previousFlutterErrorHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      logger.error(AppLogEvent.flutterFrameworkUnhandled, details.exception, details.stack ?? StackTrace.current);
      releaseTelemetry?.recordFatal(
        AppLogEvent.flutterFrameworkUnhandled,
        details.exception,
        details.stack ?? StackTrace.current,
      );
      previousFlutterErrorHandler?.call(details);
    };

    final previousPlatformErrorHandler = PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (error, stackTrace) {
      logger.error(AppLogEvent.dartAsyncUnhandled, error, stackTrace);
      releaseTelemetry?.recordFatal(AppLogEvent.dartAsyncUnhandled, error, stackTrace);
      return previousPlatformErrorHandler?.call(error, stackTrace) ?? false;
    };
  }
}

void installReleaseFlutterErrorHandlers(ReleaseTelemetryRecorder releaseTelemetry) {
  final previousFlutterErrorHandler = FlutterError.onError;
  FlutterError.onError = (details) {
    releaseTelemetry.recordFatal(
      AppLogEvent.flutterFrameworkUnhandled,
      details.exception,
      details.stack ?? StackTrace.current,
    );
    previousFlutterErrorHandler?.call(details);
  };

  final previousPlatformErrorHandler = PlatformDispatcher.instance.onError;
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    releaseTelemetry.recordFatal(AppLogEvent.dartAsyncUnhandled, error, stackTrace);
    return previousPlatformErrorHandler?.call(error, stackTrace) ?? false;
  };
}

/// Logs only a stable route name (or route type), never route arguments,
/// locations, path parameters, or query parameters.
class SafeTalkerRouteObserver extends NavigatorObserver {
  SafeTalkerRouteObserver(Talker talker) : _logger = TalkerAppLogger(talker);

  final AppLogger _logger;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _logger.debug(
      AppLogEvent.navigationPushed,
      context: AppLogContext(attributes: {'routeId': _routeIdentifier(route)}),
    );
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _logger.debug(
      AppLogEvent.navigationPopped,
      context: AppLogContext(attributes: {'routeId': _routeIdentifier(route)}),
    );
  }

  String _routeIdentifier(Route<dynamic> route) => route.settings.name ?? 'unidentified';
}
