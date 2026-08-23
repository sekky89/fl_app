import 'package:fl_app/app/logging/app_logging.dart';
import 'package:fl_app/app/logging/development_trace_logging.dart';
import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/domain/observability/release_telemetry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';

void main() {
  test('Talker logger emits catalog event with typed correlation context', () {
    final talker = Talker(settings: TalkerSettings(useConsoleLogs: false));
    final logger = TalkerAppLogger(talker);

    logger.info(
      AppLogEvent.outboxSendStarted,
      context: AppLogContext(
        operationId: const LogOperationId('operation-1'),
        flowId: const LogFlowId('flow-1'),
        attributes: {'attempt': '2'},
      ),
    );

    expect(talker.history.single.message, 'outbox.send.started operationId=operation-1 flowId=flow-1 attempt=2');
  });

  test('development trace serializes method input and output into Talker', () async {
    final talker = Talker(settings: TalkerSettings(useConsoleLogs: false));
    final runtime = DevelopmentTraceRuntime(DevelopmentTraceAppLogSink(TalkerAppLogger(talker)));

    await runtime.future(
      layer: 'useCase',
      target: 'ExampleUseCase',
      method: 'execute',
      positionalArguments: const ['serial-1'],
      namedArguments: const {'stale': true},
      invoke: () async => const ['accepted'],
    );

    expect(talker.history, hasLength(2));
    expect(talker.history.first.message, contains('development.trace.started'));
    expect(talker.history.first.message, contains('positional=[serial-1]'));
    expect(talker.history.first.message, contains('named={stale: true}'));
    expect(talker.history.last.message, contains('result=[accepted]'));
  });

  test('release AppLogger classifies caught errors as non-fatal', () async {
    final sink = _RecordingReleaseTelemetrySink();
    final recorder = await ReleaseTelemetryRecorder.initialize(initializeSink: () async => sink);
    final logger = ReleaseTelemetryAppLogger(recorder);

    logger.error(AppLogEvent.authenticationAdapterFailed, StateError('token'), StackTrace.current);
    await Future<void>.delayed(Duration.zero);

    expect(sink.records.single.severity, ReleaseTelemetrySeverity.nonFatal);
  });

  test('Flutter framework handler classifies an unhandled error as fatal', () async {
    final originalHandler = FlutterError.onError;
    final originalPlatformHandler = PlatformDispatcher.instance.onError;
    addTearDown(() {
      FlutterError.onError = originalHandler;
      PlatformDispatcher.instance.onError = originalPlatformHandler;
    });
    FlutterError.onError = (_) {};
    final sink = _RecordingReleaseTelemetrySink();
    final recorder = await ReleaseTelemetryRecorder.initialize(initializeSink: () async => sink);
    installReleaseFlutterErrorHandlers(recorder);

    FlutterError.reportError(FlutterErrorDetails(exception: StateError('payload'), stack: StackTrace.current));
    await Future<void>.delayed(Duration.zero);

    expect(sink.records.single.severity, ReleaseTelemetrySeverity.fatal);
    expect(sink.records.single.reason, ReleaseTelemetryReason.flutterFrameworkUnhandled);
  });
}

final class _RecordingReleaseTelemetrySink implements ReleaseTelemetrySink {
  final records = <ReleaseTelemetryRecord>[];

  @override
  Future<void> record(ReleaseTelemetryRecord record) async {
    records.add(record);
  }
}
