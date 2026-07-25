import 'dart:developer';

import 'package:dio/dio.dart';

enum ApiProbePayload {
  small(expectedItemCount: 2),
  large(expectedItemCount: 5000),
  heavy(expectedItemCount: 100000);

  const ApiProbePayload({required this.expectedItemCount});

  final int expectedItemCount;
}

final class ApiPerformanceProbeRequest {
  const ApiPerformanceProbeRequest({
    required this.baseUrl,
    this.payload = ApiProbePayload.large,
    this.gzip = true,
    this.delay = Duration.zero,
  });

  final String baseUrl;
  final ApiProbePayload payload;
  final bool gzip;
  final Duration delay;
}

final class ApiPerformanceProbeResult {
  const ApiPerformanceProbeResult({
    required this.itemCount,
    required this.responseBodyBytes,
    required this.responseTransformInputBytes,
    required this.backgroundIsolateExpected,
    required this.total,
    required this.httpTotal,
    required this.asynchronousWaitApproximation,
    required this.requestEncode,
    required this.responseTransform,
    required this.generatedModelConversionApproximation,
  });

  final int itemCount;
  final int responseBodyBytes;
  final int responseTransformInputBytes;
  final bool backgroundIsolateExpected;
  final Duration total;
  final Duration httpTotal;
  final Duration asynchronousWaitApproximation;
  final Duration requestEncode;
  final Duration responseTransform;
  final Duration generatedModelConversionApproximation;
}

Map<String, String> apiPerformanceProbeHeaders(ApiPerformanceProbeRequest request) => {
  'X-Mock-Size': request.payload.name,
  'X-Mock-Gzip': request.gzip ? 'true' : 'false',
  'X-Mock-Delay-Ms': request.delay.inMilliseconds.toString(),
};

ApiPerformanceProbeResult apiPerformanceProbeResult({
  required int itemCount,
  required Duration total,
  required RequestOptions requestOptions,
}) {
  final extra = requestOptions.extra;
  final httpTotalUs = extra[ResponseBodyByteCountingTransformer.httpTotalMicrosecondsExtraKey] as int? ?? 0;
  final generatedConversionUs = (total.inMicroseconds - httpTotalUs).clamp(0, total.inMicroseconds);
  return ApiPerformanceProbeResult(
    itemCount: itemCount,
    responseBodyBytes: extra[ResponseBodyByteCountingTransformer.responseBodyBytesExtraKey] as int? ?? 0,
    responseTransformInputBytes:
        extra[ResponseBodyByteCountingTransformer.responseTransformInputBytesExtraKey] as int? ?? 0,
    backgroundIsolateExpected:
        extra[ResponseBodyByteCountingTransformer.backgroundIsolateExpectedExtraKey] as bool? ?? false,
    total: total,
    httpTotal: _microseconds(httpTotalUs),
    asynchronousWaitApproximation: _microseconds(
      extra[ResponseBodyByteCountingTransformer.asynchronousWaitMicrosecondsExtraKey] as int? ?? 0,
    ),
    requestEncode: _microseconds(
      extra[ResponseBodyByteCountingTransformer.requestEncodeMicrosecondsExtraKey] as int? ?? 0,
    ),
    responseTransform: _microseconds(
      extra[ResponseBodyByteCountingTransformer.responseTransformMicrosecondsExtraKey] as int? ?? 0,
    ),
    generatedModelConversionApproximation: _microseconds(generatedConversionUs),
  );
}

abstract interface class ApiPerformanceProbeRunner {
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request);
}

Duration _microseconds(num value) => Duration(microseconds: value.round());

abstract interface class ClosableApiPerformanceProbeRunner implements ApiPerformanceProbeRunner {
  Future<void> close();
}

typedef HttpMeasurementLogger = void Function(String event, Map<String, Object?> attributes);

/// Measures the Dio transform boundary and publishes one stable set of keys.
final class ResponseBodyByteCountingTransformer extends Transformer {
  ResponseBodyByteCountingTransformer(
    this._delegate, {
    required this.isolateThresholdBytes,
    this.emitPerformanceTrace = true,
    this.onMeasurement,
  });

  static const responseBodyBytesExtraKey = 'app.responseBodyBytes';
  static const responseTransformInputBytesExtraKey = 'app.responseTransformInputBytes';
  static const backgroundIsolateExpectedExtraKey = 'app.backgroundIsolateExpected';
  static const requestEncodeMicrosecondsExtraKey = 'app.requestEncodeMicroseconds';
  static const responseTransformMicrosecondsExtraKey = 'app.responseTransformMicroseconds';
  static const responseFirstByteMicrosecondsExtraKey = 'app.responseFirstByteMicroseconds';
  static const responseLastByteMicrosecondsExtraKey = 'app.responseLastByteMicroseconds';
  static const httpTotalMicrosecondsExtraKey = 'app.httpTotalMicroseconds';
  static const asynchronousWaitMicrosecondsExtraKey = 'app.asynchronousWaitMicroseconds';

