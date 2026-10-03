/// Semantic sound cues independent of native audio implementation.
enum AudioFeedbackCue {
  /// A recognized scan was accepted by the business flow.
  scanAccepted,

  /// The user should review a recoverable condition.
  warning,

  /// The requested operation failed.
  error,
}

/// Semantic vibration cues independent of platform haptic APIs.
enum HapticFeedbackCue {
  /// The user changed the current selection.
  selection,

  /// A recognized scan was accepted by the business flow.
  scanAccepted,

  /// The user should review a recoverable condition.
  warning,

  /// The requested operation failed.
  error,
}

/// App-scoped, preloaded short-sound engine.
abstract interface class AudioFeedbackService {
  /// Prepares resources before feedback playback is requested.
  Future<void> initialize();

  /// Requests the sound corresponding to a semantic feedback cue.
  Future<void> play(AudioFeedbackCue cue);

  /// Releases resources and detaches listeners owned by this instance.
  Future<void> dispose();
}

/// Meaning-based Haptic boundary. Unsupported platforms use a no-op adapter.
abstract interface class HapticFeedbackService {
  /// Requests the haptic pattern corresponding to a semantic feedback cue.
  Future<void> perform(HapticFeedbackCue cue);
}

/// Silent audio adapter for targets without sound support.
final class NoOpAudioFeedbackService implements AudioFeedbackService {
  /// Creates a silent audio boundary for unsupported targets.
  const NoOpAudioFeedbackService();

  @override
  Future<void> initialize() async {}

  @override
  Future<void> play(AudioFeedbackCue cue) async {}

  @override
  Future<void> dispose() async {}
}

/// Haptic adapter that safely ignores feedback on unsupported targets.
final class NoOpHapticFeedbackService implements HapticFeedbackService {
  /// Creates a no-op haptic boundary for unsupported targets.
  const NoOpHapticFeedbackService();

  @override
  Future<void> perform(HapticFeedbackCue cue) async {}
}

/// Suppresses repeated playback of the same semantic cue without coupling
/// feature code to timing rules.
final class RateLimitedAudioFeedbackService implements AudioFeedbackService {
  /// Wraps a sound engine with per-cue suppression and an injectable clock.
  RateLimitedAudioFeedbackService(
    this._delegate, {
    this.minimumInterval = const Duration(milliseconds: 180),
    DateTime Function()? now,
  }) : _limiter = _PerKeyRateLimiter(minimumInterval: minimumInterval, now: now);

  final AudioFeedbackService _delegate;

  /// Minimum time between accepted occurrences of the same cue.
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

/// Suppresses repeated haptic cues within a per-cue interval.
final class RateLimitedHapticFeedbackService implements HapticFeedbackService {
  /// Wraps a haptic engine with per-cue suppression and an injectable clock.
  RateLimitedHapticFeedbackService(
    this._delegate, {
    this.minimumInterval = const Duration(milliseconds: 180),
    DateTime Function()? now,
  }) : _limiter = _PerKeyRateLimiter(minimumInterval: minimumInterval, now: now);

  final HapticFeedbackService _delegate;

  /// Minimum time between accepted occurrences of the same cue.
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
