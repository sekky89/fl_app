// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_probe_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Small delay keeps the running state observable and gives page disposal a
/// deterministic cancellation point before any native feedback is invoked.

@ProviderFor(feedbackProbeStartDelay)
final feedbackProbeStartDelayProvider = FeedbackProbeStartDelayProvider._();

/// Small delay keeps the running state observable and gives page disposal a
/// deterministic cancellation point before any native feedback is invoked.

final class FeedbackProbeStartDelayProvider
    extends $FunctionalProvider<Duration, Duration, Duration>
    with $Provider<Duration> {
  /// Small delay keeps the running state observable and gives page disposal a
  /// deterministic cancellation point before any native feedback is invoked.
  FeedbackProbeStartDelayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedbackProbeStartDelayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedbackProbeStartDelayHash();

  @$internal
  @override
  $ProviderElement<Duration> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Duration create(Ref ref) {
    return feedbackProbeStartDelay(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Duration value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Duration>(value),
    );
  }
}

String _$feedbackProbeStartDelayHash() =>
    r'ab0df407f3594f31ca28a7e71073cf1160134727';

/// Page-scoped probe. Disposing the Validation Lab invalidates pending work,
/// and a second invocation while running is ignored.

@ProviderFor(FeedbackProbeController)
final feedbackProbeControllerProvider = FeedbackProbeControllerProvider._();

/// Page-scoped probe. Disposing the Validation Lab invalidates pending work,
/// and a second invocation while running is ignored.
final class FeedbackProbeControllerProvider
    extends $NotifierProvider<FeedbackProbeController, FeedbackProbeState> {
  /// Page-scoped probe. Disposing the Validation Lab invalidates pending work,
  /// and a second invocation while running is ignored.
  FeedbackProbeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feedbackProbeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feedbackProbeControllerHash();

  @$internal
  @override
  FeedbackProbeController create() => FeedbackProbeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeedbackProbeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeedbackProbeState>(value),
    );
  }
}

String _$feedbackProbeControllerHash() =>
    r'4fe4a548cce3ea2ac985671ceeae17c66a4918fc';

/// Page-scoped probe. Disposing the Validation Lab invalidates pending work,
/// and a second invocation while running is ignored.

abstract class _$FeedbackProbeController extends $Notifier<FeedbackProbeState> {
  FeedbackProbeState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FeedbackProbeState, FeedbackProbeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FeedbackProbeState, FeedbackProbeState>,
              FeedbackProbeState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
