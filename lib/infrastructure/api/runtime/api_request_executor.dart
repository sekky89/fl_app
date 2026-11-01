import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_cancellation.dart';
import 'package:fl_app/infrastructure/api/runtime/api_transport_exception.dart';

/// Transport request receiving its owned Dio cancellation token.
typedef ApiRequest<T> = Future<T> Function(CancelToken cancelToken);

/// Owns request deadlines, transport cancellation, and Dio error normalization.
final class ApiRequestExecutor {
  /// Creates an executor, rejecting a non-positive request deadline.
  factory ApiRequestExecutor({Duration timeout = const Duration(seconds: 15)}) {
    if (timeout <= Duration.zero) {
      throw ArgumentError.value(timeout, 'timeout', 'must be positive');
    }
    return ApiRequestExecutor._(timeout);
  }

  const ApiRequestExecutor._(this.timeout);

  /// Deadline enforced for a request before a timeout failure is returned.
  final Duration timeout;

  /// Executes a request with deadline, cancellation, and normalized failures.
  Future<T> execute<T>(
    ApiRequest<T> request, {
    ApiRequestCancellation? cancellation,
    bool normalizeDioErrors = true,
  }) async {
    final cancelToken = CancelToken();
    final removeCancellationListener = cancellation?.addListener(() => cancelToken.cancel('caller cancelled'));
    try {
      if (cancellation?.isCancelled ?? false) {
        throw const ApiTransportException(ApiTransportFailureKind.cancelled);
      }
      return await request(cancelToken).timeout(
        timeout,
        onTimeout: () {
          cancelToken.cancel('request timeout');
          throw const ApiTransportException(ApiTransportFailureKind.timeout);
        },
      );
    } on ApiTransportException {
      rethrow;
    } on DioException catch (error) {
      if (!normalizeDioErrors) rethrow;
      throw _normalizeDioException(error);
    } finally {
      removeCancellationListener?.call();
    }
  }
}

ApiTransportException _normalizeDioException(DioException error) {
  if (error.error case final ApiTransportException failure) return failure;
  final response = error.response;
  final kind = switch (error.type) {
    DioExceptionType.cancel => ApiTransportFailureKind.cancelled,
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout => ApiTransportFailureKind.timeout,
    DioExceptionType.connectionError => ApiTransportFailureKind.connection,
    DioExceptionType.badCertificate => ApiTransportFailureKind.badCertificate,
    DioExceptionType.badResponse => ApiTransportFailureKind.httpResponse,
    DioExceptionType.unknown when response != null => ApiTransportFailureKind.httpResponse,
    DioExceptionType.unknown => ApiTransportFailureKind.unknown,
  };
  return ApiTransportException(kind, statusCode: response?.statusCode, responseBody: response?.data, cause: error);
}
