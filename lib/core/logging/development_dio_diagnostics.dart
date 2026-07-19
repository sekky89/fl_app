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
  final TalkerDioLogger _logger;

  void attachTo(Dio dio) {
    if (dio.transformer is! ResponseBodyByteCountingTransformer) {
      dio.transformer = ResponseBodyByteCountingTransformer(dio.transformer);
    }
    if (!dio.interceptors.any((interceptor) => identical(interceptor, _logger))) {
      dio.interceptors.add(_logger);
      dio.interceptors.add(_ResponseBodyByteLogger(_talker));
    }
  }
}

class ResponseBodyByteCountingTransformer extends Transformer {
  ResponseBodyByteCountingTransformer(this._delegate);

  static const responseBodyBytesExtraKey = 'app.responseBodyBytes';

  final Transformer _delegate;

  @override
  Future<String> transformRequest(RequestOptions options) => _delegate.transformRequest(options);

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    var responseBodyBytes = 0;
    responseBody.stream = responseBody.stream.map((chunk) {
      responseBodyBytes += chunk.length;
      return chunk;
    });

    try {
      return await _delegate.transformResponse(options, responseBody);
    } finally {
      options.extra[responseBodyBytesExtraKey] = responseBodyBytes;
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
