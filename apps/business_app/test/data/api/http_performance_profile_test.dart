import 'dart:convert';

import 'package:fl_app/data/api/api_performance_probe.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../tool/src/http_performance_profile.dart';
import '../../../tool/src/flutter_runtime_performance_monitor.dart';

void main() {
  test('runs the cartesian profile matrix and emits stable machine-readable samples', () async {
    final emitted = <HttpPerformanceSample>[];
    final createdThresholds = <int>[];
    final probes = <_FakeProbe>[];
    final monitor = _FakeRuntimeMonitor();
    final runner = HttpPerformanceProfileRunner(
      (threshold) {
        createdThresholds.add(threshold);
        final probe = _FakeProbe();
        probes.add(probe);
        return probe;
      },
      onSample: emitted.add,
      runtimeMonitor: monitor,
    );
    const configuration = HttpPerformanceProfileConfiguration(
      baseUrl: 'http://127.0.0.1:8080',
      payloads: [ApiProbePayload.small, ApiProbePayload.large],
      gzipModes: [false, true],
      serverDelays: [Duration.zero, Duration(milliseconds: 25)],
      isolateThresholdBytes: [-1, 51200],
      iterations: 2,
    );

    final samples = await runner.run(configuration);

    expect(samples, hasLength(32));
    expect(emitted, samples);
    expect(createdThresholds.toSet(), {-1, 51200});
    expect(createdThresholds, hasLength(2));
    expect(probes, everyElement(predicate<_FakeProbe>((probe) => probe.closed)));
    expect(probes.fold<int>(0, (total, probe) => total + probe.runCount), 48); // 32 samples + 16 warmups.
    final json = jsonDecode(samples.last.toNdjson()) as Map<String, dynamic>;
    expect(monitor.startCount, 32);
    expect(monitor.stopCount, 32);
    expect(json['schemaVersion'], 2);
    expect(json['itemCount'], 5000);
    expect(json['responseTransformInputBytes'], 1024 * 1024);
    expect(json['backgroundIsolateExpected'], isTrue);
    expect((json['scenario'] as Map<String, dynamic>)['isolateThresholdBytes'], 51200);
    expect((json['runtime'] as Map<String, dynamic>)['maxEventLoopDelayUs'], 20000);
    expect((json['runtime'] as Map<String, dynamic>)['jankyFrameCount'], 1);
    expect((json['durationsUs'] as Map<String, dynamic>)['responseDecode'], 3000);
    expect((json['durationsUs'] as Map<String, dynamic>)['generatedModelConversionApproximation'], 4000);
  });

  test('parses profile dimensions and rejects invalid thresholds', () {
    expect(parsePayloads('small, large'), [ApiProbePayload.small, ApiProbePayload.large]);
    expect(parseGzipModes('off,on'), [false, true]);
    expect(parseServerDelays('0,250'), [Duration.zero, const Duration(milliseconds: 250)]);
    expect(parseThresholds('-1,0,51200'), [-1, 0, 51200]);
    expect(
      () => const HttpPerformanceProfileConfiguration(
        baseUrl: 'http://localhost:8080',
        payloads: [ApiProbePayload.small],
        gzipModes: [false],
        serverDelays: [Duration.zero],
        isolateThresholdBytes: [-2],
      ).validate(),
      throwsArgumentError,
    );
  });
}

final class _FakeProbe implements ClosableApiPerformanceProbeRunner {
  var runCount = 0;
  var closed = false;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    runCount++;
    return ApiPerformanceProbeResult(
      itemCount: request.payload == ApiProbePayload.small ? 2 : 5000,
      responseBodyBytes: request.payload == ApiProbePayload.small ? 1024 : 1024 * 1024,
      responseTransformInputBytes: request.payload == ApiProbePayload.small ? 1024 : 1024 * 1024,
      backgroundIsolateExpected: request.payload == ApiProbePayload.large,
      total: const Duration(milliseconds: 20),
      httpTotal: const Duration(milliseconds: 16),
      asynchronousWaitApproximation: const Duration(milliseconds: 12),
      requestEncode: Duration.zero,
      responseTransform: const Duration(milliseconds: 3),
      generatedModelConversionApproximation: const Duration(milliseconds: 4),
    );
  }

  @override
  Future<void> close() async => closed = true;
}

final class _FakeRuntimeMonitor implements HttpRuntimePerformanceMonitor {
  var startCount = 0;
  var stopCount = 0;

  @override
  Future<void> start() async => startCount++;

  @override
  Future<HttpRuntimePerformanceMetrics> stop() async {
    stopCount++;
    return const HttpRuntimePerformanceMetrics(
      eventLoopProbeCount: 10,
      maxEventLoopDelay: Duration(milliseconds: 20),
      eventLoopDelaysOver16ms: 1,
      frameCount: 3,
      jankyFrameCount: 1,
      maxFrameTotal: Duration(milliseconds: 18),
    );
  }
}
