import 'package:fl_app/app/composition/logging/logging_providers.dart';
import 'package:fl_app/data/api/api_performance_probe.dart';
import 'package:fl_app/data/api/measured_api_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'api_performance_probe_providers.g.dart';

@Riverpod(keepAlive: true)
MeasuredApiClientFactory measuredApiClientFactory(Ref ref) => MeasuredApiClientFactory(
  diagnostics: ref.watch(developmentDioDiagnosticsProvider),
  logger: ref.watch(appLoggerProvider),
  performanceLogger: ref.watch(appPerformanceLoggerProvider),
);

@Riverpod(keepAlive: true)
ApiPerformanceProbeRunner apiPerformanceProbeRunner(Ref ref) =>
    ApiPerformanceProbe(ref.watch(measuredApiClientFactoryProvider));
