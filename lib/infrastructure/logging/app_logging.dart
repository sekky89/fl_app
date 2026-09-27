import 'package:fl_app/infrastructure/logging/development_dio_diagnostics.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:talker/talker.dart';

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

class AppLogging {
  AppLogging._(this.talker)
    : logger = TalkerAppLogger(talker),
      routeObserver = SafeTalkerRouteObserver(talker),
      dioDiagnostics = DevelopmentDioDiagnostics(talker);

  factory AppLogging.create() {
    return AppLogging._(Talker(settings: TalkerSettings(maxHistoryItems: 500)));
  }

  final Talker talker;
  final AppLogger logger;
  final NavigatorObserver routeObserver;
  final DevelopmentDioDiagnostics dioDiagnostics;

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
