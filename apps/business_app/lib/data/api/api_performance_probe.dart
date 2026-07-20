import 'package:api_client/api_client.dart';
import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:fl_app/domain/validation/api_performance_probe.dart';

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
        headers: {
          'X-Mock-Size': request.payload.name,
          'X-Mock-Gzip': request.gzip ? 'true' : 'false',
          'X-Mock-Delay-Ms': request.delay.inMilliseconds.toString(),
        },
      );
      stopwatch.stop();

      final extra = response.requestOptions.extra;
      final httpTotalUs = extra[ResponseBodyByteCountingTransformer.httpTotalMicrosecondsExtraKey] as int? ?? 0;
      final generatedConversionUs = (stopwatch.elapsedMicroseconds - httpTotalUs).clamp(
        0,
        stopwatch.elapsedMicroseconds,
      );
      return ApiPerformanceProbeResult(
        itemCount: response.data?.items.length ?? 0,
        responseBodyBytes: extra[ResponseBodyByteCountingTransformer.responseBodyBytesExtraKey] as int? ?? 0,
        responseTransformInputBytes:
            extra[ResponseBodyByteCountingTransformer.responseTransformInputBytesExtraKey] as int? ?? 0,
        backgroundIsolateExpected:
            extra[ResponseBodyByteCountingTransformer.backgroundIsolateExpectedExtraKey] as bool? ?? false,
        total: stopwatch.elapsed,
        httpTotal: _microseconds(httpTotalUs),
        asynchronousWaitApproximation: _microseconds(
          extra[ResponseBodyByteCountingTransformer.asynchronousWaitMicrosecondsExtraKey] as int? ?? 0,
        ),
        requestEncode: _microseconds(
          extra[ResponseBodyByteCountingTransformer.requestEncodeMicrosecondsExtraKey] as int? ?? 0,
        ),
        responseTransform: _microseconds(
          extra[ResponseBodyByteCountingTransformer.responseTransformMicrosecondsExtraKey] as int? ?? 0,
        ),
        generatedModelConversionApproximation: _microseconds(generatedConversionUs),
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

Duration _microseconds(num value) => Duration(microseconds: value.round());
