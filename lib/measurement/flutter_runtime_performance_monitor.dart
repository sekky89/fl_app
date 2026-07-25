import 'dart:async';
import 'dart:developer';
import 'dart:ui' show FramePhase;

import 'package:flutter/scheduler.dart';

final class HttpRuntimePerformanceMetrics {
  const HttpRuntimePerformanceMetrics({
    this.measurementDuration = Duration.zero,
    this.eventLoopProbeInterval = const Duration(milliseconds: 4),
    this.eventLoopProbeCount = 0,
    this.totalEventLoopDelay = Duration.zero,
    this.maxEventLoopDelay = Duration.zero,
    this.eventLoopDelaysOver16ms = 0,
    this.eventLoopDelaysOver50ms = 0,
    this.eventLoopDelaysOver100ms = 0,
    this.eventLoopDelaysOver250ms = 0,
    this.frameCount = 0,
    this.deliveredFrameTimingCount = 0,
    this.jankyFrameCount = 0,
    this.maxFrameTotal = Duration.zero,
    this.maxFrameBuild = Duration.zero,
    this.maxFrameRaster = Duration.zero,
  });

  final Duration measurementDuration;
  final Duration eventLoopProbeInterval;
  final int eventLoopProbeCount;
  final Duration totalEventLoopDelay;
  final Duration maxEventLoopDelay;
  final int eventLoopDelaysOver16ms;
  final int eventLoopDelaysOver50ms;
  final int eventLoopDelaysOver100ms;
  final int eventLoopDelaysOver250ms;
  final int frameCount;
  final int deliveredFrameTimingCount;
  final int jankyFrameCount;
  final Duration maxFrameTotal;
  final Duration maxFrameBuild;
  final Duration maxFrameRaster;

  bool get eventLoopObservationValid => measurementDuration >= eventLoopProbeInterval && eventLoopProbeCount > 0;

  bool get frameObservationValid => frameCount > 0;

  Map<String, Object?> toJson() => {
    'measurementDurationUs': measurementDuration.inMicroseconds,
    'eventLoopProbeIntervalUs': eventLoopProbeInterval.inMicroseconds,
    'eventLoopProbeCount': eventLoopProbeCount,
    'eventLoopObservationValid': eventLoopObservationValid,
    'totalEventLoopDelayUs': totalEventLoopDelay.inMicroseconds,
    'maxEventLoopDelayUs': maxEventLoopDelay.inMicroseconds,
    'eventLoopDelaysOver16ms': eventLoopDelaysOver16ms,
    'eventLoopDelaysOver50ms': eventLoopDelaysOver50ms,
    'eventLoopDelaysOver100ms': eventLoopDelaysOver100ms,
    'eventLoopDelaysOver250ms': eventLoopDelaysOver250ms,
    'frameCount': frameCount,
    'frameObservationValid': frameObservationValid,
    'deliveredFrameTimingCount': deliveredFrameTimingCount,
    'jankyFrameCount': jankyFrameCount,
    'maxFrameTotalUs': maxFrameTotal.inMicroseconds,
    'maxFrameBuildUs': maxFrameBuild.inMicroseconds,
    'maxFrameRasterUs': maxFrameRaster.inMicroseconds,
  };
}

abstract interface class HttpRuntimePerformanceMonitor {
  Future<void> start();

  Future<HttpRuntimePerformanceMetrics> stop();
}

final class NoopHttpRuntimePerformanceMonitor implements HttpRuntimePerformanceMonitor {
  const NoopHttpRuntimePerformanceMonitor();

  @override
  Future<void> start() async {}

  @override
  Future<HttpRuntimePerformanceMetrics> stop() async => const HttpRuntimePerformanceMetrics();
}

/// Samples main-isolate timer lateness and Flutter frame timings while one
/// measurement-entrypoint HTTP
/// profile sample runs. It intentionally drives frames so decode work can be
/// observed as frame pressure even though the harness has no changing UI.
final class FlutterHttpRuntimePerformanceMonitor implements HttpRuntimePerformanceMonitor {
  FlutterHttpRuntimePerformanceMonitor({
    this.eventLoopProbeInterval = const Duration(milliseconds: 4),
    this.frameBudget = const Duration(microseconds: 16667),
  }) : assert(eventLoopProbeInterval > Duration.zero),
       assert(frameBudget > Duration.zero);

  final Duration eventLoopProbeInterval;
  final Duration frameBudget;

  final Stopwatch _clock = Stopwatch();
  final List<Duration> _eventLoopDelays = <Duration>[];
  final List<FrameTiming> _frameTimings = <FrameTiming>[];
  Timer? _timer;
  var _active = false;
  var _stopping = false;
  var _nextTimerDeadlineUs = 0;
  var _deliveredFrameTimingCount = 0;
  var _measurementStartUs = 0;
  int? _measurementEndUs;

  @override
  Future<void> start() async {
    if (_active) throw StateError('Runtime performance monitor is already active.');
    _measurementStartUs = Timeline.now;
    _measurementEndUs = null;
    _active = true;
    _eventLoopDelays.clear();
    _frameTimings.clear();
    _deliveredFrameTimingCount = 0;
    _clock
      ..reset()
      ..start();
    _nextTimerDeadlineUs = eventLoopProbeInterval.inMicroseconds;
    SchedulerBinding.instance.addTimingsCallback(_recordFrameTimings);
    _timer = Timer.periodic(eventLoopProbeInterval, _recordEventLoopDelay);
    SchedulerBinding.instance.scheduleFrameCallback(_driveNextFrame);
    SchedulerBinding.instance.scheduleFrame();
  }

