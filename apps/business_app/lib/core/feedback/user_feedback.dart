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
  }) : _now = now ?? DateTime.now;

  final AudioFeedbackService _delegate;
  final Duration minimumInterval;
  final DateTime Function() _now;
  final Map<AudioFeedbackCue, DateTime> _lastPlayedAt = {};

  @override
  Future<void> initialize() => _delegate.initialize();

  @override
  Future<void> play(AudioFeedbackCue cue) {
    final now = _now();
    final previous = _lastPlayedAt[cue];
    if (previous != null && now.difference(previous) < minimumInterval) return Future.value();
    _lastPlayedAt[cue] = now;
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
  }) : _now = now ?? DateTime.now;

  final HapticFeedbackService _delegate;
  final Duration minimumInterval;
  final DateTime Function() _now;
  final Map<HapticFeedbackCue, DateTime> _lastPerformedAt = {};

  @override
  Future<void> perform(HapticFeedbackCue cue) {
    final now = _now();
    final previous = _lastPerformedAt[cue];
    if (previous != null && now.difference(previous) < minimumInterval) return Future.value();
    _lastPerformedAt[cue] = now;
    return _delegate.perform(cue);
  }
}
