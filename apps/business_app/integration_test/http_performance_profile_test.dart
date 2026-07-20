import 'dart:io';

import 'package:fl_app/data/logging/development_dio_diagnostics.dart';
import 'package:fl_app/data/api/api_performance_probe.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:flutter/widgets.dart';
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
const _warmupIterations = int.fromEnvironment('HTTP_PROFILE_WARMUP_ITERATIONS', defaultValue: 1);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('profiles generated client HTTP response processing', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(hours: 1),
          builder: (_, value, child) => Opacity(opacity: 0.5 + (value / 2), child: child),
          child: const ColoredBox(color: Color(0xFF000000)),
        ),
      ),
    );
    await tester.pump();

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
      warmupIterations: _warmupIterations,
      requireRuntimeEvidence: true,
    );
    final expectedSampleCount = configuration.scenarios.length * configuration.iterations;
    final reportedSamples = <Map<String, Object?>>[];
    void updateReportData({required bool completed}) {
      binding.reportData = {
        'httpProfileSamples': List<Map<String, Object?>>.unmodifiable(reportedSamples),
        'httpProfileSummary': {
          'schemaVersion': 3,
          'sampleCount': reportedSamples.length,
          'expectedSampleCount': expectedSampleCount,
          'scenarioCount': configuration.scenarios.length,
          'completed': completed,
        },
      };
    }

    updateReportData(completed: false);
    final talker = Talker(settings: TalkerSettings(enabled: false));
    final runner = HttpPerformanceProfileRunner(
      (threshold) => ApiPerformanceProbe(
        MeasuredApiClientFactory(diagnostics: DevelopmentDioDiagnostics(talker), isolateThresholdBytes: threshold),
        reuseClient: true,
      ),
      onSample: (sample) {
        reportedSamples.add(sample.toJson());
        updateReportData(completed: false);
        stdout.writeln('HTTP_PROFILE_RESULT ${sample.toNdjson()}');
      },
      runtimeMonitor: FlutterHttpRuntimePerformanceMonitor(),
    );

    final samples = await runner.run(configuration);

    if (samples.length != reportedSamples.length) {
      fail('Runner returned ${samples.length} samples but reported ${reportedSamples.length}.');
    }
    updateReportData(completed: true);
    await tester.pumpWidget(const SizedBox.shrink());

    stdout.writeln(
      'HTTP_PROFILE_SUMMARY '
      '{"schemaVersion":3,"sampleCount":${samples.length},"scenarioCount":${configuration.scenarios.length}}',
    );
  }, timeout: const Timeout(Duration(minutes: 10)));
}
