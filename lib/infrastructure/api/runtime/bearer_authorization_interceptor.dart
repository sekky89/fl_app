import 'package:dio/dio.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_coalescing_interceptor.dart';

/// Resolves the current access token for every request and owns the
/// transport-level Authorization header.
final class BearerAuthorizationInterceptor extends Interceptor {
  /// Reads the current access token for each outgoing request.
  BearerAuthorizationInterceptor(this._accessToken, {this.currentAuthenticationGeneration});

  /// Rejects credentials resolved after the request authentication lifetime ended.
  final int Function()? currentAuthenticationGeneration;

  /// Transport-owned HTTP header carrying the bearer token.
  static const headerName = 'Authorization';

  final Future<String?> Function() _accessToken;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final generation = options.extra[apiAuthenticationGenerationKey];
      final token = (await _accessToken())?.trim();
      if (generation != null &&
          currentAuthenticationGeneration != null &&
          generation != currentAuthenticationGeneration!()) {
        handler.reject(
          DioException.requestCancelled(requestOptions: options, reason: 'authentication generation changed'),
        );
        return;
      }
      for (final name in options.headers.keys.toList()) {
        if (name.toLowerCase() == headerName.toLowerCase()) options.headers.remove(name);
      }
      if (token != null && token.isNotEmpty) {
        options.headers[headerName] = 'Bearer $token';
      }
      handler.next(options);
    } on Object catch (error, stackTrace) {
      handler.reject(DioException(requestOptions: options, error: error, stackTrace: stackTrace));
    }
  }
}
