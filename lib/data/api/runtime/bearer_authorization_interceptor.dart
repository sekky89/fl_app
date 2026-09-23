import 'package:dio/dio.dart';

/// Resolves the current access token for every request and owns the
/// transport-level Authorization header.
final class BearerAuthorizationInterceptor extends Interceptor {
  BearerAuthorizationInterceptor(this._accessToken);

  static const headerName = 'Authorization';

  final Future<String?> Function() _accessToken;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final token = (await _accessToken())?.trim();
      if (token == null || token.isEmpty) {
        options.headers.remove(headerName);
      } else {
        options.headers[headerName] = 'Bearer $token';
      }
      handler.next(options);
    } on Object catch (error, stackTrace) {
      handler.reject(
        DioException(requestOptions: options, type: DioExceptionType.unknown, error: error, stackTrace: stackTrace),
      );
    }
  }
}
