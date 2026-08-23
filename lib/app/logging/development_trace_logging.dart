import 'package:fl_app/domain/observability/app_observability.dart';
import 'package:fl_app/domain/observability/development_trace.dart';
import 'package:fl_app/app/logging/development_trace_value_renderer.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'development_trace_logging.g.dart';

@Riverpod(keepAlive: true)
DevelopmentTraceRuntime? developmentTraceRuntime(Ref ref) => null;

final class DevelopmentTraceAppLogSink implements DevelopmentTraceSink {
  const DevelopmentTraceAppLogSink(this._logger, {this.renderer = const DevelopmentTraceValueRenderer()});

  final AppLogger _logger;
  final DevelopmentTraceValueRenderer renderer;

  @override
  void record(DevelopmentTraceEvent event) {
    final context = AppLogContext(
      attributes: {
        'layer': event.layer,
        'target': event.target,
        'method': event.method,
        'positional': renderer.render(event.positionalArguments),
        'named': renderer.render(event.namedArguments),
        if (event.phase == DevelopmentTracePhase.returned) 'result': renderer.render(event.result),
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
}
