import 'dart:async';
import 'dart:developer';
import 'dart:isolate';

import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker/talker.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger.dart';

part 'app_logging.g.dart';

/// Application-facing logging API.
///
/// Event names should start with a stable technical identifier. The debug
/// Talker adapter intentionally keeps complete local diagnostic values; a
/// release telemetry adapter must sanitize values before external delivery.
abstract interface class AppLogger {
  void debug(String event);

  void info(String event);

  void warning(String event);

  void error(String event, Object error, StackTrace stackTrace);
}

@Riverpod(keepAlive: true)
AppLogger appLogger(Ref ref) => const NoopAppLogger();

@Riverpod(keepAlive: true)
List<NavigatorObserver> navigatorObservers(Ref ref) => const [];

@Riverpod(keepAlive: true)
DevelopmentDioDiagnostics? developmentDioDiagnostics(Ref ref) => null;

@Riverpod(keepAlive: true)
AppPerformanceLogger appPerformanceLogger(Ref ref) => const NoopAppPerformanceLogger();

@Riverpod(keepAlive: true)
AppIsolateRunner appIsolateRunner(Ref ref) => const DefaultAppIsolateRunner();

class NoopAppLogger implements AppLogger {
  const NoopAppLogger();

  @override
  void debug(String event) {}

  @override
  void error(String event, Object error, StackTrace stackTrace) {}

  @override
  void info(String event) {}

  @override
  void warning(String event) {}
}

class TalkerAppLogger implements AppLogger {
  const TalkerAppLogger(this._talker);

  final Talker _talker;

  @override
  void debug(String event) => _talker.debug(event);

  @override
  void error(String event, Object error, StackTrace stackTrace) {
    _talker.error(event, error, stackTrace);
  }

  @override
  void info(String event) => _talker.info(event);

  @override
  void warning(String event) => _talker.warning(event);
}

abstract interface class AppPerformanceLogger {
  Future<T> trace<T>(String operation, Future<T> Function() action);

  T traceSync<T>(String operation, T Function() action);
}

class NoopAppPerformanceLogger implements AppPerformanceLogger {
  const NoopAppPerformanceLogger();

  @override
  Future<T> trace<T>(String operation, Future<T> Function() action) => action();

  @override
  T traceSync<T>(String operation, T Function() action) => action();
}

class TalkerPerformanceLogger implements AppPerformanceLogger {
  const TalkerPerformanceLogger(this._talker, {this.slowThreshold = const Duration(milliseconds: 100)});

  final Talker _talker;
  final Duration slowThreshold;

  @override
  Future<T> trace<T>(String operation, Future<T> Function() action) async {
    final stopwatch = Stopwatch()..start();
    final timelineTask = TimelineTask()..start(operation);
    try {
      return await action();
    } finally {
      stopwatch.stop();
      timelineTask.finish(arguments: {'elapsedMs': stopwatch.elapsedMilliseconds});
      _record(operation, stopwatch.elapsed);
    }
  }

  @override
  T traceSync<T>(String operation, T Function() action) {
    final stopwatch = Stopwatch()..start();
    Timeline.startSync(operation);
    try {
      return action();
    } finally {
      stopwatch.stop();
      Timeline.finishSync();
      _record(operation, stopwatch.elapsed);
    }
  }

  void _record(String operation, Duration elapsed) {
    final message = 'performance.$operation elapsedMs=${elapsed.inMicroseconds / 1000}';
    if (elapsed >= slowThreshold) {
      _talker.warning(message);
    } else {
      _talker.debug(message);
    }
  }
}

abstract interface class AppIsolateRunner {
  Future<T> run<T>(String operation, FutureOr<T> Function() computation);
}

class DefaultAppIsolateRunner implements AppIsolateRunner {
  const DefaultAppIsolateRunner();

  @override
  Future<T> run<T>(String operation, FutureOr<T> Function() computation) =>
      Isolate.run(computation, debugName: operation);
}

class LoggedAppIsolateRunner implements AppIsolateRunner {
  const LoggedAppIsolateRunner(this._delegate, this._logger);

  final AppIsolateRunner _delegate;
  final AppLogger _logger;

  @override
  Future<T> run<T>(String operation, FutureOr<T> Function() computation) async {
    try {
      return await _delegate.run(operation, computation);
    } catch (error, stackTrace) {
      _logger.error('isolate.$operation.failed', error, stackTrace);
      rethrow;
    }
  }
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
      performanceLogger = TalkerPerformanceLogger(talker),
      isolateRunner = LoggedAppIsolateRunner(const DefaultAppIsolateRunner(), TalkerAppLogger(talker));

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
  final AppIsolateRunner isolateRunner;

  void installFlutterErrorHandlers() {
    final previousFlutterErrorHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      logger.error('flutter.framework.unhandled', details.exception, details.stack ?? StackTrace.current);
      previousFlutterErrorHandler?.call(details);
    };

    final previousPlatformErrorHandler = PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (error, stackTrace) {
      logger.error('dart.async.unhandled', error, stackTrace);
      return previousPlatformErrorHandler?.call(error, stackTrace) ?? false;
    };
  }
}

/// Logs only a stable route name (or route type), never route arguments,
/// locations, path parameters, or query parameters.
class SafeTalkerRouteObserver extends NavigatorObserver {
  SafeTalkerRouteObserver(this._talker);

  final Talker _talker;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _talker.debug('navigation.push.${_routeIdentifier(route)}');
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _talker.debug('navigation.pop.${_routeIdentifier(route)}');
  }

  String _routeIdentifier(Route<dynamic> route) => route.settings.name ?? route.runtimeType.toString();
}
