import 'dart:async';

import 'package:fl_app/domain/validation/api_performance_probe.dart';
import 'package:fl_app/app/composition/devtools/api_performance_probe_providers.dart';
import 'package:fl_app/ui/devtools/validation/pages/validation_lab/api_performance_probe_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('runs one probe at a time and exposes timing values for automation', () async {
    final runner = _ControlledRunner();
    final container = ProviderContainer(overrides: [apiPerformanceProbeRunnerProvider.overrideWithValue(runner)]);
    addTearDown(container.dispose);
    final subscription = container.listen(apiPerformanceProbeControllerProvider, (_, _) {});
    addTearDown(subscription.close);
    final controller = container.read(apiPerformanceProbeControllerProvider.notifier);

    controller
      ..setBaseUrl(' http://127.0.0.1:8080 ')
      ..setPayload(ApiProbePayload.small)
      ..setGzip(false)
      ..setDelay(const Duration(milliseconds: 25));
    final first = controller.run();
    final duplicate = controller.run();

    expect(runner.calls, 1);
    expect(container.read(apiPerformanceProbeControllerProvider).phase, ApiPerformanceProbePhase.running);
    expect(runner.lastRequest?.baseUrl, 'http://127.0.0.1:8080');
    expect(runner.lastRequest?.payload, ApiProbePayload.small);
    expect(runner.lastRequest?.gzip, isFalse);
    expect(runner.lastRequest?.delay, const Duration(milliseconds: 25));

    runner.complete(_result());
    await Future.wait([first, duplicate]);

    final state = container.read(apiPerformanceProbeControllerProvider);
    expect(state.phase, ApiPerformanceProbePhase.completed);
    expect(state.observableValue, contains('items=5000'));
    expect(state.observableValue, contains('asyncWaitMs=7.0'));
    expect(state.observableValue, contains('modelMs=3.0'));
  });
}

ApiPerformanceProbeResult _result() => const ApiPerformanceProbeResult(
  itemCount: 5000,
  responseBodyBytes: 1200000,
  responseTransformInputBytes: 1200000,
  backgroundIsolateExpected: true,
  total: Duration(milliseconds: 25),
  httpTotal: Duration(milliseconds: 22),
  asynchronousWaitApproximation: Duration(milliseconds: 7),
  requestEncode: Duration(milliseconds: 1),
  responseTransform: Duration(milliseconds: 14),
  generatedModelConversionApproximation: Duration(milliseconds: 3),
);

final class _ControlledRunner implements ApiPerformanceProbeRunner {
  final _completer = Completer<ApiPerformanceProbeResult>();
  int calls = 0;
  ApiPerformanceProbeRequest? lastRequest;

  @override
  Future<ApiPerformanceProbeResult> run(ApiPerformanceProbeRequest request) {
    calls++;
    lastRequest = request;
    return _completer.future;
  }

  void complete(ApiPerformanceProbeResult result) => _completer.complete(result);
}
