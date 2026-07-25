import 'package:api_runtime/api_runtime.dart';
import 'package:dio/dio.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

/// Adds detailed local-development diagnostics to a Dio instance.
class DevelopmentDioDiagnostics {
  DevelopmentDioDiagnostics(Talker talker)
    : _talker = talker,
      _timing = HttpLifecycleTimingInterceptor(
        onMeasurement: (event, attributes) => talker.debug(_formatMeasurement(event, attributes)),
      ),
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
  final HttpLifecycleTimingInterceptor _timing;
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
        isolateThresholdBytes: contentLengthIsolateThreshold,
        emitPerformanceTrace: emitResponsePerformanceTrace,
        onMeasurement: (event, attributes) {
          if (emitResponsePerformanceTrace || event != 'performance.http.response.transform') {
            _talker.debug(_formatMeasurement(event, attributes));
          }
        },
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

String _formatMeasurement(String event, Map<String, Object?> attributes) =>
    '$event ${attributes.entries.map((entry) => '${entry.key}=${entry.value}').join(' ')}';
