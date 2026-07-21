import 'dart:convert';
import 'dart:developer';

import 'package:http_performance_harness/src/api_performance_probe.dart';
import 'package:http_performance_harness/src/flutter_runtime_performance_monitor.dart';

typedef ApiPerformanceProbeFactory = ApiPerformanceProbeRunner Function(int isolateThresholdBytes);
typedef HttpPerformanceSampleSink = void Function(HttpPerformanceSample sample);

final class HttpPerformanceScenarioFailure implements Exception {
  const HttpPerformanceScenarioFailure({required this.scenarioId, required this.iteration, required this.cause});

  final String scenarioId;
  final int iteration;
  final Object cause;

  @override
  String toString() => 'HTTP profile scenario $scenarioId iteration $iteration failed: $cause';
}

final class HttpPerformanceProfileConfiguration {
  const HttpPerformanceProfileConfiguration({
    required this.baseUrl,
    required this.payloads,
    required this.gzipModes,
    required this.serverDelays,
    required this.isolateThresholdBytes,
    this.iterations = 3,
    this.warmupIterations = 1,
    this.requireRuntimeEvidence = false,
  });

  final String baseUrl;
  final List<ApiProbePayload> payloads;
  final List<bool> gzipModes;
  final List<Duration> serverDelays;
  final List<int> isolateThresholdBytes;
  final int iterations;
  final int warmupIterations;
  final bool requireRuntimeEvidence;

  void validate() {
    final uri = Uri.tryParse(baseUrl);
    if (uri == null || !uri.hasScheme || !uri.hasAuthority || (uri.scheme != 'http' && uri.scheme != 'https')) {
      throw ArgumentError.value(baseUrl, 'baseUrl', 'must be an absolute HTTP(S) URL');
    }
    if (payloads.isEmpty || gzipModes.isEmpty || serverDelays.isEmpty || isolateThresholdBytes.isEmpty) {
      throw ArgumentError('Profile dimensions must not be empty.');
    }
    if (serverDelays.any((delay) => delay.isNegative)) {
      throw ArgumentError.value(serverDelays, 'serverDelays', 'must not contain negative durations');
    }
    if (isolateThresholdBytes.any((threshold) => threshold < -1)) {
      throw ArgumentError.value(
        isolateThresholdBytes,
        'isolateThresholdBytes',
        'must contain -1 (disabled), 0 (always), or a positive byte threshold',
      );
    }
    if (iterations < 1) {
      throw ArgumentError.value(iterations, 'iterations', 'must be at least one');
    }
    if (warmupIterations < 0) {
      throw ArgumentError.value(warmupIterations, 'warmupIterations', 'must not be negative');
    }
  }

  Iterable<HttpPerformanceScenario> get scenarios sync* {
    for (final payload in payloads) {
      for (final gzip in gzipModes) {
        for (final delay in serverDelays) {
          for (final threshold in isolateThresholdBytes) {
            yield HttpPerformanceScenario(
              payload: payload,
              gzip: gzip,
              serverDelay: delay,
              isolateThresholdBytes: threshold,
            );
          }
        }
      }
    }
  }
}

final class HttpPerformanceScenario {
  const HttpPerformanceScenario({
    required this.payload,
    required this.gzip,
    required this.serverDelay,
    required this.isolateThresholdBytes,
  });

  final ApiProbePayload payload;
  final bool gzip;
  final Duration serverDelay;
  final int isolateThresholdBytes;

  String get id =>
      '${payload.name}-gzip-${gzip ? 'on' : 'off'}-delay-${serverDelay.inMilliseconds}ms-threshold-$isolateThresholdBytes';

  Map<String, Object?> toJson() => {
    'id': id,
    'payload': payload.name,
    'gzip': gzip,
    'serverDelayMs': serverDelay.inMilliseconds,
    'isolateThresholdBytes': isolateThresholdBytes,
  };
}

final class HttpPerformanceSample {
  const HttpPerformanceSample({
    required this.scenario,
    required this.iteration,
    required this.result,
    required this.runtimeMetrics,
  });

