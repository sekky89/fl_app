import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

/// Adds detailed local-development diagnostics to a Dio instance.
///
/// The byte count is measured from the stream passed to Dio's transformer:
/// after transport decompression, but before UTF-8 and JSON decoding.
class DevelopmentDioDiagnostics {
  DevelopmentDioDiagnostics(Talker talker)
    : _talker = talker,
      _timing = _HttpLifecycleTimingInterceptor(talker),
      _logger = TalkerDioLogger(
        talker: talker,
        settings: const TalkerDioLoggerSettings(
          printRequestData: true,
          printRequestHeaders: true,
          printRequestExtra: true,
          printResponseData: true,
          printResponseHeaders: true,
          printResponseMessage: true,
          printResponseRedirects: true,
          printResponseTime: true,
          printErrorData: true,
          printErrorHeaders: true,
          printErrorMessage: true,
        ),
      );

  final Talker _talker;
  final _HttpLifecycleTimingInterceptor _timing;
  final TalkerDioLogger _logger;

  void attachTo(
    Dio dio, {
    int contentLengthIsolateThreshold = 50 * 1024,
    Transformer? responseTransformer,
    bool emitResponsePerformanceTrace = true,
  }) {
    if (dio.transformer is! ResponseBodyByteCountingTransformer) {
      dio.transformer = ResponseBodyByteCountingTransformer(
        responseTransformer ?? FusedTransformer(contentLengthIsolateThreshold: contentLengthIsolateThreshold),
        _talker,
        isolateThresholdBytes: contentLengthIsolateThreshold,
        emitPerformanceTrace: emitResponsePerformanceTrace,
      );
    }
    if (!dio.interceptors.any((interceptor) => identical(interceptor, _timing))) {
      dio.interceptors.add(_timing);
    }
    if (!dio.interceptors.any((interceptor) => identical(interceptor, _logger))) {
      dio.interceptors.add(_logger);
      dio.interceptors.add(_ResponseBodyByteLogger(_talker));
    }
  }
}

class ResponseBodyByteCountingTransformer extends Transformer {
  ResponseBodyByteCountingTransformer(
    this._delegate,
    this._talker, {
    required this.isolateThresholdBytes,
    this.emitPerformanceTrace = true,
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
  final Talker _talker;
  final int isolateThresholdBytes;
  final bool emitPerformanceTrace;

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
      _talker.debug('performance.http.request.encode elapsedMs=${stopwatch.elapsedMicroseconds / 1000}');
    }
  }

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    var responseBodyBytes = 0;
    final contentLengthHeader = responseBody.headers[Headers.contentLengthHeader];
    final declaredContentLength = contentLengthHeader == null || contentLengthHeader.isEmpty
        ? null
        : int.tryParse(contentLengthHeader.first);
    int? firstByteMicroseconds;
    int? lastByteMicroseconds;
    final stopwatch = Stopwatch()..start();
    final timelineTask = emitPerformanceTrace ? (TimelineTask()..start('http.response.transform')) : null;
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
      timelineTask?.finish(
        arguments: {
          'elapsedMs': stopwatch.elapsedMicroseconds / 1000,
          'responseBodyBytes': responseBodyBytes,
          'isolateThresholdBytes': isolateThresholdBytes,
        },
      );
      options.extra[responseBodyBytesExtraKey] = responseBodyBytes;
      final transformInputBytes = declaredContentLength ?? responseBodyBytes;
      final backgroundIsolateExpected = isolateThresholdBytes >= 0 && transformInputBytes >= isolateThresholdBytes;
      options.extra[responseTransformInputBytesExtraKey] = transformInputBytes;
      options.extra[backgroundIsolateExpectedExtraKey] = backgroundIsolateExpected;
      options.extra[responseTransformMicrosecondsExtraKey] = stopwatch.elapsedMicroseconds;
      options.extra[responseFirstByteMicrosecondsExtraKey] = firstByteMicroseconds;
      options.extra[responseLastByteMicrosecondsExtraKey] = lastByteMicroseconds;
      if (emitPerformanceTrace) {
        _talker.debug(
          'performance.http.response.transform elapsedMs=${stopwatch.elapsedMicroseconds / 1000} '
          'bytes=$responseBodyBytes transformInputBytes=$transformInputBytes '
          'backgroundIsolateExpected=$backgroundIsolateExpected isolateThresholdBytes=$isolateThresholdBytes',
        );
      }
    }
  }
}

class _HttpLifecycleTimingInterceptor extends Interceptor {
  _HttpLifecycleTimingInterceptor(this._talker);

  static const _stopwatchExtraKey = 'app.httpStopwatch';
  static const _timelineTaskExtraKey = 'app.httpTimelineTask';

  final Talker _talker;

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
  void onError(DioException error, ErrorInterceptorHandler handler) {
    _finish(error.requestOptions, outcome: 'failure');
    handler.next(error);
  }

  void _finish(RequestOptions options, {required String outcome}) {
    final stopwatch = options.extra.remove(_stopwatchExtraKey) as Stopwatch?;
    final timelineTask = options.extra.remove(_timelineTaskExtraKey) as TimelineTask?;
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
    timelineTask?.finish(
      arguments: {
        'outcome': outcome,
        'totalMs': stopwatch.elapsedMicroseconds / 1000,
        'asynchronousWaitApproxMs': asynchronousWaitUs / 1000,
      },
    );
    _talker.debug(
      'performance.http.total outcome=$outcome totalMs=${stopwatch.elapsedMicroseconds / 1000} '
      'asynchronousWaitApproxMs=${asynchronousWaitUs / 1000}',
    );
  }
}

class _ResponseBodyByteLogger extends Interceptor {
  _ResponseBodyByteLogger(this._talker);

  final Talker _talker;

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _log(response.requestOptions, response.headers);
    handler.next(response);
  }

  @override
  void onError(DioException error, ErrorInterceptorHandler handler) {
    _log(error.requestOptions, error.response?.headers);
    handler.next(error);
  }

  void _log(RequestOptions options, Headers? headers) {
    final bytes = options.extra[ResponseBodyByteCountingTransformer.responseBodyBytesExtraKey];
    final contentLength = headers?.value(Headers.contentLengthHeader);
    final contentEncoding = headers?.value('content-encoding');
    _talker.debug(
      '[HTTP] [${options.method}] ${options.uri}'
      '\nResponse body bytes after transport decompression: ${bytes ?? 'unknown'}'
      '\nContent-Length header bytes: ${contentLength ?? 'unknown'}'
      '\nContent-Encoding: ${contentEncoding ?? 'unknown'}',
    );
  }
}
