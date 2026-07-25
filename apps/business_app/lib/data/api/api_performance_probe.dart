import 'package:api_client/api_client.dart';
import 'package:api_runtime/api_runtime.dart';
import 'package:fl_app/data/api/measured_api_client.dart';

export 'package:fl_app/domain/validation/api_performance_probe.dart';

final class ApiPerformanceProbe implements ClosableApiPerformanceProbeRunner {
  ApiPerformanceProbe(this._clientFactory, {this.reuseClient = false});

  final MeasuredApiClientFactory _clientFactory;
  final bool reuseClient;
  ApiClient? _client;
  String? _clientBaseUrl;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    final client = _clientFor(request.baseUrl);
    final stopwatch = Stopwatch()..start();
    try {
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
    } finally {
      if (!reuseClient) client.dio.close(force: true);
    }
  }

  ApiClient _clientFor(String baseUrl) {
    if (!reuseClient) return _clientFactory.create(baseUrl);
    final current = _client;
    if (current != null && _clientBaseUrl == baseUrl) return current;
    current?.dio.close(force: true);
    _clientBaseUrl = baseUrl;
    return _client = _clientFactory.create(baseUrl);
  }

  @override
  Future<void> close() async {
    final client = _client;
    _client = null;
    _clientBaseUrl = null;
    client?.dio.close(force: true);
  }
}
