/// Marks a class whose public methods receive a generated observation proxy.
class DevelopmentTrace {
  const DevelopmentTrace();
}

enum DevelopmentTracePhase { started, returned, failed }

final class DevelopmentTraceEvent {
  const DevelopmentTraceEvent({
    required this.phase,
    required this.layer,
    required this.target,
    required this.method,
    required this.positionalArguments,
    required this.namedArguments,
    required this.elapsed,
    this.result,
    this.error,
    this.stackTrace,
  });

  final DevelopmentTracePhase phase;
  final String layer;
  final String target;
  final String method;
  final List<Object?> positionalArguments;
  final Map<String, Object?> namedArguments;
  final Duration elapsed;
  final Object? result;
  final Object? error;
  final StackTrace? stackTrace;
}

abstract interface class DevelopmentTraceSink {
  void record(DevelopmentTraceEvent event);
}

/// Executes observation advice without allowing it to alter business behavior.
final class DevelopmentTraceRuntime {
  const DevelopmentTraceRuntime(this._sink);

  final DevelopmentTraceSink _sink;

  Future<T> future<T>({
    required String layer,
    required String target,
    required String method,
    required List<Object?> positionalArguments,
    required Map<String, Object?> namedArguments,
    required Future<T> Function() invoke,
  }) async {
    final stopwatch = Stopwatch()..start();
    _record(
      DevelopmentTraceEvent(
        phase: DevelopmentTracePhase.started,
        layer: layer,
        target: target,
        method: method,
        positionalArguments: positionalArguments,
        namedArguments: namedArguments,
        elapsed: Duration.zero,
      ),
    );
    try {
      final result = await invoke();
      stopwatch.stop();
      _record(
        DevelopmentTraceEvent(
          phase: DevelopmentTracePhase.returned,
          layer: layer,
          target: target,
          method: method,
          positionalArguments: positionalArguments,
          namedArguments: namedArguments,
          result: result,
          elapsed: stopwatch.elapsed,
        ),
      );
      return result;
    } on Object catch (error, stackTrace) {
      stopwatch.stop();
      _record(
        DevelopmentTraceEvent(
          phase: DevelopmentTracePhase.failed,
          layer: layer,
          target: target,
          method: method,
          positionalArguments: positionalArguments,
          namedArguments: namedArguments,
          error: error,
          stackTrace: stackTrace,
          elapsed: stopwatch.elapsed,
        ),
      );
      rethrow;
    }
  }

  T sync<T>({
    required String layer,
    required String target,
    required String method,
    required List<Object?> positionalArguments,
    required Map<String, Object?> namedArguments,
    required T Function() invoke,
  }) {
    final stopwatch = Stopwatch()..start();
    _record(
      DevelopmentTraceEvent(
        phase: DevelopmentTracePhase.started,
        layer: layer,
        target: target,
        method: method,
        positionalArguments: positionalArguments,
        namedArguments: namedArguments,
        elapsed: Duration.zero,
      ),
    );
    try {
      final result = invoke();
      stopwatch.stop();
      _record(
        DevelopmentTraceEvent(
          phase: DevelopmentTracePhase.returned,
          layer: layer,
          target: target,
          method: method,
          positionalArguments: positionalArguments,
          namedArguments: namedArguments,
          result: result,
          elapsed: stopwatch.elapsed,
        ),
      );
      return result;
    } on Object catch (error, stackTrace) {
      stopwatch.stop();
      _record(
        DevelopmentTraceEvent(
          phase: DevelopmentTracePhase.failed,
          layer: layer,
          target: target,
          method: method,
          positionalArguments: positionalArguments,
          namedArguments: namedArguments,
          error: error,
          stackTrace: stackTrace,
          elapsed: stopwatch.elapsed,
        ),
      );
      rethrow;
    }
  }

  void _record(DevelopmentTraceEvent event) {
    try {
      _sink.record(event);
    } on Object {
      // Development diagnostics must never affect the observed operation.
    }
  }
}
