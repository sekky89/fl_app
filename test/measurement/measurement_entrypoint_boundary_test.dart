import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('normal entrypoints do not import measurement sources', () {
    final packageRoot = Directory.current;
    for (final entrypoint in [
      packageRoot.uri.resolve('lib/main.dart'),
      packageRoot.uri.resolve('lib/main_dev.dart'),
      packageRoot.uri.resolve('lib/main_stg.dart'),
      packageRoot.uri.resolve('lib/main_prod.dart'),
    ]) {
      final file = File.fromUri(entrypoint);
      if (!file.existsSync()) continue;
      expect(
        file.readAsStringSync(),
        isNot(contains('measurement')),
        reason: '${file.path} must not root the measurement dependency graph',
      );
    }
  });

  test('measurement entrypoint owns compile-time guard and concrete injection', () {
    final packageRoot = Directory.current;
    final source = File.fromUri(packageRoot.uri.resolve('lib/measurement_main.dart')).readAsStringSync();

    expect(source, contains('bool.fromEnvironment('));
    expect(source, contains("'ENABLE_HTTP_MEASUREMENT'"));
    expect(source, contains('ApiPerformanceProbe(isolateThresholdBytes: threshold)'));
    expect(source, contains('FlutterHttpRuntimePerformanceMonitor()'));
    expect(source, contains('runHttpMeasurementEntryPoint('));
  });

  test('measurement driver remains separate from the normal smoke driver', () {
    final packageRoot = Directory.current;

    expect(
      File.fromUri(packageRoot.uri.resolve('integration_test/http_performance_profile_test.dart')).existsSync(),
      isTrue,
    );
    expect(File.fromUri(packageRoot.uri.resolve('test_driver/http_performance_profile.dart')).existsSync(), isTrue);
    expect(File.fromUri(packageRoot.uri.resolve('test_driver/integration_test.dart')).existsSync(), isTrue);
  });
}
