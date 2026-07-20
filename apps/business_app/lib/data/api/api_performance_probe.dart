import 'package:api_client/api_client.dart';
import 'package:fl_app/core/logging/development_dio_diagnostics.dart';
import 'package:fl_app/data/api/measured_api_client.dart';

enum ApiProbePayload { small, large }

final class ApiPerformanceProbeRequest {
  const ApiPerformanceProbeRequest({
    required this.baseUrl,
    this.payload = ApiProbePayload.large,
    this.gzip = true,
    this.delay = Duration.zero,
  });

  final String baseUrl;
  final ApiProbePayload payload;
  final bool gzip;
  final Duration delay;
}

final class ApiPerformanceProbeResult {
  const ApiPerformanceProbeResult({
    required this.itemCount,
    required this.responseBodyBytes,
    required this.responseTransformInputBytes,
    required this.backgroundIsolateExpected,
    required this.total,
    required this.httpTotal,
    required this.asynchronousWaitApproximation,
    required this.requestEncode,
    required this.responseTransform,
    required this.generatedModelConversionApproximation,
  });

  final int itemCount;
  final int responseBodyBytes;
  final int responseTransformInputBytes;

  /// Whether Dio's public threshold contract selected background decoding.
  /// This is an expectation derived from the transform input size, not a
  /// direct observation of isolate execution.
  final bool backgroundIsolateExpected;
  final Duration total;
  final Duration httpTotal;
  final Duration asynchronousWaitApproximation;
  final Duration requestEncode;
  final Duration responseTransform;

  /// Time spent by generated request/response serialization outside Dio.
  /// For this GET probe it is dominated by OpenAPI model deserialization.
  final Duration generatedModelConversionApproximation;
}

abstract interface class ApiPerformanceProbeRunner {
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request);
}

abstract interface class ClosableApiPerformanceProbeRunner implements ApiPerformanceProbeRunner {
  Future<void> close();
}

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
