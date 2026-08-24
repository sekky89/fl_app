import 'package:fl_app/app/composition/devtools/api_performance_probe_providers.dart';
import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/validation/api_performance_probe.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_performance_probe_controller.freezed.dart';
part 'api_performance_probe_controller.g.dart';

enum ApiPerformanceProbePhase { idle, running, completed, failed }

@freezed
abstract class ApiPerformanceProbeState with _$ApiPerformanceProbeState {
  const ApiPerformanceProbeState._();

  const factory ApiPerformanceProbeState({
    @Default(ApiPerformanceProbePhase.idle) ApiPerformanceProbePhase phase,
    @Default('http://127.0.0.1:8080') String baseUrl,
    @Default(ApiProbePayload.large) ApiProbePayload payload,
    @Default(true) bool gzip,
    @Default(Duration.zero) Duration delay,
    ApiPerformanceProbeResult? result,
  }) = _ApiPerformanceProbeState;

  String get observableValue {
    final value = result;
    if (value == null) return 'phase=${phase.name}';
    return 'phase=${phase.name};items=${value.itemCount};bytes=${value.responseBodyBytes};'
        'totalMs=${value.total.inMicroseconds / 1000};httpMs=${value.httpTotal.inMicroseconds / 1000};'
        'asyncWaitMs=${value.asynchronousWaitApproximation.inMicroseconds / 1000};'
        'decodeMs=${value.responseTransform.inMicroseconds / 1000};'
        'modelMs=${value.generatedModelConversionApproximation.inMicroseconds / 1000}';
  }
}

@riverpod
final class ApiPerformanceProbeController extends _$ApiPerformanceProbeController {
  @override
  ApiPerformanceProbeState build() => const ApiPerformanceProbeState();

  void setBaseUrl(String value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(baseUrl: value.trim(), result: null, phase: ApiPerformanceProbePhase.idle);
  }

  void setPayload(ApiProbePayload value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(payload: value, result: null, phase: ApiPerformanceProbePhase.idle);
  }

  void setGzip(bool value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(gzip: value, result: null, phase: ApiPerformanceProbePhase.idle);
  }

  void setDelay(Duration value) {
    if (state.phase == ApiPerformanceProbePhase.running) return;
    state = state.copyWith(delay: value, result: null, phase: ApiPerformanceProbePhase.idle);
  }

  Future<void> run() async {
    if (state.phase == ApiPerformanceProbePhase.running || state.baseUrl.isEmpty) return;
    final request = ApiPerformanceProbeRequest(
      baseUrl: state.baseUrl,
      payload: state.payload,
      gzip: state.gzip,
      delay: state.delay,
    );
    state = state.copyWith(phase: ApiPerformanceProbePhase.running, result: null);
    ref.read(appLoggerProvider).info(AppLogEvent.apiPerformanceProbeStarted);
    try {
      final result = await ref.read(apiPerformanceProbeRunnerProvider).run(request);
      state = state.copyWith(phase: ApiPerformanceProbePhase.completed, result: result);
      ref.read(appLoggerProvider).info(AppLogEvent.apiPerformanceProbeCompleted);
    } catch (error, stackTrace) {
      state = state.copyWith(phase: ApiPerformanceProbePhase.failed, result: null);
      ref.read(appLoggerProvider).error(AppLogEvent.apiPerformanceProbeFailed, error, stackTrace);
    }
  }
}
