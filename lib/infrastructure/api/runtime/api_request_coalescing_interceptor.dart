import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_cancellation.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_coordinator.dart';
import 'package:fl_app/infrastructure/api/runtime/api_request_executor.dart';
import 'package:fl_app/infrastructure/api/runtime/api_transport_exception.dart';

/// Covers an entire update, including authentication renewal and transport retries.
final class ApiRequestCoalescingInterceptor extends Interceptor {
  /// Must precede token acquisition and the retry interceptors.
  ApiRequestCoalescingInterceptor(this._dio, this._coordinator, {this.currentAuthenticationGeneration});

  final Dio _dio;
  final ApiRequestCoordinator _coordinator;

  /// Current application authentication lifetime, captured before asynchronous work.
  final int Function()? currentAuthenticationGeneration;

  /// Infrastructure-only context for explicit cancellation by a logical owner.
  static const ownerCancellationKey = 'api.logical_owner_cancellation';
  static const _internalKey = 'api.coalesced_internal';

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.extra[_internalKey] == true ||
        !const {'POST', 'PUT', 'PATCH', 'DELETE'}.contains(options.method.toUpperCase())) {
      handler.next(options);
      return;
    }
    String? key;
    for (final header in options.headers.entries) {
      if (header.key.toLowerCase() == 'idempotency-key' && header.value is String) key = header.value as String;
    }
    if (key == null || key.isEmpty) {
      handler.next(options);
      return;
    }
    final generation = currentAuthenticationGeneration?.call() ?? 0;
    try {
      final snapshot = ApiRequestSnapshot(
        method: options.method,
        target: options.uri,
        body: options.data,
        headers: options.headers,
      );
      final token = options.cancelToken;
      final waiterScope = ApiRequestCancellationScope();
      if (token != null) {
        if (token.isCancelled) waiterScope.cancel();
        // A caller's CancelToken controls its wait, never the shared transport.
        unawaited(token.whenCancel.then((_) => waiterScope.cancel()));
      }
      try {
        final response = await _coordinator.execute<Response<Object?>>(
          identity: ApiRequestIdentity(authenticationGeneration: generation, logicalRequestId: key),
          snapshot: snapshot,
          ownerCancellation: options.extra[ownerCancellationKey] as ApiRequestCancellation?,
          waiterCancellation: waiterScope.cancellation,
          send: (cancellation) => ApiRequestExecutor().execute(
            (sharedToken) => _dio.fetch<Object?>(
              options.copyWith(
                data: snapshot.body,
                headers: Map.of(snapshot.headers),
                cancelToken: sharedToken,
                extra: {...options.extra, _internalKey: true, apiAuthenticationGenerationKey: generation},
              ),
            ),
            cancellation: cancellation,
            normalizeDioErrors: false,
          ),
        );
        if (currentAuthenticationGeneration != null && generation != currentAuthenticationGeneration!()) {
          throw const ApiTransportException(ApiTransportFailureKind.cancelled);
        }
        handler.resolve(response);
      } finally {
        waiterScope.dispose();
      }
    } on Object catch (error, stackTrace) {
      handler.reject(
        error is DioException
            ? error
            : DioException(
                requestOptions: options,
                type: error is ApiTransportException && error.kind == ApiTransportFailureKind.cancelled
                    ? DioExceptionType.cancel
                    : DioExceptionType.unknown,
                error: error,
                stackTrace: stackTrace,
              ),
      );
    }
  }
}

/// Preserves the captured authentication lifetime across all internal replays.
const apiAuthenticationGenerationKey = 'api.authentication_generation';