  final HttpPerformanceScenario scenario;
  final int iteration;
  final ApiPerformanceProbeResult result;
  final HttpRuntimePerformanceMetrics runtimeMetrics;

  Map<String, Object?> toJson() => {
    'schemaVersion': 3,
    'scenario': scenario.toJson(),
    'iteration': iteration,
    'itemCount': result.itemCount,
    'expectedItemCount': scenario.payload.expectedItemCount,
    'responseBodyBytes': result.responseBodyBytes,
    'responseTransformInputBytes': result.responseTransformInputBytes,
    'backgroundIsolateExpected': result.backgroundIsolateExpected,
    'runtime': runtimeMetrics.toJson(),
    'durationsUs': {
      'total': result.total.inMicroseconds,
      'httpTotal': result.httpTotal.inMicroseconds,
      'httpWaitApproximation': result.asynchronousWaitApproximation.inMicroseconds,
      'requestEncode': result.requestEncode.inMicroseconds,
      'responseDecode': result.responseTransform.inMicroseconds,
      'generatedModelConversionApproximation': result.generatedModelConversionApproximation.inMicroseconds,
    },
  };

  String toNdjson() => jsonEncode(toJson());
}

final class HttpPerformanceProfileRunner {
  const HttpPerformanceProfileRunner(
    this._probeFactory, {
    this.onSample,
    this.runtimeMonitor = const NoopHttpRuntimePerformanceMonitor(),
  });

  final ApiPerformanceProbeFactory _probeFactory;
  final HttpPerformanceSampleSink? onSample;
  final HttpRuntimePerformanceMonitor runtimeMonitor;

  Future<List<HttpPerformanceSample>> run(HttpPerformanceProfileConfiguration configuration) async {
    configuration.validate();
    final samples = <HttpPerformanceSample>[];
    final probes = <int, ApiPerformanceProbeRunner>{};
    final scenarios = configuration.scenarios.toList(growable: false);
    final rotationStride = _coprimeStride(scenarios.length);
    try {
      for (final scenario in scenarios) {
        final probe = probes.putIfAbsent(
          scenario.isolateThresholdBytes,
          () => _probeFactory(scenario.isolateThresholdBytes),
        );
        for (var warmup = 0; warmup < configuration.warmupIterations; warmup++) {
          await probe.run(_requestFor(configuration, scenario));
        }
      }
      for (var iteration = 1; iteration <= configuration.iterations; iteration++) {
        // Rotate the fixed matrix between repetitions so device temperature,
        // GC, and host load do not always affect the same scenario position.
        // A coprime stride visits every start position before repeating.
        final offset = ((iteration - 1) * rotationStride) % scenarios.length;
        for (var position = 0; position < scenarios.length; position++) {
          final scenario = scenarios[(position + offset) % scenarios.length];
          final probe = probes[scenario.isolateThresholdBytes]!;
          final timeline = TimelineTask()..start('http.profile.sample', arguments: scenario.toJson());
          var monitorStarted = false;
          try {
            await runtimeMonitor.start();
            monitorStarted = true;
            final result = await probe.run(_requestFor(configuration, scenario));
            final runtimeMetrics = await runtimeMonitor.stop();
            monitorStarted = false;
            final expectedItemCount = scenario.payload.expectedItemCount;
            if (result.itemCount != expectedItemCount) {
              throw StateError(
                'Scenario ${scenario.id} returned ${result.itemCount} items; expected $expectedItemCount. '
                'Verify that HTTP_PROFILE_BASE_URL points to the strict measurement mock API.',
              );
            }
            if (result.responseBodyBytes <= 0 || result.responseTransformInputBytes <= 0) {
              throw StateError('Scenario ${scenario.id} did not report a non-empty response body.');
            }
            if (configuration.requireRuntimeEvidence && !runtimeMetrics.eventLoopObservationValid) {
              throw StateError(
                'Scenario ${scenario.id} produced no valid main-isolate event-loop observation. '
                'The artifact would be inconclusive.',
              );
            }
            final sample = HttpPerformanceSample(
              scenario: scenario,
              iteration: iteration,
              result: result,
              runtimeMetrics: runtimeMetrics,
            );
            samples.add(sample);
            onSample?.call(sample);
            _recordBoundaryMetadata(sample);
            timeline.finish(arguments: sample.toJson());
          } catch (error, stackTrace) {
            if (monitorStarted) {
              try {
                await runtimeMonitor.stop();
              } on Object {
                // Preserve the first failure; the monitor owns best-effort cleanup.
              }
            }
            timeline.finish(arguments: {'scenario': scenario.id, 'iteration': iteration, 'outcome': 'failure'});
            Error.throwWithStackTrace(
              HttpPerformanceScenarioFailure(scenarioId: scenario.id, iteration: iteration, cause: error),
              stackTrace,
            );
          }
        }
      }
    } finally {
      for (final probe in probes.values) {
        if (probe is ClosableApiPerformanceProbeRunner) await probe.close();
      }
    }
    return samples;
  }

