import 'package:fl_app/measurement/api_performance_probe.dart';
import 'package:fl_app/measurement/flutter_runtime_performance_monitor.dart';
import 'package:fl_app/measurement/http_performance_profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const httpMeasurementEnabled = bool.fromEnvironment('ENABLE_HTTP_MEASUREMENT', defaultValue: false);

void main() {
  if (!httpMeasurementEnabled) {
    throw StateError(
      'The measurement entrypoint requires '
      '--dart-define=ENABLE_HTTP_MEASUREMENT=true.',
    );
  }
  runHttpMeasurementEntryPoint(
    probeFactory: (threshold) => ApiPerformanceProbe(isolateThresholdBytes: threshold),
    runtimeMonitor: FlutterHttpRuntimePerformanceMonitor(),
  );
}

void runHttpMeasurementEntryPoint({
  required ApiPerformanceProbeFactory probeFactory,
  required HttpRuntimePerformanceMonitor runtimeMonitor,
}) {
  runApp(
    ProviderScope(
      child: _HttpMeasurementApp(probeFactory: probeFactory, runtimeMonitor: runtimeMonitor),
    ),
  );
}

HttpPerformanceProfileRunner createHttpMeasurementProfileRunner({HttpPerformanceSampleSink? onSample}) {
  if (!httpMeasurementEnabled) {
    throw StateError(
      'HTTP measurement is disabled for this build. '
      'Pass --dart-define=ENABLE_HTTP_MEASUREMENT=true.',
    );
  }
  return HttpPerformanceProfileRunner(
    (threshold) => ApiPerformanceProbe(isolateThresholdBytes: threshold),
    onSample: onSample,
    runtimeMonitor: FlutterHttpRuntimePerformanceMonitor(),
  );
}

final class _HttpMeasurementApp extends StatelessWidget {
  const _HttpMeasurementApp({required this.probeFactory, required this.runtimeMonitor});

  final ApiPerformanceProbeFactory probeFactory;
  final HttpRuntimePerformanceMonitor runtimeMonitor;

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      body: Center(
        child: Text(
          'HTTP measurement entrypoint ready\n'
          '${probeFactory.runtimeType}\n'
          '${runtimeMonitor.runtimeType}',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
