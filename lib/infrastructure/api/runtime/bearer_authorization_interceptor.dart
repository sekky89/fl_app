import 'package:dio/dio.dart';

/// Resolves the current access token for every request and owns the
/// transport-level Authorization header.
final class BearerAuthorizationInterceptor extends Interceptor {
  /// Reads the current access token for each outgoing request.
  BearerAuthorizationInterceptor(this._accessToken);

  /// Transport-owned HTTP header carrying the bearer token.
  static const headerName = 'Authorization';

  final Future<String?> Function() _accessToken;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final token = (await _accessToken())?.trim();
      if (token == null || token.isEmpty) {
        options.headers.remove(headerName);
      } else {
        options.headers[headerName] = 'Bearer $token';
      }
      handler.next(options);
    } on Object catch (error, stackTrace) {
      handler.reject(DioException(requestOptions: options, error: error, stackTrace: stackTrace));
    }
  }
}
