import 'package:api_client/api_client.dart';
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
  ApiClient? _client;
  String? _clientBaseUrl;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    final client = _clientFor(request.baseUrl);
    final stopwatch = Stopwatch()..start();
    final response = await client.getWorkflowsApi().listStep1Items(
      workflowId: 'inventory',
      acceptLanguage: 'ja',
      pageSize: 100,
      headers: apiPerformanceProbeHeaders(request),
    );
    stopwatch.stop();

    return apiPerformanceProbeResult(
      itemCount: response.data?.items.length ?? 0,
      total: stopwatch.elapsed,
      requestOptions: response.requestOptions,
    );
  }

  ApiClient _clientFor(String baseUrl) {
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
    return _client = ApiClient(dio: dio, basePathOverride: baseUrl);
  }

  @override
  Future<void> close() async {
    final client = _client;
    _client = null;
    _clientBaseUrl = null;
    client?.dio.close(force: true);
  }
}
