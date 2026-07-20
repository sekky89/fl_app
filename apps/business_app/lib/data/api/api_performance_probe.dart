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
    required this.total,
    required this.httpTotal,
    required this.asynchronousWaitApproximation,
    required this.requestEncode,
    required this.responseTransform,
    required this.generatedModelConversionApproximation,
  });

  final int itemCount;
  final int responseBodyBytes;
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

final class ApiPerformanceProbe implements ApiPerformanceProbeRunner {
  const ApiPerformanceProbe(this._clientFactory);

  final MeasuredApiClientFactory _clientFactory;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    final client = _clientFactory.create(request.baseUrl);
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
      client.dio.close(force: true);
    }
  }
}

Duration _microseconds(num value) => Duration(microseconds: value.round());
