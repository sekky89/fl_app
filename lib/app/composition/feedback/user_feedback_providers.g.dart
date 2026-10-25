// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_feedback_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides app-owned audio feedback, overridden by bootstrap with a platform service.

@ProviderFor(audioFeedbackService)
final audioFeedbackServiceProvider = AudioFeedbackServiceProvider._();

/// Provides app-owned audio feedback, overridden by bootstrap with a platform service.

final class AudioFeedbackServiceProvider
    extends $FunctionalProvider<AudioFeedbackService, AudioFeedbackService, AudioFeedbackService>
    with $Provider<AudioFeedbackService> {
  /// Provides app-owned audio feedback, overridden by bootstrap with a platform service.
  AudioFeedbackServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'audioFeedbackServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$audioFeedbackServiceHash();

  @$internal
  @override
  $ProviderElement<AudioFeedbackService> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AudioFeedbackService create(Ref ref) {
    return audioFeedbackService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioFeedbackService value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AudioFeedbackService>(value));
  }
}

String _$audioFeedbackServiceHash() => r'ad8e14f2de196cb0cd7026db9108cb00e873cd99';
