import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_coalescing_interceptor.dart';

/// Cancellable backoff wait, injectable without real-time delays.
typedef ApiRetryWait = Future<void> Function(Duration delay, CancelToken? cancellation);

/// Retries transport failures for updates carrying the same UUIDv7 operation key.
final class ApiUpdateRetryInterceptor extends Interceptor {
  /// Creates the transport policy, optionally tied to an authentication lifetime.
  ApiUpdateRetryInterceptor(this._dio, {this.currentAuthenticationGeneration, ApiRetryWait? wait})
    : _waitForRetry = wait ?? _wait;

  final ApiRetryWait _waitForRetry;

  final Dio _dio;

  /// Prevents a request from being resent after its login session has changed.
  final int Function()? currentAuthenticationGeneration;

  static const _retryingKey = '_fl_app_update_retrying';
  static const String _generationKey = apiAuthenticationGenerationKey;
  static final _uuidV7 = RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-7[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.extra[_retryingKey] != true) {
      if (currentAuthenticationGeneration case final current?) {
        options.extra.putIfAbsent(_generationKey, current);
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final options = err.requestOptions;
    if (options.extra[_retryingKey] == true || !_eligible(options) || !_isCommunicationFailure(err)) {
      handler.next(err);
      return;
    }

    var failure = err;
    for (var retry = 0; retry < 5; retry++) {
      try {
        _checkCancellation(options);
        await _waitForRetry(Duration(milliseconds: 100 * (1 << retry)), options.cancelToken);
        _checkCancellation(options);
        final data = options.data;
        final replay = options.copyWith(
          data: data is FormData ? data.clone() : data,
          extra: {...options.extra, _retryingKey: true},
        );
        handler.resolve(await _dio.fetch<Object?>(replay));
        return;
      } on DioException catch (error) {
        failure = error;
        if (!_isCommunicationFailure(error)) break;
      }
    }
    handler.next(failure);
  }

  bool _eligible(RequestOptions options) {
    if (!const {'POST', 'PUT', 'PATCH', 'DELETE'}.contains(options.method.toUpperCase()) || options.data is Stream) {
      return false;
    }
    for (final header in options.headers.entries) {
      if (header.key.toLowerCase() == 'idempotency-key') {
        final value = header.value;
        return value is String && _uuidV7.hasMatch(value);
      }
    }
    return false;
  }

  void _checkCancellation(RequestOptions options) {
    if (options.cancelToken?.cancelError case final error?) throw error;
    final current = currentAuthenticationGeneration;
    if (current != null && options.extra[_generationKey] != current()) {
      throw DioException.requestCancelled(requestOptions: options, reason: 'authentication generation changed');
    }
  }
}

bool _isCommunicationFailure(DioException error) => switch (error.type) {
  DioExceptionType.connectionError ||
  DioExceptionType.connectionTimeout ||
  DioExceptionType.sendTimeout ||
  DioExceptionType.receiveTimeout => true,
  _ => false,
};

Future<void> _wait(Duration delay, CancelToken? cancellation) => Future.any([
  Future<void>.delayed(delay),
  if (cancellation != null) cancellation.whenCancel.then<void>((error) => throw error),
]);
