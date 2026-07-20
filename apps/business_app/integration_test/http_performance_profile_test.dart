import 'dart:io';

import 'package:fl_app/core/logging/development_dio_diagnostics.dart';
import 'package:fl_app/data/api/api_performance_probe.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:talker/talker.dart';

import '../tool/src/http_performance_profile.dart';
import '../tool/src/flutter_runtime_performance_monitor.dart';

const _baseUrl = String.fromEnvironment('HTTP_PROFILE_BASE_URL');
const _payloads = String.fromEnvironment('HTTP_PROFILE_PAYLOADS', defaultValue: 'small,large');
const _gzipModes = String.fromEnvironment('HTTP_PROFILE_GZIP', defaultValue: 'false,true');
const _serverDelaysMs = String.fromEnvironment('HTTP_PROFILE_DELAYS_MS', defaultValue: '0,250');
const _thresholds = String.fromEnvironment('HTTP_PROFILE_THRESHOLDS', defaultValue: '-1,51200');
const _iterations = int.fromEnvironment('HTTP_PROFILE_ITERATIONS', defaultValue: 3);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  test('profiles generated client HTTP response processing', () async {
    if (_baseUrl.isEmpty) {
      fail('HTTP_PROFILE_BASE_URL is required; point it to `mise run api:mock:run`.');
    }
    final configuration = HttpPerformanceProfileConfiguration(
      baseUrl: _baseUrl,
      payloads: parsePayloads(_payloads),
      gzipModes: parseGzipModes(_gzipModes),
      serverDelays: parseServerDelays(_serverDelaysMs),
      isolateThresholdBytes: parseThresholds(_thresholds),
      iterations: _iterations,
    );
    final talker = Talker(settings: TalkerSettings(enabled: false));
    final runner = HttpPerformanceProfileRunner(
      (threshold) => ApiPerformanceProbe(
        MeasuredApiClientFactory(diagnostics: DevelopmentDioDiagnostics(talker), isolateThresholdBytes: threshold),
        reuseClient: true,
      ),
      onSample: (sample) => stdout.writeln('HTTP_PROFILE_RESULT ${sample.toNdjson()}'),
      runtimeMonitor: FlutterHttpRuntimePerformanceMonitor(),
    );

    final samples = await runner.run(configuration);

    stdout.writeln(
      'HTTP_PROFILE_SUMMARY '
      '{"schemaVersion":2,"sampleCount":${samples.length},"scenarioCount":${configuration.scenarios.length}}',
    );
  });
}
