import 'package:fl_app/domain/observability/app_observability.dart';

/// Whether a recorded error terminates the owning execution.
enum ReleaseTelemetrySeverity {
  /// An error classified as fatal by its owning execution.
  fatal,

  /// A recoverable error observed without terminating execution.
  nonFatal,
}

/// Non-payload classification of a release telemetry error.
enum ReleaseTelemetryReason {
  /// An unhandled Flutter framework error was observed.
  flutterFrameworkUnhandled,

  /// An unhandled asynchronous Dart error was observed.
  dartAsyncUnhandled,

  /// A required application startup operation failed.
  startupFailure,

  /// Response decoding failed at the API boundary.
  responseDecodeFailure,

  /// A navigation contract rejected the operation.
  navigationFailure,

  /// An authentication adapter operation failed.
  authenticationFailure,

  /// An error not covered by a more specific telemetry category.
  unexpectedFailure,
}

/// Allowlisted metadata keys accepted by release telemetry.
enum ReleaseTelemetryContextKey {
  /// Correlation fingerprint of the owning operation.
  operationId,

  /// Fingerprint of the selected application flavor.
  flavor,

  /// Fingerprint of the application version.
  appVersion,

  /// Fingerprint of the application build number.
  buildNumber,

  /// Fingerprint of the Flutter runtime version.
  flutterVersion,

  /// Fingerprint of the over-the-air release identifier.
  otaRelease,

  /// Fingerprint of the over-the-air patch identifier.
  otaPatch,

  /// Fingerprint of the active route identifier.
  routeId,

  /// Fingerprint of the active screen identifier.
  screenId,

  /// Fingerprint of the loaded route configuration version.
  routeConfigVersion,

  /// Fingerprint of an allowlisted error classification.
  errorClassification,
}

/// The only error representation that may cross the release telemetry boundary.
///
/// It deliberately contains neither the original error/message nor a stack
/// trace. Firebase transport and symbolication are connected only after their
/// project configuration and data inspection are available.
final class ReleaseTelemetryRecord {
  /// Captures normalized error metadata in an unmodifiable context map.
  ReleaseTelemetryRecord({
    required this.event,
    required this.severity,
    required this.reason,
    Map<ReleaseTelemetryContextKey, String> context = const {},
  }) : context = Map.unmodifiable(context);

  /// Stable application event associated with the error.
  final AppLogEvent event;

  /// Fatal or non-fatal classification of the error.
  final ReleaseTelemetrySeverity severity;

  /// Normalized error category independent of the original payload.
  final ReleaseTelemetryReason reason;

  /// Unmodifiable allowlisted metadata for the release record.
  final Map<ReleaseTelemetryContextKey, String> context;
}

/// Transport boundary accepting only normalized release records.
abstract interface class ReleaseTelemetrySink {
  /// Records a normalized release event through the configured transport.
  Future<void> record(ReleaseTelemetryRecord record);
}

/// Sink that discards telemetry when reporting is unavailable.
class NoopReleaseTelemetrySink implements ReleaseTelemetrySink {
  /// Creates a sink that ignores release records.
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
  /// Creates the allowlisted metadata normalizer.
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

  /// Filters and fingerprints context before it crosses the telemetry boundary.
  ReleaseTelemetryRecord normalize({
    required AppLogEvent event,
    required ReleaseTelemetrySeverity severity,
    AppLogContext context = const AppLogContext.empty(),
  }) {
    final normalized = <ReleaseTelemetryContextKey, String>{
      if (context.operationId case final id?) ReleaseTelemetryContextKey.operationId: _fingerprint(id.value),
    };

    for (final entry in context.attributes.entries) {
      final key = _allowedAttributes[entry.key];
      if (key != null && entry.value.isNotEmpty) {
        normalized[key] = _fingerprint(entry.value);
      }
    }

    return ReleaseTelemetryRecord(event: event, severity: severity, reason: _reasonFor(event), context: normalized);
  }

  ReleaseTelemetryReason _reasonFor(AppLogEvent event) => switch (event) {
    AppLogEvent.flutterFrameworkUnhandled => ReleaseTelemetryReason.flutterFrameworkUnhandled,
    AppLogEvent.dartAsyncUnhandled => ReleaseTelemetryReason.dartAsyncUnhandled,
    AppLogEvent.startupStepFailed => ReleaseTelemetryReason.startupFailure,
    AppLogEvent.responseDecodeFailed => ReleaseTelemetryReason.responseDecodeFailure,
    AppLogEvent.navigationBackRejected ||
    AppLogEvent.navigationIntentRejected => ReleaseTelemetryReason.navigationFailure,
    AppLogEvent.authenticationAdapterFailed => ReleaseTelemetryReason.authenticationFailure,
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

/// Normalizes and deduplicates errors without blocking business operations.
class ReleaseTelemetryRecorder {
  ReleaseTelemetryRecorder._(this._sink, this._normalizer);

  /// Initializes a sink and falls back to disabled telemetry on failure.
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

  /// Records a fatal error once without waiting for telemetry delivery.
  void recordFatal(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) => _record(event, error, stackTrace, ReleaseTelemetrySeverity.fatal, context);

  /// Records a non-fatal error once without waiting for telemetry delivery.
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
