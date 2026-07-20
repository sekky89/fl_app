import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/core/logging/development_dio_diagnostics.dart';

/// Creates generated API clients with one response-transform policy in debug,
/// profile, and release builds.
final class MeasuredApiClientFactory {
  const MeasuredApiClientFactory({
    this.diagnostics,
    this.isolateThresholdBytes = 50 * 1024,
    this.connectTimeout = const Duration(seconds: 10),
    this.sendTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 30),
  });

  final DevelopmentDioDiagnostics? diagnostics;
  final int isolateThresholdBytes;
  final Duration connectTimeout;
  final Duration sendTimeout;
  final Duration receiveTimeout;

  ApiClient create(String baseUrl) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        sendTimeout: sendTimeout,
        receiveTimeout: receiveTimeout,
      ),
    );
    final developmentDiagnostics = diagnostics;
    if (developmentDiagnostics == null) {
      dio.transformer = FusedTransformer(contentLengthIsolateThreshold: isolateThresholdBytes);
    } else {
      developmentDiagnostics.attachTo(dio, contentLengthIsolateThreshold: isolateThresholdBytes);
    }
    return ApiClient(dio: dio, basePathOverride: baseUrl);
  }
}
