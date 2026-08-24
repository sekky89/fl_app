import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/data/api/api_client_connection.dart';
import 'package:fl_app/data/api/api_runtime.dart';
import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';

/// Creates generated API clients for normal application traffic.
///
/// Dio owns the default [FusedTransformer] response-transform policy. Local
/// development diagnostics may wrap that policy when explicitly composed.
final class ApiClientFactory {
  const ApiClientFactory({this.diagnostics, this.logger, this.accessTokenProvider});

  final DevelopmentDioDiagnostics? diagnostics;
  final AppLogger? logger;
  final AccessTokenProvider? accessTokenProvider;

  ApiClientConnection create(String baseUrl) {
    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    final tokenProvider = accessTokenProvider;
    if (tokenProvider != null) {
      dio.interceptors.add(BearerAuthorizationInterceptor(tokenProvider));
    }
    final appLogger = logger;
    if (appLogger != null) {
      dio.transformer = _ResponseDecodeLoggingTransformer(dio.transformer, appLogger);
    }
    diagnostics?.attachTo(dio, responseTransformer: dio.transformer);
    return ApiClientConnection(
      client: ApiClient(dio, baseUrl: baseUrl),
      dio: dio,
    );
  }
}

/// Reports failures without replacing Dio's response-transform policy.
final class _ResponseDecodeLoggingTransformer extends Transformer {
  _ResponseDecodeLoggingTransformer(this._delegate, this._logger);

  final Transformer _delegate;
  final AppLogger _logger;

  @override
  Future<String> transformRequest(RequestOptions options) => _delegate.transformRequest(options);

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    try {
      return await _delegate.transformResponse(options, responseBody);
    } catch (error, stackTrace) {
      _logger.error(
        AppLogEvent.responseDecodeFailed,
        error,
        stackTrace,
        context: AppLogContext(attributes: {'method': options.method}),
      );
      rethrow;
    }
  }
}
