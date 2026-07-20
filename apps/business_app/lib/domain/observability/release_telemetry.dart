import 'package:fl_app/domain/observability/app_observability.dart';

enum ReleaseTelemetrySeverity { fatal, nonFatal }

enum ReleaseTelemetryReason {
  flutterFrameworkUnhandled,
  dartAsyncUnhandled,
  startupFailure,
  responseDecodeFailure,
  navigationFailure,
  authenticationFailure,
  outboxFailure,
  unexpectedFailure,
}

enum ReleaseTelemetryContextKey {
  operationId,
  flowInstanceId,
  flavor,
  appVersion,
  buildNumber,
  flutterVersion,
  otaRelease,
  otaPatch,
  routeId,
  screenId,
  routeConfigVersion,
  errorClassification,
}

/// The only error representation that may cross the release telemetry boundary.
///
/// It deliberately contains neither the original error/message nor a stack
/// trace. Firebase transport and symbolication are connected only after their
/// project configuration and data inspection are available.
final class ReleaseTelemetryRecord {
  ReleaseTelemetryRecord({
    required this.event,
    required this.severity,
    required this.reason,
    Map<ReleaseTelemetryContextKey, String> context = const {},
  }) : context = Map.unmodifiable(context);

  final AppLogEvent event;
  final ReleaseTelemetrySeverity severity;
  final ReleaseTelemetryReason reason;
  final Map<ReleaseTelemetryContextKey, String> context;
}

abstract interface class ReleaseTelemetrySink {
  Future<void> record(ReleaseTelemetryRecord record);
}

class NoopReleaseTelemetrySink implements ReleaseTelemetrySink {
  const NoopReleaseTelemetrySink();

  @override
  Future<void> record(ReleaseTelemetryRecord record) async {}
}

/// Converts application diagnostics to a strict, non-payload release schema.
///
/// Context values are irreversibly fingerprinted before they cross the sink
/// boundary. This keeps correlation useful without forwarding tokens, API
/// payloads, recognition values, raw image data, paths, or query strings.
class ReleaseTelemetryNormalizer {
  const ReleaseTelemetryNormalizer();

  static const _allowedAttributes = <String, ReleaseTelemetryContextKey>{
    'flavor': ReleaseTelemetryContextKey.flavor,
    'appVersion': ReleaseTelemetryContextKey.appVersion,
    'buildNumber': ReleaseTelemetryContextKey.buildNumber,
    'flutterVersion': ReleaseTelemetryContextKey.flutterVersion,
    'otaRelease': ReleaseTelemetryContextKey.otaRelease,
    'otaPatch': ReleaseTelemetryContextKey.otaPatch,
    'routeId': ReleaseTelemetryContextKey.routeId,
    'screenId': ReleaseTelemetryContextKey.screenId,
    'routeConfigVersion': ReleaseTelemetryContextKey.routeConfigVersion,
    'errorClassification': ReleaseTelemetryContextKey.errorClassification,
  };

  ReleaseTelemetryRecord normalize({
    required AppLogEvent event,
    required ReleaseTelemetrySeverity severity,
    AppLogContext context = const AppLogContext.empty(),
  }) {
    final normalized = <ReleaseTelemetryContextKey, String>{
      if (context.operationId case final id?)
        ReleaseTelemetryContextKey.operationId: _fingerprint(id.value),
      if (context.flowId case final id?)
        ReleaseTelemetryContextKey.flowInstanceId: _fingerprint(id.value),
    };

    for (final entry in context.attributes.entries) {
      final key = _allowedAttributes[entry.key];
      if (key != null && entry.value.isNotEmpty) {
        normalized[key] = _fingerprint(entry.value);
      }
    }

    return ReleaseTelemetryRecord(
      event: event,
      severity: severity,
      reason: _reasonFor(event),
      context: normalized,
    );
  }

  ReleaseTelemetryReason _reasonFor(AppLogEvent event) => switch (event) {
    AppLogEvent.flutterFrameworkUnhandled => ReleaseTelemetryReason.flutterFrameworkUnhandled,
    AppLogEvent.dartAsyncUnhandled => ReleaseTelemetryReason.dartAsyncUnhandled,
    AppLogEvent.startupStepFailed => ReleaseTelemetryReason.startupFailure,
    AppLogEvent.responseDecodeFailed => ReleaseTelemetryReason.responseDecodeFailure,
    AppLogEvent.navigationBackRejected ||
    AppLogEvent.navigationDebugRouteRejected ||
    AppLogEvent.navigationIntentRejected => ReleaseTelemetryReason.navigationFailure,
    AppLogEvent.authenticationAdapterFailed => ReleaseTelemetryReason.authenticationFailure,
    AppLogEvent.outboxEnqueueFailed ||
    AppLogEvent.outboxSendPermanentlyFailed ||
    AppLogEvent.outboxSenderFailed => ReleaseTelemetryReason.outboxFailure,
    _ => ReleaseTelemetryReason.unexpectedFailure,
  };

  String _fingerprint(String value) {
    // 32-bit FNV-1a. Only this digest, never the source value, leaves the
    // normalizer. This is correlation, not a security or identity hash.
    var hash = 0x811c9dc5;
    for (final byte in value.codeUnits) {
      hash ^= byte;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return 'h_${hash.toRadixString(16).padLeft(8, '0')}';
  }
}

class ReleaseTelemetryRecorder {
  ReleaseTelemetryRecorder._(this._sink, this._normalizer);

  static Future<ReleaseTelemetryRecorder> initialize({
    required Future<ReleaseTelemetrySink> Function() initializeSink,
    ReleaseTelemetryNormalizer normalizer = const ReleaseTelemetryNormalizer(),
  }) async {
    try {
      return ReleaseTelemetryRecorder._(await initializeSink(), normalizer);
    } on Object {
      return ReleaseTelemetryRecorder._(const NoopReleaseTelemetrySink(), normalizer);
    }
  }

  final ReleaseTelemetrySink _sink;
  final ReleaseTelemetryNormalizer _normalizer;
  final List<Object> _recentErrors = <Object>[];
  static const _deduplicationCapacity = 128;

  void recordFatal(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) => _record(event, error, stackTrace, ReleaseTelemetrySeverity.fatal, context);

  void recordNonFatal(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) => _record(event, error, stackTrace, ReleaseTelemetrySeverity.nonFatal, context);

  void _record(
    AppLogEvent event,
    Object error,
    StackTrace _,
    ReleaseTelemetrySeverity severity,
    AppLogContext context,
  ) {
    if (_recentErrors.any((recorded) => identical(recorded, error))) return;
    _recentErrors.add(error);
    if (_recentErrors.length > _deduplicationCapacity) {
      _recentErrors.removeAt(0);
    }

    final record = _normalizer.normalize(event: event, severity: severity, context: context);
    // Telemetry is degradable. A synchronous throw or asynchronous failure
    // must never change the owning business operation.
    try {
      _sink.record(record).ignore();
    } on Object {
      // No-op by contract.
    }
  }
}
