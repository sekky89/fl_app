import 'dart:math' as math;

import 'package:audio_session/audio_session.dart';
import 'package:fl_app/core/feedback/user_feedback.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_soloud/flutter_soloud.dart';

/// Preloaded short-tone implementation used by the application shell.
///
/// Engine creation, session configuration and decoding all happen in
/// [initialize]. Calls made while initialization is incomplete are ignored so
/// scan processing can never be held up by audio setup.
final class SoLoudAudioFeedbackService implements AudioFeedbackService {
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
      await _player.init(automaticCleanup: false, bufferSize: 512, lowLatency: true);
      for (final cue in AudioFeedbackCue.values) {
        _sources[cue] = await _player.loadMem('generated-feedback-${cue.name}.wav', buildFeedbackTone(cue));
      }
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
      _player.play(source);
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
  const FlutterHapticFeedbackService();

  @override
  Future<void> perform(HapticFeedbackCue cue) async {
    if (kIsWeb) return;
    await switch (cue) {
      HapticFeedbackCue.selection => HapticFeedback.selectionClick(),
      HapticFeedbackCue.scanAccepted => HapticFeedback.mediumImpact(),
      HapticFeedbackCue.warning => HapticFeedback.heavyImpact(),
      HapticFeedbackCue.error => HapticFeedback.vibrate(),
    };
  }
}

@visibleForTesting
Uint8List buildFeedbackTone(AudioFeedbackCue cue) {
  const sampleRate = 44100;
  const durationMilliseconds = 55;
  const amplitude = 0.22;
  final frequency = switch (cue) {
    AudioFeedbackCue.scanAccepted => 1046.5,
    AudioFeedbackCue.warning => 659.3,
    AudioFeedbackCue.error => 329.6,
  };
  final sampleCount = sampleRate * durationMilliseconds ~/ 1000;
  final bytes = ByteData(44 + sampleCount * 2);

  void ascii(int offset, String value) {
    for (var index = 0; index < value.length; index++) {
      bytes.setUint8(offset + index, value.codeUnitAt(index));
    }
  }

  ascii(0, 'RIFF');
  bytes.setUint32(4, 36 + sampleCount * 2, Endian.little);
  ascii(8, 'WAVE');
  ascii(12, 'fmt ');
  bytes
    ..setUint32(16, 16, Endian.little)
    ..setUint16(20, 1, Endian.little)
    ..setUint16(22, 1, Endian.little)
    ..setUint32(24, sampleRate, Endian.little)
    ..setUint32(28, sampleRate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little);
  ascii(36, 'data');
  bytes.setUint32(40, sampleCount * 2, Endian.little);

  for (var index = 0; index < sampleCount; index++) {
    final progress = index / sampleCount;
    final envelope = math.min(1.0, index / 80) * math.pow(1 - progress, 1.8);
    final sample = math.sin(2 * math.pi * frequency * index / sampleRate) * amplitude * envelope;
    bytes.setInt16(44 + index * 2, (sample * 32767).round(), Endian.little);
  }
  return bytes.buffer.asUint8List();
}