  final Transformer _delegate;
  final int isolateThresholdBytes;
  final bool emitPerformanceTrace;
  final HttpMeasurementLogger? onMeasurement;

  @override
  Future<String> transformRequest(RequestOptions options) async {
    final stopwatch = Stopwatch()..start();
    Timeline.startSync('http.request.encode');
    try {
      return await _delegate.transformRequest(options);
    } finally {
      Timeline.finishSync();
      stopwatch.stop();
      options.extra[requestEncodeMicrosecondsExtraKey] = stopwatch.elapsedMicroseconds;
      onMeasurement?.call('performance.http.request.encode', {'elapsedUs': stopwatch.elapsedMicroseconds});
    }
  }

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    var responseBodyBytes = 0;
    final declaredContentLength = _contentLength(responseBody);
    int? firstByteMicroseconds;
    int? lastByteMicroseconds;
    final stopwatch = Stopwatch()..start();
    final timeline = emitPerformanceTrace ? (TimelineTask()..start('http.response.transform')) : null;
    responseBody.stream = responseBody.stream.map((chunk) {
      firstByteMicroseconds ??= stopwatch.elapsedMicroseconds;
      responseBodyBytes += chunk.length;
      lastByteMicroseconds = stopwatch.elapsedMicroseconds;
      return chunk;
    });
    try {
      return await _delegate.transformResponse(options, responseBody);
    } finally {
      stopwatch.stop();
      final transformInputBytes = declaredContentLength ?? responseBodyBytes;
      final backgroundIsolateExpected = isolateThresholdBytes >= 0 && transformInputBytes >= isolateThresholdBytes;
      options.extra[responseBodyBytesExtraKey] = responseBodyBytes;
      options.extra[responseTransformInputBytesExtraKey] = transformInputBytes;
      options.extra[backgroundIsolateExpectedExtraKey] = backgroundIsolateExpected;
      options.extra[responseTransformMicrosecondsExtraKey] = stopwatch.elapsedMicroseconds;
      options.extra[responseFirstByteMicrosecondsExtraKey] = firstByteMicroseconds;
      options.extra[responseLastByteMicrosecondsExtraKey] = lastByteMicroseconds;
      final attributes = <String, Object?>{
        'elapsedUs': stopwatch.elapsedMicroseconds,
        'responseBodyBytes': responseBodyBytes,
        'responseTransformInputBytes': transformInputBytes,
        'backgroundIsolateExpected': backgroundIsolateExpected,
        'isolateThresholdBytes': isolateThresholdBytes,
      };
      timeline?.finish(arguments: attributes);
      onMeasurement?.call('performance.http.response.transform', attributes);
    }
  }

  int? _contentLength(ResponseBody body) {
    final values = body.headers[Headers.contentLengthHeader];
    return values == null || values.isEmpty ? null : int.tryParse(values.first);
  }
}

/// Measures the complete Dio request lifecycle using the transformer's keys.
final class HttpLifecycleTimingInterceptor extends Interceptor {
  HttpLifecycleTimingInterceptor({this.onMeasurement});

  static const _stopwatchExtraKey = 'app.httpStopwatch';
  static const _timelineTaskExtraKey = 'app.httpTimelineTask';

  final HttpMeasurementLogger? onMeasurement;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_stopwatchExtraKey] = Stopwatch()..start();
    options.extra[_timelineTaskExtraKey] = TimelineTask()..start('http.total');
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _finish(response.requestOptions, outcome: 'success');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _finish(err.requestOptions, outcome: 'failure');
    handler.next(err);
  }

  void _finish(RequestOptions options, {required String outcome}) {
    final stopwatch = options.extra.remove(_stopwatchExtraKey) as Stopwatch?;
    final timeline = options.extra.remove(_timelineTaskExtraKey) as TimelineTask?;
    if (stopwatch == null) return;
    stopwatch.stop();
    final requestEncodeUs =
        options.extra[ResponseBodyByteCountingTransformer.requestEncodeMicrosecondsExtraKey] as int? ?? 0;
    final responseTransformUs =
        options.extra[ResponseBodyByteCountingTransformer.responseTransformMicrosecondsExtraKey] as int? ?? 0;
    final asynchronousWaitUs = (stopwatch.elapsedMicroseconds - requestEncodeUs - responseTransformUs).clamp(
      0,
      stopwatch.elapsedMicroseconds,
    );
    options.extra[ResponseBodyByteCountingTransformer.httpTotalMicrosecondsExtraKey] = stopwatch.elapsedMicroseconds;
    options.extra[ResponseBodyByteCountingTransformer.asynchronousWaitMicrosecondsExtraKey] = asynchronousWaitUs;
    final attributes = <String, Object?>{
      'outcome': outcome,
      'totalUs': stopwatch.elapsedMicroseconds,
      'asynchronousWaitApproxUs': asynchronousWaitUs,
    };
    timeline?.finish(arguments: attributes);
    onMeasurement?.call('performance.http.total', attributes);
  }
}
