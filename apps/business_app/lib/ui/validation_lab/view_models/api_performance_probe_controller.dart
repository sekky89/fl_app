import 'package:fl_app/core/logging/app_logging.dart';
import 'package:fl_app/data/api/api_performance_probe.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ApiPerformanceProbePhase { idle, running, completed, failed }

final class ApiPerformanceProbeState {
  const ApiPerformanceProbeState({
    this.phase = ApiPerformanceProbePhase.idle,
    this.baseUrl = 'http://127.0.0.1:8080',
    this.payload = ApiProbePayload.large,
    this.gzip = true,
    this.delay = Duration.zero,
    this.result,
  });

  final ApiPerformanceProbePhase phase;
  final String baseUrl;
  final ApiProbePayload payload;
  final bool gzip;
  final Duration delay;
  final ApiPerformanceProbeResult? result;

  String get observableValue {
    final value = result;
    if (value == null) return 'phase=${phase.name}';
    return 'phase=${phase.name};items=${value.itemCount};bytes=${value.responseBodyBytes};'
        'totalMs=${value.total.inMicroseconds / 1000};httpMs=${value.httpTotal.inMicroseconds / 1000};'
        'asyncWaitMs=${value.asynchronousWaitApproximation.inMicroseconds / 1000};'
        'decodeMs=${value.responseTransform.inMicroseconds / 1000};'
        'modelMs=${value.generatedModelConversionApproximation.inMicroseconds / 1000}';
  }

  ApiPerformanceProbeState copyWith({
    ApiPerformanceProbePhase? phase,
    String? baseUrl,
    ApiProbePayload? payload,
    bool? gzip,
    Duration? delay,
    ApiPerformanceProbeResult? result,
    bool clearResult = false,
  }) => ApiPerformanceProbeState(
    phase: phase ?? this.phase,
    baseUrl: baseUrl ?? this.baseUrl,
    payload: payload ?? this.payload,
    gzip: gzip ?? this.gzip,
    delay: delay ?? this.delay,
    result: clearResult ? null : result ?? this.result,
  );
}

final measuredApiClientFactoryProvider = Provider<MeasuredApiClientFactory>(
  (ref) => MeasuredApiClientFactory(diagnostics: ref.watch(developmentDioDiagnosticsProvider)),
);

final apiPerformanceProbeRunnerProvider = Provider<ApiPerformanceProbeRunner>(
  (ref) => ApiPerformanceProbe(ref.watch(measuredApiClientFactoryProvider)),
);

final apiPerformanceProbeControllerProvider =
    NotifierProvider.autoDispose<ApiPerformanceProbeController, ApiPerformanceProbeState>(
      ApiPerformanceProbeController.new,
    );

final class ApiPerformanceProbeController extends Notifier<ApiPerformanceProbeState> {
  @override
  ApiPerformanceProbeState build() => const ApiPerformanceProbeState();

  void setBaseUrl(String value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(baseUrl: value.trim(), clearResult: true, phase: ApiPerformanceProbePhase.idle);
  }

  void setPayload(ApiProbePayload value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(payload: value, clearResult: true, phase: ApiPerformanceProbePhase.idle);
  }

  void setGzip(bool value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(gzip: value, clearResult: true, phase: ApiPerformanceProbePhase.idle);
  }

  void setDelay(Duration value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(delay: value, clearResult: true, phase: ApiPerformanceProbePhase.idle);
  }

  Future<void> run() async {
    if (state.phase == ApiPerformanceProbePhase.running || state.baseUrl.isEmpty) return;
    final request = ApiPerformanceProbeRequest(
      baseUrl: state.baseUrl,
      payload: state.payload,
      gzip: state.gzip,
      delay: state.delay,
    );
    state = state.copyWith(phase: ApiPerformanceProbePhase.running, clearResult: true);
    ref.read(appLoggerProvider).info('api.performance.probe.started');
    try {
      final result = await ref.read(apiPerformanceProbeRunnerProvider).run(request);
      state = state.copyWith(phase: ApiPerformanceProbePhase.completed, result: result);
      ref.read(appLoggerProvider).info('api.performance.probe.completed');
    } catch (error, stackTrace) {
      state = state.copyWith(phase: ApiPerformanceProbePhase.failed, clearResult: true);
      ref.read(appLoggerProvider).error('api.performance.probe.failed', error, stackTrace);
    }
  }
}
