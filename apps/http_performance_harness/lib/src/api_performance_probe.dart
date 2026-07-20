import 'dart:developer';

import 'package:api_client/api_client.dart';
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

abstract interface class ApiPerformanceProbeRunner {
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request);
}

abstract interface class ClosableApiPerformanceProbeRunner implements ApiPerformanceProbeRunner {
  Future<void> close();
}

final class ApiPerformanceProbe implements ClosableApiPerformanceProbeRunner {
  ApiPerformanceProbe({required this.isolateThresholdBytes});

  final int isolateThresholdBytes;
  ApiClient? _client;
  String? _clientBaseUrl;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    final client = _clientFor(request.baseUrl);
    final stopwatch = Stopwatch()..start();
    final response = await client.getWorkflowsApi().listStep1Items(
      workflowId: 'inventory',
      acceptLanguage: 'ja',
      pageSize: 100,
      headers: {
        'X-Mock-Size': request.payload.name,
        'X-Mock-Gzip': request.gzip ? 'true' : 'false',
        'X-Mock-Delay-Ms': request.delay.inMilliseconds.toString(),
      },
    );
    stopwatch.stop();

    final extra = response.requestOptions.extra;
    final httpTotalUs = extra[MeasuredResponseTransformer.httpTotalMicrosecondsExtraKey] as int? ?? 0;
    final generatedConversionUs = (stopwatch.elapsedMicroseconds - httpTotalUs).clamp(0, stopwatch.elapsedMicroseconds);
    return ApiPerformanceProbeResult(
      itemCount: response.data?.items.length ?? 0,
      responseBodyBytes: extra[MeasuredResponseTransformer.responseBodyBytesExtraKey] as int? ?? 0,
      responseTransformInputBytes: extra[MeasuredResponseTransformer.responseTransformInputBytesExtraKey] as int? ?? 0,
      backgroundIsolateExpected: extra[MeasuredResponseTransformer.backgroundIsolateExpectedExtraKey] as bool? ?? false,
      total: stopwatch.elapsed,
      httpTotal: _microseconds(httpTotalUs),
      asynchronousWaitApproximation: _microseconds(
        extra[MeasuredResponseTransformer.asynchronousWaitMicrosecondsExtraKey] as int? ?? 0,
      ),
      requestEncode: _microseconds(extra[MeasuredResponseTransformer.requestEncodeMicrosecondsExtraKey] as int? ?? 0),
      responseTransform: _microseconds(
        extra[MeasuredResponseTransformer.responseTransformMicrosecondsExtraKey] as int? ?? 0,
      ),
      generatedModelConversionApproximation: _microseconds(generatedConversionUs),
    );
  }

  ApiClient _clientFor(String baseUrl) {
    final current = _client;
    if (current != null && _clientBaseUrl == baseUrl) return current;
    current?.dio.close(force: true);
    _clientBaseUrl = baseUrl;
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
    dio.transformer = MeasuredResponseTransformer(
      FusedTransformer(contentLengthIsolateThreshold: isolateThresholdBytes),
      isolateThresholdBytes: isolateThresholdBytes,
    );
    dio.interceptors.add(const _HttpLifecycleTimingInterceptor());
    return _client = ApiClient(dio: dio, basePathOverride: baseUrl);
  }

  @override
  Future<void> close() async {
    final client = _client;
    _client = null;
    _clientBaseUrl = null;
    client?.dio.close(force: true);
  }
}

final class MeasuredResponseTransformer extends Transformer {
  MeasuredResponseTransformer(this._delegate, {required this.isolateThresholdBytes});

  static const responseBodyBytesExtraKey = 'app.responseBodyBytes';
  static const responseTransformInputBytesExtraKey = 'app.responseTransformInputBytes';
  static const backgroundIsolateExpectedExtraKey = 'app.backgroundIsolateExpected';
  static const requestEncodeMicrosecondsExtraKey = 'app.requestEncodeMicroseconds';
  static const responseTransformMicrosecondsExtraKey = 'app.responseTransformMicroseconds';
  static const httpTotalMicrosecondsExtraKey = 'app.httpTotalMicroseconds';
  static const asynchronousWaitMicrosecondsExtraKey = 'app.asynchronousWaitMicroseconds';

  final Transformer _delegate;
  final int isolateThresholdBytes;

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
    }
  }

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    var responseBodyBytes = 0;
    final contentLength = _contentLength(responseBody);
    final stopwatch = Stopwatch()..start();
    final timeline = TimelineTask()..start('http.response.transform');
    responseBody.stream = responseBody.stream.map((chunk) {
      responseBodyBytes += chunk.length;
      return chunk;
    });
    try {
      return await _delegate.transformResponse(options, responseBody);
    } finally {
      stopwatch.stop();
      final transformInputBytes = contentLength ?? responseBodyBytes;
      options.extra[responseBodyBytesExtraKey] = responseBodyBytes;
      options.extra[responseTransformInputBytesExtraKey] = transformInputBytes;
      options.extra[backgroundIsolateExpectedExtraKey] =
          isolateThresholdBytes >= 0 && transformInputBytes >= isolateThresholdBytes;
      options.extra[responseTransformMicrosecondsExtraKey] = stopwatch.elapsedMicroseconds;
      timeline.finish(
        arguments: {
          'elapsedUs': stopwatch.elapsedMicroseconds,
          'responseBodyBytes': responseBodyBytes,
          'responseTransformInputBytes': transformInputBytes,
          'isolateThresholdBytes': isolateThresholdBytes,
        },
      );
    }
  }

  int? _contentLength(ResponseBody body) {
    final values = body.headers[Headers.contentLengthHeader];
    return values == null || values.isEmpty ? null : int.tryParse(values.first);
  }
}

final class _HttpLifecycleTimingInterceptor extends Interceptor {
  const _HttpLifecycleTimingInterceptor();

  static const _stopwatchExtraKey = 'app.httpStopwatch';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_stopwatchExtraKey] = Stopwatch()..start();
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _finish(response.requestOptions);
    handler.next(response);
  }

  @override
  void onError(DioException error, ErrorInterceptorHandler handler) {
    _finish(error.requestOptions);
    handler.next(error);
  }

  void _finish(RequestOptions options) {
    final stopwatch = options.extra.remove(_stopwatchExtraKey) as Stopwatch?;
    if (stopwatch == null) return;
    stopwatch.stop();
    final requestEncodeUs = options.extra[MeasuredResponseTransformer.requestEncodeMicrosecondsExtraKey] as int? ?? 0;
    final responseTransformUs =
        options.extra[MeasuredResponseTransformer.responseTransformMicrosecondsExtraKey] as int? ?? 0;
    options.extra[MeasuredResponseTransformer.httpTotalMicrosecondsExtraKey] = stopwatch.elapsedMicroseconds;
    options.extra[MeasuredResponseTransformer.asynchronousWaitMicrosecondsExtraKey] =
        (stopwatch.elapsedMicroseconds - requestEncodeUs - responseTransformUs).clamp(0, stopwatch.elapsedMicroseconds);
  }
}

Duration _microseconds(num value) => Duration(microseconds: value.round());
