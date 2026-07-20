import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/core/logging/development_dio_diagnostics.dart';

/// Creates generated API clients with one response-transform policy in debug,
/// profile, and release builds.
final class MeasuredApiClientFactory {
  const MeasuredApiClientFactory({this.diagnostics, this.isolateThresholdBytes = 50 * 1024});

  final DevelopmentDioDiagnostics? diagnostics;
  final int isolateThresholdBytes;

  ApiClient create(String baseUrl) {
    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    final developmentDiagnostics = diagnostics;
    if (developmentDiagnostics == null) {
      dio.transformer = FusedTransformer(contentLengthIsolateThreshold: isolateThresholdBytes);
    } else {
      developmentDiagnostics.attachTo(dio, contentLengthIsolateThreshold: isolateThresholdBytes);
    }
    return ApiClient(dio: dio, basePathOverride: baseUrl);
  }
}
