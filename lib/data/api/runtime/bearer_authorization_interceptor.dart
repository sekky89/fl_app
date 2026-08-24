import 'package:dio/dio.dart';
import 'package:fl_app/domain/auth/authentication.dart';

/// Resolves the current access token for every request and owns the
/// transport-level Authorization header.
final class BearerAuthorizationInterceptor extends Interceptor {
  BearerAuthorizationInterceptor(this._accessTokenProvider);

  static const headerName = 'Authorization';

  final AccessTokenProvider _accessTokenProvider;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final token = (await _accessTokenProvider.accessToken())?.trim();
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
