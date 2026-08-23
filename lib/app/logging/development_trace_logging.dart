import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'development_trace_logging.g.dart';

@Riverpod(keepAlive: true)
DevelopmentTraceRuntime? developmentTraceRuntime(Ref ref) => null;

final class DevelopmentTraceAppLogSink implements DevelopmentTraceSink {
  const DevelopmentTraceAppLogSink(this._logger);

  final AppLogger _logger;

  @override
  void record(DevelopmentTraceEvent event) {
    final context = AppLogContext(
      attributes: {
        'layer': event.layer,
        'target': event.target,
        'method': event.method,
        'positional': _render(event.positionalArguments),
        'named': _render(event.namedArguments),
        if (event.phase == DevelopmentTracePhase.returned) 'result': _render(event.result),
        'elapsedUs': event.elapsed.inMicroseconds.toString(),
      },
    );
    if (event.phase == DevelopmentTracePhase.failed) {
      _logger.error(
        AppLogEvent.developmentTraceFailed,
        event.error ?? StateError('Development trace failed without an error'),
        event.stackTrace ?? StackTrace.current,
        context: context,
      );
      return;
    }
    _logger.debug(
      event.phase == DevelopmentTracePhase.started
          ? AppLogEvent.developmentTraceStarted
          : AppLogEvent.developmentTraceReturned,
      context: context,
    );
  }

  String _render(Object? value) => switch (value) {
    null => 'null',
    String value => value,
    Map<Object?, Object?> value =>
      '{${value.entries.map((entry) => '${_render(entry.key)}: ${_render(entry.value)}').join(', ')}}',
    Iterable<Object?> value => '[${value.map(_render).join(', ')}]',
    DateTime value => value.toIso8601String(),
    Duration value => '${value.inMicroseconds}us',
    _ => value.toString(),
  };
}
