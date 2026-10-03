import 'package:fl_app/domain/observability/release_telemetry.dart';

/// Vendor-facing seam for the future configured Firebase Crashlytics adapter.
/// Only normalized records can reach an implementation of this interface.
abstract interface class CrashlyticsTransport {
  /// Records a normalized release event through the configured transport.
  Future<void> record(ReleaseTelemetryRecord record);
}

/// Forwards normalized release records to the configured vendor transport.
class CrashlyticsReleaseTelemetrySink implements ReleaseTelemetrySink {
  /// Composes the transport accepting only normalized release records.
  const CrashlyticsReleaseTelemetrySink(this._transport);

  final CrashlyticsTransport _transport;

  @override
  Future<void> record(ReleaseTelemetryRecord record) => _transport.record(record);
}

/// Firebase projects are not configured yet, so release telemetry safely
/// starts disabled. Replace this composition function only when flavor-specific
/// Firebase configuration and payload inspection are available.
Future<ReleaseTelemetrySink> initializeCrashlyticsReleaseTelemetry() async => const NoopReleaseTelemetrySink();