  void _recordEventLoopDelay(Timer _) {
    final nowUs = _clock.elapsedMicroseconds;
    final delayUs = nowUs - _nextTimerDeadlineUs;
    final delay = Duration(microseconds: delayUs < 0 ? 0 : delayUs);
    _eventLoopDelays.add(delay);
    if (delay >= const Duration(milliseconds: 16)) {
      Timeline.instantSync(
        'http.main_isolate.event_loop_delay',
        arguments: {'delayUs': delay.inMicroseconds, 'probeIntervalUs': eventLoopProbeInterval.inMicroseconds},
      );
    }
    _nextTimerDeadlineUs = nowUs + eventLoopProbeInterval.inMicroseconds;
  }

  void _recordFrameTimings(List<FrameTiming> timings) {
    if (!_active && !_stopping) return;
    _deliveredFrameTimingCount += timings.length;
    final measurementEndUs = _measurementEndUs;
    _frameTimings.addAll(
      timings.where((timing) {
        final buildStartUs = timing.timestampInMicroseconds(FramePhase.buildStart);
        return buildStartUs >= _measurementStartUs && (measurementEndUs == null || buildStartUs <= measurementEndUs);
      }),
    );
  }

  void _driveNextFrame(Duration _) {
    if (!_active) return;
    SchedulerBinding.instance.scheduleFrameCallback(_driveNextFrame);
    SchedulerBinding.instance.scheduleFrame();
  }

  @override
  Future<HttpRuntimePerformanceMetrics> stop() async {
    if (!_active || _stopping) throw StateError('Runtime performance monitor is not active.');
    _stopping = true;
    try {
      // Keep even a very fast HTTP sample open for one complete probe interval.
      // Without this floor, a sub-4 ms response can produce zero timer samples
      // and a seemingly successful but inconclusive artifact.
      final remainingProbeWindow = eventLoopProbeInterval - _clock.elapsed;
      if (remainingProbeWindow > Duration.zero) {
        await Future<void>.delayed(remainingProbeWindow);
      }
      // The HTTP Future's continuation can run before an overdue periodic
      // timer. Keep the monitor active for one turn so a main-isolate block at
      // the end of response decoding is not lost when the timer is cancelled.
      await Future<void>.delayed(Duration.zero);
      _active = false;
      _measurementEndUs = Timeline.now;
      _timer?.cancel();
      _timer = null;
      _clock.stop();
      // Frame timings are delivered asynchronously after a frame. The
      // measurement window is already closed, so waiting for the next frame
      // only drains batches; timestamp filtering still excludes later work.
      try {
        await SchedulerBinding.instance.endOfFrame.timeout(const Duration(milliseconds: 250));
      } on TimeoutException {
        // A headless or paused binding may not produce another frame. Zero
        // samples remains explicitly inconclusive in the profile output.
      }
      await Future<void>.delayed(Duration.zero);
      SchedulerBinding.instance.removeTimingsCallback(_recordFrameTimings);

      final metrics = HttpRuntimePerformanceMetrics(
        measurementDuration: Duration(microseconds: (_measurementEndUs ?? Timeline.now) - _measurementStartUs),
        eventLoopProbeInterval: eventLoopProbeInterval,
        eventLoopProbeCount: _eventLoopDelays.length,
        totalEventLoopDelay: _sumDurations(_eventLoopDelays),
        maxEventLoopDelay: _maxDuration(_eventLoopDelays),
        eventLoopDelaysOver16ms: _countAtLeast(_eventLoopDelays, const Duration(milliseconds: 16)),
        eventLoopDelaysOver50ms: _countAtLeast(_eventLoopDelays, const Duration(milliseconds: 50)),
        eventLoopDelaysOver100ms: _countAtLeast(_eventLoopDelays, const Duration(milliseconds: 100)),
        eventLoopDelaysOver250ms: _countAtLeast(_eventLoopDelays, const Duration(milliseconds: 250)),
        frameCount: _frameTimings.length,
        deliveredFrameTimingCount: _deliveredFrameTimingCount,
        jankyFrameCount: _frameTimings.where((timing) => timing.totalSpan > frameBudget).length,
        maxFrameTotal: _maxDuration(_frameTimings.map((timing) => timing.totalSpan)),
        maxFrameBuild: _maxDuration(_frameTimings.map((timing) => timing.buildDuration)),
        maxFrameRaster: _maxDuration(_frameTimings.map((timing) => timing.rasterDuration)),
      );
      Timeline.instantSync('http.runtime.performance', arguments: metrics.toJson());
      return metrics;
    } finally {
      _stopping = false;
    }
  }
}

int _countAtLeast(Iterable<Duration> values, Duration threshold) => values.where((value) => value >= threshold).length;

Duration _maxDuration(Iterable<Duration> values) {
  var maximum = Duration.zero;
  for (final value in values) {
    if (value > maximum) maximum = value;
  }
  return maximum;
}

Duration _sumDurations(Iterable<Duration> values) {
  var totalMicroseconds = 0;
  for (final value in values) {
    totalMicroseconds += value.inMicroseconds;
  }
  return Duration(microseconds: totalMicroseconds);
}
