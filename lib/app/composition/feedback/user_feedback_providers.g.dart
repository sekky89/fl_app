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
    extends
        $FunctionalProvider<
          AudioFeedbackService,
          AudioFeedbackService,
          AudioFeedbackService
        >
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
  $ProviderElement<AudioFeedbackService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AudioFeedbackService create(Ref ref) {
    return audioFeedbackService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AudioFeedbackService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AudioFeedbackService>(value),
    );
  }
}

String _$audioFeedbackServiceHash() =>
    r'ad8e14f2de196cb0cd7026db9108cb00e873cd99';

/// Provides haptic feedback with a safe no-op default for development hosts.

@ProviderFor(hapticFeedbackService)
final hapticFeedbackServiceProvider = HapticFeedbackServiceProvider._();

/// Provides haptic feedback with a safe no-op default for development hosts.

final class HapticFeedbackServiceProvider
    extends
        $FunctionalProvider<
          HapticFeedbackService,
          HapticFeedbackService,
          HapticFeedbackService
        >
    with $Provider<HapticFeedbackService> {
  /// Provides haptic feedback with a safe no-op default for development hosts.
  HapticFeedbackServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hapticFeedbackServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hapticFeedbackServiceHash();

  @$internal
  @override
  $ProviderElement<HapticFeedbackService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HapticFeedbackService create(Ref ref) {
    return hapticFeedbackService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HapticFeedbackService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HapticFeedbackService>(value),
    );
  }
}

String _$hapticFeedbackServiceHash() =>
    r'befea1d3fa4f3a06ce928399887853c64d0101eb';
