import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('diagnostic contexts and release records keep a snapshot of caller maps', () {
    final attributes = {'routeId': 'menu'};
    final context = AppLogContext(attributes: attributes);
    attributes['routeId'] = 'changed';
    expect(context.attributes['routeId'], 'menu');
    expect(() => context.attributes['new'] = 'value', throwsUnsupportedError);
    final copiedAttributes = {'routeId': 'next'};
    final copiedContext = context.copyWith(attributes: copiedAttributes);
    copiedAttributes['routeId'] = 'changed';
    expect(copiedContext.attributes['routeId'], 'next');

    // Contexts contain only observed attributes; this sparse map intentionally omits other enum keys.
    // ignore: dart_code_linter/avoid-missing-enum-constant-in-map
    final fingerprints = {ReleaseTelemetryContextKey.routeId: 'h_12345678'};
    final record = ReleaseTelemetryRecord(
      event: AppLogEvent.navigationIntentRejected,
      severity: ReleaseTelemetrySeverity.nonFatal,
      reason: ReleaseTelemetryReason.navigationFailure,
      context: fingerprints,
    );
    fingerprints[ReleaseTelemetryContextKey.routeId] = 'changed';
    expect(record.context[ReleaseTelemetryContextKey.routeId], 'h_12345678');
    expect(() => record.context[ReleaseTelemetryContextKey.flavor] = 'value', throwsUnsupportedError);
    // The replacement context is another sparse snapshot, not an exhaustive enum lookup.
    // ignore: dart_code_linter/avoid-missing-enum-constant-in-map
    final copiedFingerprints = {ReleaseTelemetryContextKey.routeId: 'h_87654321'};
    final copiedRecord = record.copyWith(context: copiedFingerprints);
    copiedFingerprints[ReleaseTelemetryContextKey.routeId] = 'changed';
    expect(copiedRecord.context[ReleaseTelemetryContextKey.routeId], 'h_87654321');
  });

  test('normalizer emits only typed fingerprints and fixed classification', () {
    const normalizer = ReleaseTelemetryNormalizer();
    final record = normalizer.normalize(
      event: AppLogEvent.responseDecodeFailed,
      severity: ReleaseTelemetrySeverity.nonFatal,
      context: AppLogContext(
        operationId: const LogOperationId('Bearer secret-token'),
        attributes: {
          'routeId': '/inventory/42?token=secret',
          'payload': '{"recognition":"ABC123"}',
          'rawImage': 'base64-secret',
          'authorization': 'Bearer secret-token',
        },
      ),
    );

    expect(record.reason, ReleaseTelemetryReason.responseDecodeFailure);
    expect(record.context.keys.toSet(), {ReleaseTelemetryContextKey.operationId, ReleaseTelemetryContextKey.routeId});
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

    recorder
      ..recordFatal(AppLogEvent.flutterFrameworkUnhandled, error, stack)
      ..recordFatal(AppLogEvent.flutterFrameworkUnhandled, error, stack)
      ..recordNonFatal(AppLogEvent.responseDecodeFailed, StateError('another sensitive payload'), stack);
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
      () => recorder.recordNonFatal(AppLogEvent.authenticationAdapterFailed, StateError('payload'), StackTrace.current),
      returnsNormally,
    );
  });

  test('sink delivery failure cannot fail the owning operation', () async {
    final recorder = await ReleaseTelemetryRecorder.initialize(initializeSink: () async => _ThrowingSink());

    expect(
      () => recorder.recordNonFatal(AppLogEvent.authenticationAdapterFailed, StateError('token'), StackTrace.current),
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
