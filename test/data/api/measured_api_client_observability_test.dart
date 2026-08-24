import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fl_app/data/api/api_runtime.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:talker/talker.dart';

void main() {
  test('a FusedTransformer decode failure reaches the typed parent logger', () async {
    final logger = _RecordingLogger();
    final performance = _RecordingPerformanceLogger();
    final client = MeasuredApiClientFactory(
      logger: logger,
      performanceLogger: performance,
      isolateThresholdBytes: 1,
    ).create('https://example.invalid');
    addTearDown(() => client.dio.close(force: true));
    client.dio.httpClientAdapter = _MalformedJsonAdapter();

    await expectLater(client.dio.get<Object>('/malformed'), throwsA(isA<DioException>()));

    expect(performance.boundaries, [AppPerformanceBoundary.responseDecode]);
    expect(logger.event, AppLogEvent.responseDecodeFailed);
    expect(logger.context?.attributes, {'backgroundIsolateExpected': 'true', 'method': 'GET'});
  });

  test('typed response tracing replaces the duplicate diagnostics trace', () {
    final client = MeasuredApiClientFactory(
      diagnostics: DevelopmentDioDiagnostics(Talker(settings: TalkerSettings(enabled: false))),
      performanceLogger: _RecordingPerformanceLogger(),
    ).create('https://example.invalid');
    addTearDown(() => client.dio.close(force: true));

    final transformer = client.dio.transformer as ResponseBodyByteCountingTransformer;
    expect(transformer.emitPerformanceTrace, isFalse);
  });
}

final class _MalformedJsonAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      '{malformed',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
        Headers.contentLengthHeader: ['10'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final class _RecordingPerformanceLogger implements AppPerformanceLogger {
  final List<AppPerformanceBoundary> boundaries = [];

  @override
  Future<T> trace<T>(
    AppPerformanceBoundary boundary,
    Future<T> Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  }) {
    boundaries.add(boundary);
    return action();
  }

  @override
  T traceSync<T>(
    AppPerformanceBoundary boundary,
    T Function() action, {
    AppLogContext context = const AppLogContext.empty(),
  }) {
    boundaries.add(boundary);
    return action();
  }
}

final class _RecordingLogger implements AppLogger {
  AppLogEvent? event;
  AppLogContext? context;

  @override
  void debug(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void info(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void warning(AppLogEvent event, {AppLogContext context = const AppLogContext.empty()}) {}

  @override
  void error(
    AppLogEvent event,
    Object error,
    StackTrace stackTrace, {
    AppLogContext context = const AppLogContext.empty(),
  }) {
    this.event = event;
    this.context = context;
  }
}
