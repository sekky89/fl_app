import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http_performance_harness/src/api_performance_probe.dart';
import 'package:http_performance_harness/src/flutter_runtime_performance_monitor.dart';
import 'package:http_performance_harness/src/http_performance_profile.dart';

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
    final largeThresholdSample = samples.firstWhere(
      (sample) => sample.scenario.payload == ApiProbePayload.large && sample.scenario.isolateThresholdBytes == 51200,
    );
    final json = jsonDecode(largeThresholdSample.toNdjson()) as Map<String, dynamic>;
    expect(monitor.startCount, 32);
    expect(monitor.stopCount, 32);
    expect(json['schemaVersion'], 3);
    expect(json['itemCount'], 5000);
    expect(json['expectedItemCount'], 5000);
    expect(json['responseTransformInputBytes'], 1024 * 1024);
    expect(json['backgroundIsolateExpected'], isTrue);
    expect((json['scenario'] as Map<String, dynamic>)['isolateThresholdBytes'], 51200);
    expect((json['runtime'] as Map<String, dynamic>)['maxEventLoopDelayUs'], 20000);
    expect((json['runtime'] as Map<String, dynamic>)['jankyFrameCount'], 1);
    expect((json['durationsUs'] as Map<String, dynamic>)['responseDecode'], 3000);
    expect((json['durationsUs'] as Map<String, dynamic>)['generatedModelConversionApproximation'], 4000);
    expect(samples.take(16).map((sample) => sample.iteration).toSet(), {1});
    expect(samples.skip(16).take(16).map((sample) => sample.iteration).toSet(), {2});
    expect(samples[16].scenario.id, configuration.scenarios.elementAt(5).id);
  });

  test('parses profile dimensions and rejects invalid thresholds', () {
    expect(parsePayloads('small, large, heavy'), [ApiProbePayload.small, ApiProbePayload.large, ApiProbePayload.heavy]);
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

  test('adds scenario and iteration context and closes probes after a sample failure', () async {
    final probe = _FailingProbe();
    final runner = HttpPerformanceProfileRunner((_) => probe, runtimeMonitor: _FakeRuntimeMonitor());
    const configuration = HttpPerformanceProfileConfiguration(
      baseUrl: 'http://127.0.0.1:8080',
      payloads: [ApiProbePayload.small],
      gzipModes: [false],
      serverDelays: [Duration.zero],
      isolateThresholdBytes: [51200],
      iterations: 1,
      warmupIterations: 0,
    );

    await expectLater(
      runner.run(configuration),
      throwsA(
        isA<HttpPerformanceScenarioFailure>()
            .having((failure) => failure.scenarioId, 'scenarioId', configuration.scenarios.single.id)
            .having((failure) => failure.iteration, 'iteration', 1)
            .having((failure) => failure.cause, 'cause', isA<FormatException>()),
      ),
    );
    expect(probe.closed, isTrue);
  });

  test('rejects an inconclusive runtime sample when runtime evidence is required', () async {
    final probe = _FakeProbe();
    final runner = HttpPerformanceProfileRunner((_) => probe);
    const configuration = HttpPerformanceProfileConfiguration(
      baseUrl: 'http://127.0.0.1:8080',
      payloads: [ApiProbePayload.heavy],
      gzipModes: [false],
      serverDelays: [Duration.zero],
      isolateThresholdBytes: [51200],
      iterations: 1,
      warmupIterations: 0,
      requireRuntimeEvidence: true,
    );

    await expectLater(
      runner.run(configuration),
      throwsA(
        isA<HttpPerformanceScenarioFailure>().having(
          (failure) => failure.cause,
          'cause',
          isA<StateError>().having((error) => error.message, 'message', contains('inconclusive')),
        ),
      ),
    );
    expect(probe.closed, isTrue);
  });
}

final class _FakeProbe implements ClosableApiPerformanceProbeRunner {
  var runCount = 0;
  var closed = false;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) async {
    runCount++;
    return ApiPerformanceProbeResult(
      itemCount: request.payload.expectedItemCount,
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
      measurementDuration: Duration(milliseconds: 40),
      eventLoopProbeCount: 10,
      totalEventLoopDelay: Duration(milliseconds: 25),
      maxEventLoopDelay: Duration(milliseconds: 20),
      eventLoopDelaysOver16ms: 1,
      frameCount: 3,
      jankyFrameCount: 1,
      maxFrameTotal: Duration(milliseconds: 18),
    );
  }
}

final class _FailingProbe implements ClosableApiPerformanceProbeRunner {
  var closed = false;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) {
    throw const FormatException('invalid response');
  }

  @override
  Future<void> close() async => closed = true;
}
