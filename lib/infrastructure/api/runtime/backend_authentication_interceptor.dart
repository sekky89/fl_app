import 'package:dio/dio.dart';
import 'package:fl_app/domain/auth/authentication.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_coalescing_interceptor.dart';

/// Refreshes rejected credentials once before ending the active login session.
final class BackendAuthenticationInterceptor extends Interceptor {
  /// Connects backend rejection to SDK renewal and app-owned session teardown.
  BackendAuthenticationInterceptor(
    this._dio,
    this._onUnauthorized, {
    this.accessToken,
    this.refreshAccessToken,
    this.currentAuthenticationGeneration,
    this.logger,
  });

  final Dio _dio;
  final Future<void> Function() _onUnauthorized;

  /// Reads the token currently held by the SDK.
  final Future<String?> Function()? accessToken;

  /// Forces SDK renewal after the backend rejects the current token.
  final Future<String?> Function()? refreshAccessToken;

  /// Identifies the authentication attempt that started each request.
  final int Function()? currentAuthenticationGeneration;

  static const String _requestGenerationKey = apiAuthenticationGenerationKey;
  static const _retriedKey = '_fl_app_authentication_retried';

  /// Receives an unexpected teardown failure without replacing the HTTP error.
  final AppLogger? logger;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (currentAuthenticationGeneration case final current?) {
      options.extra.putIfAbsent(_requestGenerationKey, current);
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final current = currentAuthenticationGeneration;
    final requestGeneration = err.requestOptions.extra[_requestGenerationKey];
    if (err.response?.statusCode != 401 || (current != null && requestGeneration != current())) {
      handler.next(err);
      return;
    }
    if (err.requestOptions.extra[_retriedKey] == true || refreshAccessToken == null) {
      await _expireSession();
      handler.next(err);
      return;
    }

    try {
      final sentToken = err.requestOptions.headers['Authorization'];
      var token = await accessToken?.call();
      if (token == null || token.isEmpty || sentToken == 'Bearer $token') {
        token = await refreshAccessToken!();
      }
      if (current != null && requestGeneration != current()) {
        handler.next(err);
        return;
      }
      if (token == null || token.isEmpty) {
        await _expireSession();
        handler.next(err);
        return;
      }
      // Backend authorization runs before the operation handler, so its 401
      // guarantees that this request has not applied a business update.
      err.requestOptions.extra[_retriedKey] = true;
      handler.resolve(await _dio.fetch<Object?>(err.requestOptions));
    } on AuthenticationException catch (error) {
      if (error.kind == AuthenticationFailureKind.expired) {
        if (current == null || requestGeneration == current()) await _expireSession();
        handler.next(err);
      } else {
        handler.next(
          DioException(
            requestOptions: err.requestOptions,
            type: error.kind == AuthenticationFailureKind.network
                ? DioExceptionType.connectionError
                : DioExceptionType.unknown,
            error: error,
          ),
        );
      }
    } on DioException catch (retryError) {
      handler.next(retryError);
    } on Object catch (error, stackTrace) {
      logger?.error(AppLogEvent.authenticationAdapterFailed, error, stackTrace);
      handler.next(DioException(requestOptions: err.requestOptions, error: error, stackTrace: stackTrace));
    }
  }

  Future<void> _expireSession() async {
    try {
      await _onUnauthorized();
    } on Object catch (teardownError, stackTrace) {
      logger?.error(AppLogEvent.authenticationExpired, teardownError, stackTrace);
    }
  }
}
