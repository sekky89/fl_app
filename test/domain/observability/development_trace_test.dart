import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('records inputs and returned output without changing the operation', () async {
    final sink = _RecordingSink();
    final runtime = DevelopmentTraceRuntime(sink);

    final result = await runtime.future(
      layer: 'useCase',
      target: 'ExampleUseCase',
      method: 'execute',
      positionalArguments: const ['input'],
      namedArguments: const {'limit': 2},
      invoke: () async => 'output',
    );

    expect(result, 'output');
    expect(sink.events.map((event) => event.phase), [DevelopmentTracePhase.started, DevelopmentTracePhase.returned]);
    expect(sink.events.last.positionalArguments, ['input']);
    expect(sink.events.last.namedArguments, {'limit': 2});
    expect(sink.events.last.result, 'output');
  });

  test('records and rethrows the original error', () async {
    final sink = _RecordingSink();
    final runtime = DevelopmentTraceRuntime(sink);
    final failure = StateError('failed');

    await expectLater(
      runtime.future<void>(
        layer: 'repository',
        target: 'ExampleRepository',
        method: 'load',
        positionalArguments: const [],
        namedArguments: const {},
        invoke: () async => throw failure,
      ),
      throwsA(same(failure)),
    );

    expect(sink.events.last.phase, DevelopmentTracePhase.failed);
    expect(sink.events.last.error, same(failure));
  });

  test('a failing development sink cannot fail the observed operation', () async {
    const runtime = DevelopmentTraceRuntime(_ThrowingSink());

    expect(
      runtime.sync(
        layer: 'useCase',
        target: 'ExampleUseCase',
        method: 'execute',
        positionalArguments: const [],
        namedArguments: const {},
        invoke: () => 42,
      ),
      42,
    );
  });
}

final class _RecordingSink implements DevelopmentTraceSink {
  final List<DevelopmentTraceEvent> events = [];

  @override
  void record(DevelopmentTraceEvent event) => events.add(event);
}

final class _ThrowingSink implements DevelopmentTraceSink {
  const _ThrowingSink();

  @override
  void record(DevelopmentTraceEvent event) => throw StateError('logger unavailable');
}
