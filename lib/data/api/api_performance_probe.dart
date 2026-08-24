import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:fl_app/data/api/api_client_connection.dart';
import 'package:fl_app/data/api/api_runtime.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:fl_app/domain/validation/api_performance_probe.dart';

export 'package:fl_app/domain/validation/api_performance_probe.dart';

final class ApiPerformanceProbe implements ClosableApiPerformanceProbeRunner {
  ApiPerformanceProbe(this._clientFactory, {this.reuseClient = false});

  final MeasuredApiClientFactory _clientFactory;
  final bool reuseClient;
  ApiClientConnection? _client;
  String? _clientBaseUrl;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    final client = _clientFor(request.baseUrl);
    final stopwatch = Stopwatch()..start();
    try {
      final response = await client.workflows.listStep1Items(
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
    } finally {
      if (!reuseClient) client.close(force: true);
    }
  }

  ApiClientConnection _clientFor(String baseUrl) {
    if (!reuseClient) return _clientFactory.create(baseUrl);
    final current = _client;
    if (current != null && _clientBaseUrl == baseUrl) return current;
    current?.close(force: true);
    _clientBaseUrl = baseUrl;
    return _client = _clientFactory.create(baseUrl);
  }

  @override
  Future<void> close() async {
    final client = _client;
    _client = null;
    _clientBaseUrl = null;
    client?.close(force: true);
  }
}
