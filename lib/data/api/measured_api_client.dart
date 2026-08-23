import 'package:api_client_swagger_poc/api_client_swagger_poc.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/data/api/api_client_connection.dart';
import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/domain/observability/app_observability.dart';

/// Creates generated API clients with one response-transform policy in debug,
/// profile, and release builds.
final class MeasuredApiClientFactory {
  const MeasuredApiClientFactory({
    this.diagnostics,
    this.logger,
    this.performanceLogger,
    this.isolateThresholdBytes = 50 * 1024,
    this.connectTimeout = const Duration(seconds: 10),
    this.sendTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 30),
  });

  final DevelopmentDioDiagnostics? diagnostics;
  final AppLogger? logger;
  final AppPerformanceLogger? performanceLogger;
  final int isolateThresholdBytes;
  final Duration connectTimeout;
  final Duration sendTimeout;
  final Duration receiveTimeout;

  ApiClientConnection create(String baseUrl) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
      ),
    );
    final fusedTransformer = FusedTransformer(contentLengthIsolateThreshold: isolateThresholdBytes);
    final observedTransformer = _ObservableResponseTransformer(
      fusedTransformer,
      isolateThresholdBytes: isolateThresholdBytes,
      logger: logger,
      performanceLogger: performanceLogger,
    );
    final developmentDiagnostics = diagnostics;
    if (developmentDiagnostics == null) {
      dio.transformer = observedTransformer;
    } else {
      developmentDiagnostics.attachTo(
        dio,
        contentLengthIsolateThreshold: isolateThresholdBytes,
        responseTransformer: observedTransformer,
        emitResponsePerformanceTrace: performanceLogger == null,
      );
    }
    return ApiClientConnection(
      client: ApiClient(dio, baseUrl: baseUrl),
      dio: dio,
    );
  }
}

/// Observes the real Dio transform Future. FusedTransformer owns its isolate
/// internally, so this boundary deliberately does not claim direct isolate
/// execution; it records every decode failure that escapes that implementation.
final class _ObservableResponseTransformer extends Transformer {
  _ObservableResponseTransformer(
    this._delegate, {
    required this.isolateThresholdBytes,
    this.logger,
    this.performanceLogger,
  });

  final Transformer _delegate;
  final int isolateThresholdBytes;
  final AppLogger? logger;
  final AppPerformanceLogger? performanceLogger;

  @override
  Future<String> transformRequest(RequestOptions options) => _delegate.transformRequest(options);

  @override
  Future<dynamic> transformResponse(RequestOptions options, ResponseBody responseBody) async {
    final context = AppLogContext(
      attributes: {
        'backgroundIsolateExpected': '${_backgroundIsolateExpected(responseBody)}',
        'method': options.method,
      },
    );
    try {
      final performance = performanceLogger;
      if (performance == null) return await _delegate.transformResponse(options, responseBody);
      return await performance.trace(
        AppPerformanceBoundary.responseDecode,
        () => _delegate.transformResponse(options, responseBody),
        context: context,
      );
    } catch (error, stackTrace) {
      logger?.error(AppLogEvent.responseDecodeFailed, error, stackTrace, context: context);
      rethrow;
    }
  }

  bool _backgroundIsolateExpected(ResponseBody responseBody) {
    final header = responseBody.headers[Headers.contentLengthHeader];
    final length = header == null || header.isEmpty ? null : int.tryParse(header.first);
    return isolateThresholdBytes >= 0 && length != null && length >= isolateThresholdBytes;
  }
}
