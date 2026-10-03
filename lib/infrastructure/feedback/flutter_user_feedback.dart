import 'package:audio_session/audio_session.dart';
import 'package:fl_app/domain/feedback/user_feedback.dart';
import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// Preloaded short-tone implementation used by the application shell.
///
/// Engine creation, session configuration and decoding all happen in
/// [initialize]. Calls made while initialization is incomplete are ignored so
/// scan processing can never be held up by audio setup.
final class SoLoudAudioFeedbackService implements AudioFeedbackService {
  /// Uses the supplied sound engine or the shared platform engine.
  SoLoudAudioFeedbackService({SoLoud? player}) : _player = player ?? SoLoud.instance;

  final SoLoud _player;
  final Map<AudioFeedbackCue, AudioSource> _sources = {};
  Future<void>? _initialization;
  bool _ready = false;
  bool _disposed = false;

  @override
  Future<void> initialize() => _initialization ??= _initialize();

  Future<void> _initialize() async {
    if (_disposed || _ready) return;
    try {
      await _player.init();
      for (final cue in AudioFeedbackCue.values) {
        final source = await _player.loadWaveform(WaveForm.sin, false, 1, 0);
        _player.setWaveformFreq(source, _frequencyFor(cue));
        _sources[cue] = source;
      }
      final session = await AudioSession.instance;
      await session.configure(
        const AudioSessionConfiguration(
          avAudioSessionCategory: AVAudioSessionCategory.ambient,
          avAudioSessionMode: AVAudioSessionMode.defaultMode,
          androidAudioAttributes: AndroidAudioAttributes(
            contentType: AndroidAudioContentType.sonification,
            usage: AndroidAudioUsage.assistanceSonification,
          ),
          androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
          androidWillPauseWhenDucked: false,
        ),
      );
      _ready = true;
    } on Object {
      // Feedback is optional. Initialization failure must not block scanning or
      // submission, and may occur on unsupported development devices.
      _ready = false;
    }
  }

  @override
  Future<void> play(AudioFeedbackCue cue) async {
    if (!_ready || _disposed) return;
    final source = _sources[cue];
    if (source == null) return;
    try {
      final handle = _player.play(source, volume: 0.22);
      _player.scheduleStop(handle, const Duration(milliseconds: 55));
    } on Object {
      // A feedback failure is non-fatal and must not alter the business action.
    }
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    for (final source in _sources.values) {
      try {
        await _player.disposeSource(source);
      } on Object {
        // Continue releasing the remaining sources.
      }
    }
    _sources.clear();
    if (_player.isInitialized) _player.deinit();
    _ready = false;
  }
}

/// Native haptics with a stable semantic mapping. Web intentionally does
/// nothing because it is only a lightweight verification target.
final class FlutterHapticFeedbackService implements HapticFeedbackService {
  /// Creates the native semantic haptic adapter.
  const FlutterHapticFeedbackService();

  @override
  Future<void> perform(HapticFeedbackCue cue) async {
    try {
      await switch (cue) {
        HapticFeedbackCue.selection => HapticFeedback.selectionClick(),
        HapticFeedbackCue.scanAccepted => HapticFeedback.mediumImpact(),
        HapticFeedbackCue.warning => HapticFeedback.heavyImpact(),
        HapticFeedbackCue.error => HapticFeedback.vibrate(),
      };
    } on Object {
      // Haptics are optional feedback. Platform failures must not fail the
      // scan or submission that already completed successfully.
    }
  }
}

double _frequencyFor(AudioFeedbackCue cue) => switch (cue) {
  AudioFeedbackCue.scanAccepted => 1046.5,
  AudioFeedbackCue.warning => 659.3,
  AudioFeedbackCue.error => 329.6,
};
