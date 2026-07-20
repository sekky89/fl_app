enum ApiProbePayload {
  small(expectedItemCount: 2),
  large(expectedItemCount: 5000),
  heavy(expectedItemCount: 100000);

  const ApiProbePayload({required this.expectedItemCount});

  final int expectedItemCount;
}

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
