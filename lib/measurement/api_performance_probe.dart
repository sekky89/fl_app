import 'package:api_client_swagger_poc/api_client_swagger_poc.dart';
import 'package:api_runtime/api_runtime.dart';
import 'package:dio/dio.dart';

export 'package:api_runtime/api_runtime.dart'
    show
        ApiPerformanceProbeRequest,
        ApiPerformanceProbeResult,
        ApiPerformanceProbeRunner,
        ApiProbePayload,
        ClosableApiPerformanceProbeRunner;

/// Generated-client probe injected only by the measurement entrypoint.
final class ApiPerformanceProbe implements ClosableApiPerformanceProbeRunner {
  ApiPerformanceProbe({required this.isolateThresholdBytes});

  final int isolateThresholdBytes;
  _MeasurementApiClient? _client;
  String? _clientBaseUrl;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    final client = _clientFor(request.baseUrl);
    final stopwatch = Stopwatch()..start();
    final response = await client.client.workflows.listStep1Items(
      workflowId: 'inventory',
      acceptLanguage: AcceptLanguage.ja,
      pageSize: 100,
      options: RequestOptions(path: '', headers: apiPerformanceProbeHeaders(request)),
    );
    stopwatch.stop();

    return apiPerformanceProbeResult(
      itemCount: response.data.items.length,
      total: stopwatch.elapsed,
      requestOptions: response.response.requestOptions,
    );
  }

  _MeasurementApiClient _clientFor(String baseUrl) {
    final current = _client;
    if (current != null && _clientBaseUrl == baseUrl) return current;
    current?.dio.close(force: true);
    _clientBaseUrl = baseUrl;
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );
    dio.transformer = ResponseBodyByteCountingTransformer(
      FusedTransformer(contentLengthIsolateThreshold: isolateThresholdBytes),
      isolateThresholdBytes: isolateThresholdBytes,
    );
    dio.interceptors.add(HttpLifecycleTimingInterceptor());
    return _client = _MeasurementApiClient(ApiClient(dio, baseUrl: baseUrl), dio);
  }

  @override
  Future<void> close() async {
    final client = _client;
    _client = null;
    _clientBaseUrl = null;
    client?.dio.close(force: true);
  }
}

final class _MeasurementApiClient {
  const _MeasurementApiClient(this.client, this.dio);

  final ApiClient client;
  final Dio dio;
}
