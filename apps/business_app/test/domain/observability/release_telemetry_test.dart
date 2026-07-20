import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normalizer emits only typed fingerprints and fixed classification', () {
    const normalizer = ReleaseTelemetryNormalizer();
    final record = normalizer.normalize(
      event: AppLogEvent.responseDecodeFailed,
      severity: ReleaseTelemetrySeverity.nonFatal,
      context: AppLogContext(
        operationId: const LogOperationId('Bearer secret-token'),
        flowId: const LogFlowId('/users/42?token=secret'),
        attributes: {
          'routeId': '/inventory/42?token=secret',
          'payload': '{"recognition":"ABC123"}',
          'rawImage': 'base64-secret',
          'authorization': 'Bearer secret-token',
        },
      ),
    );

    expect(record.reason, ReleaseTelemetryReason.responseDecodeFailure);
    expect(record.context.keys.toSet(), {
      ReleaseTelemetryContextKey.operationId,
      ReleaseTelemetryContextKey.flowInstanceId,
      ReleaseTelemetryContextKey.routeId,
    });
    final serialized = '${record.event.id} ${record.reason.name} ${record.context}';
    expect(serialized, isNot(contains('secret')));
    expect(serialized, isNot(contains('/inventory')));
    expect(serialized, isNot(contains('recognition')));
    expect(serialized, isNot(contains('base64')));
  });

  test('recorder classifies fatal and non-fatal and removes duplicates', () async {
    final sink = _RecordingSink();
    final recorder = await ReleaseTelemetryRecorder.initialize(initializeSink: () async => sink);
    final error = StateError('sensitive payload');
    final stack = StackTrace.fromString('https://example.test/path?token=secret');

    recorder.recordFatal(AppLogEvent.flutterFrameworkUnhandled, error, stack);
    recorder.recordFatal(AppLogEvent.flutterFrameworkUnhandled, error, stack);
    recorder.recordNonFatal(
      AppLogEvent.responseDecodeFailed,
      StateError('another sensitive payload'),
      stack,
    );
    await Future<void>.delayed(Duration.zero);

    expect(sink.records, hasLength(2));
    expect(sink.records[0].severity, ReleaseTelemetrySeverity.fatal);
    expect(sink.records[1].severity, ReleaseTelemetrySeverity.nonFatal);
    expect(sink.records.join(), isNot(contains('sensitive payload')));
    expect(sink.records.join(), isNot(contains('example.test')));
  });

  test('sink initialization failure degrades to no-op', () async {
    final recorder = await ReleaseTelemetryRecorder.initialize(
      initializeSink: () async => throw StateError('Firebase is not configured'),
    );

    expect(
      () => recorder.recordNonFatal(
        AppLogEvent.outboxSenderFailed,
        StateError('payload'),
        StackTrace.current,
      ),
      returnsNormally,
    );
  });

  test('sink delivery failure cannot fail the owning operation', () async {
    final recorder = await ReleaseTelemetryRecorder.initialize(
      initializeSink: () async => _ThrowingSink(),
    );

    expect(
      () => recorder.recordNonFatal(
        AppLogEvent.authenticationAdapterFailed,
        StateError('token'),
        StackTrace.current,
      ),
      returnsNormally,
    );
    await Future<void>.delayed(Duration.zero);
  });
}

final class _ThrowingSink implements ReleaseTelemetrySink {
  @override
  Future<void> record(ReleaseTelemetryRecord record) async {
    throw StateError('network unavailable');
  }
}

final class _RecordingSink implements ReleaseTelemetrySink {
  final records = <ReleaseTelemetryRecord>[];

  @override
  Future<void> record(ReleaseTelemetryRecord record) async {
    records.add(record);
  }
}
