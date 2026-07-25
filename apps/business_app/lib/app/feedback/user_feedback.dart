enum AudioFeedbackCue { scanAccepted, warning, error }

enum HapticFeedbackCue { selection, scanAccepted, warning, error }

/// App-scoped, preloaded short-sound engine.
abstract interface class AudioFeedbackService {
  Future<void> initialize();

  Future<void> play(AudioFeedbackCue cue);

  Future<void> dispose();
}

/// Meaning-based Haptic boundary. Unsupported platforms use a no-op adapter.
abstract interface class HapticFeedbackService {
  Future<void> perform(HapticFeedbackCue cue);
}

final class NoOpAudioFeedbackService implements AudioFeedbackService {
  const NoOpAudioFeedbackService();

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) async {}

  @override
  Future<void> dispose() async {}
}

final class NoOpHapticFeedbackService implements HapticFeedbackService {
  const NoOpHapticFeedbackService();

  @override
  Future<void> perform(HapticFeedbackCue cue) async {}
}

/// Suppresses repeated playback of the same semantic cue without coupling
/// feature code to timing rules.
final class RateLimitedAudioFeedbackService implements AudioFeedbackService {
  RateLimitedAudioFeedbackService(
    this._delegate, {
    this.minimumInterval = const Duration(milliseconds: 180),
    DateTime Function()? now,
  }) : _limiter = _PerKeyRateLimiter(minimumInterval: minimumInterval, now: now);

  final AudioFeedbackService _delegate;
  final Duration minimumInterval;
  final _PerKeyRateLimiter<AudioFeedbackCue> _limiter;

  @override
  Future<void> initialize() => _delegate.initialize();

  @override
  Future<void> play(AudioFeedbackCue cue) {
    if (!_limiter.shouldRun(cue)) return Future.value();
    return _delegate.play(cue);
  }

  @override
  Future<void> dispose() => _delegate.dispose();
}

final class RateLimitedHapticFeedbackService implements HapticFeedbackService {
  RateLimitedHapticFeedbackService(
    this._delegate, {
    this.minimumInterval = const Duration(milliseconds: 180),
    DateTime Function()? now,
  }) : _limiter = _PerKeyRateLimiter(minimumInterval: minimumInterval, now: now);

  final HapticFeedbackService _delegate;
  final Duration minimumInterval;
  final _PerKeyRateLimiter<HapticFeedbackCue> _limiter;

  @override
  Future<void> perform(HapticFeedbackCue cue) {
    if (!_limiter.shouldRun(cue)) return Future.value();
    return _delegate.perform(cue);
  }
}

final class _PerKeyRateLimiter<K> {
  _PerKeyRateLimiter({required this.minimumInterval, DateTime Function()? now}) : _now = now ?? DateTime.now;

  final Duration minimumInterval;
  final DateTime Function() _now;
  final Map<K, DateTime> _lastRunAt = {};

  bool shouldRun(K key) {
    final now = _now();
    final previous = _lastRunAt[key];
    if (previous != null && now.difference(previous) < minimumInterval) return false;
    _lastRunAt[key] = now;
    return true;
  }
}
