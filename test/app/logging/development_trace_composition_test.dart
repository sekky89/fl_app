import 'package:fl_app/app/logging/development_trace_logging.dart';
import 'package:fl_app/app/providers/session_providers.dart';
import 'package:fl_app/application/session/use_cases/load_session_configuration_use_case.dart';
import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('debug composition records nested UseCase and Repository calls', () async {
    final sink = _RecordingSink();
    final container = ProviderContainer(
      overrides: [developmentTraceRuntimeProvider.overrideWithValue(DevelopmentTraceRuntime(sink))],
    );
    addTearDown(container.dispose);

    final useCase = container.read(loadSessionConfigurationUseCaseProvider);
    expect(useCase, isA<LoadSessionConfigurationUseCaseDevelopmentTraceProxy>());

    await useCase.execute();

    expect(sink.events.map((event) => '${event.target}.${event.method}.${event.phase.name}'), [
      'LoadSessionConfigurationUseCase.execute.started',
      'SessionRepository.loadConfiguration.started',
      'SessionRepository.loadConfiguration.returned',
      'LoadSessionConfigurationUseCase.execute.returned',
    ]);
  });
}

final class _RecordingSink implements DevelopmentTraceSink {
  final List<DevelopmentTraceEvent> events = [];

  @override
  void record(DevelopmentTraceEvent event) => events.add(event);
}
