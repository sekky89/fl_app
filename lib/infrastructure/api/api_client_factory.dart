import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/api/api_client_connection.dart';
import 'package:fl_app/infrastructure/api/api_runtime.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_coalescing_interceptor.dart';
import 'package:fl_app/infrastructure/api/runtime/api_update_retry_interceptor.dart';
import 'package:fl_app/infrastructure/api/runtime/backend_authentication_interceptor.dart';
import 'package:fl_app/infrastructure/logging/development_dio_diagnostics.dart';

/// Creates generated API clients for normal application traffic.
///
/// Dio owns the default [FusedTransformer] response-transform policy. Local
/// development diagnostics may wrap that policy when explicitly composed.
final class ApiClientFactory {
  /// Composes optional diagnostics, event logging, and per-request token reading.
  const ApiClientFactory({
    this.diagnostics,
    this.logger,
    this.accessToken,
    this.refreshAccessToken,
    this.onUnauthorized,
    this.currentAuthenticationGeneration,
    this.coordinator,
    this.retryWait,
  });

  /// Optional detailed local-development transport diagnostics.
  final DevelopmentDioDiagnostics? diagnostics;

  /// Optional application event logger.
  final AppLogger? logger;

  /// Reads the current SDK-managed token immediately before a request.
  final Future<String?> Function()? accessToken;

  /// Forces SDK-managed token renewal after a backend 401.
  final Future<String?> Function()? refreshAccessToken;

  /// Called when a backend response rejects the active login session.
  final Future<void> Function()? onUnauthorized;

  /// Distinguishes responses from earlier authentication attempts.
  final int Function()? currentAuthenticationGeneration;

  /// Session-shared execution registry supplied by application composition.
  final ApiRequestCoordinator? coordinator;

  /// Replaceable retry waiting for deterministic transport tests.
  final ApiRetryWait? retryWait;

  /// Creates a connection whose transport lifecycle belongs to the caller.
  ApiClientConnection create(String baseUrl) {
    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    dio.interceptors.add(
      ApiRequestCoalescingInterceptor(
        dio,
        coordinator ?? InMemoryApiRequestCoordinator(),
        currentAuthenticationGeneration: currentAuthenticationGeneration,
      ),
    );
    if (onUnauthorized case final callback?) {
      dio.interceptors.add(
        BackendAuthenticationInterceptor(
          dio,
          callback,
          accessToken: accessToken,
          refreshAccessToken: refreshAccessToken,
          currentAuthenticationGeneration: currentAuthenticationGeneration,
          logger: logger,
        ),
      );
    }
    final tokenReader = accessToken;
    if (tokenReader != null) {
      dio.interceptors.add(
        BearerAuthorizationInterceptor(tokenReader, currentAuthenticationGeneration: currentAuthenticationGeneration),
      );
    }
    dio.interceptors.add(
      ApiUpdateRetryInterceptor(dio, currentAuthenticationGeneration: currentAuthenticationGeneration, wait: retryWait),
    );
    final appLogger = logger;
    if (appLogger != null) {
      dio.transformer = _ResponseDecodeLoggingTransformer(dio.transformer, appLogger);
    }
    diagnostics?.attachTo(dio);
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
