import 'package:fl_app/infrastructure/logging/crashlytics_release_telemetry.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Crashlytics boundary accepts normalized records only', () async {
    final transport = _RecordingCrashlyticsTransport();
    final sink = CrashlyticsReleaseTelemetrySink(transport);
    final record = const ReleaseTelemetryNormalizer().normalize(
      event: AppLogEvent.authenticationAdapterFailed,
      severity: ReleaseTelemetrySeverity.nonFatal,
      context: AppLogContext(attributes: {'authorization': 'Bearer token', 'screenId': 'login'}),
    );

    await sink.record(record);

    expect(transport.records, [same(record)]);
    expect(record.context.keys, [ReleaseTelemetryContextKey.screenId]);
    expect(record.context.values.single, startsWith('h_'));
  });

  test('default Crashlytics composition is safe no-op without Firebase project', () async {
    final sink = await initializeCrashlyticsReleaseTelemetry();
    final record = const ReleaseTelemetryNormalizer().normalize(
      event: AppLogEvent.dartAsyncUnhandled,
      severity: ReleaseTelemetrySeverity.fatal,
    );

    await expectLater(sink.record(record), completes);
  });
}

final class _RecordingCrashlyticsTransport implements CrashlyticsTransport {
  final records = <ReleaseTelemetryRecord>[];

  @override
  Future<void> record(ReleaseTelemetryRecord record) async {
    records.add(record);
  }
}