  ApiPerformanceProbeRequest _requestFor(
    HttpPerformanceProfileConfiguration configuration,
    HttpPerformanceScenario scenario,
  ) => ApiPerformanceProbeRequest(
    baseUrl: configuration.baseUrl,
    payload: scenario.payload,
    gzip: scenario.gzip,
    delay: scenario.serverDelay,
  );

  void _recordBoundaryMetadata(HttpPerformanceSample sample) {
    final result = sample.result;
    final common = {
      'scenario': sample.scenario.id,
      'iteration': sample.iteration,
      'isolateThresholdBytes': sample.scenario.isolateThresholdBytes,
    };
    Timeline.instantSync(
      'http.wait.approximation',
      arguments: {...common, 'elapsedUs': result.asynchronousWaitApproximation.inMicroseconds},
    );
    Timeline.instantSync(
      'http.response.decode',
      arguments: {
        ...common,
        'elapsedUs': result.responseTransform.inMicroseconds,
        'responseBodyBytes': result.responseBodyBytes,
        'responseTransformInputBytes': result.responseTransformInputBytes,
        'backgroundIsolateExpected': result.backgroundIsolateExpected,
      },
    );
    Timeline.instantSync(
      'http.generated_model_conversion.approximation',
      arguments: {...common, 'elapsedUs': result.generatedModelConversionApproximation.inMicroseconds},
    );
  }
}

int _coprimeStride(int length) {
  for (var candidate = length ~/ 3; candidate < length; candidate++) {
    if (candidate > 0 && _greatestCommonDivisor(candidate, length) == 1) return candidate;
  }
  return 1;
}

int _greatestCommonDivisor(int left, int right) {
  while (right != 0) {
    final remainder = left % right;
    left = right;
    right = remainder;
  }
  return left;
}

List<ApiProbePayload> parsePayloads(String source) => _tokens(source)
    .map((value) {
      return switch (value) {
        'small' => ApiProbePayload.small,
        'large' => ApiProbePayload.large,
        'heavy' => ApiProbePayload.heavy,
        _ => throw FormatException('Unsupported payload: $value'),
      };
    })
    .toList(growable: false);

List<bool> parseGzipModes(String source) => _tokens(source)
    .map((value) {
      return switch (value) {
        'true' || 'on' || '1' => true,
        'false' || 'off' || '0' => false,
        _ => throw FormatException('Unsupported gzip mode: $value'),
      };
    })
    .toList(growable: false);

List<Duration> parseServerDelays(String source) =>
    _tokens(source).map((value) => Duration(milliseconds: int.parse(value))).toList(growable: false);

List<int> parseThresholds(String source) => _tokens(source).map(int.parse).toList(growable: false);

List<String> _tokens(String source) => source
    .split(',')
    .map((value) => value.trim().toLowerCase())
    .where((value) => value.isNotEmpty)
    .toList(growable: false);
