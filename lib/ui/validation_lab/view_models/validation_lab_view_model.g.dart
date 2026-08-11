// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_lab_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(_FeedbackProbeFixture)
final _feedbackProbeFixtureProvider = _FeedbackProbeFixtureProvider._();

final class _FeedbackProbeFixtureProvider
    extends $NotifierProvider<_FeedbackProbeFixture, FeedbackProbeFixture> {
  _FeedbackProbeFixtureProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'_feedbackProbeFixtureProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$_feedbackProbeFixtureHash();

  @$internal
  @override
  _FeedbackProbeFixture create() => _FeedbackProbeFixture();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeedbackProbeFixture value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeedbackProbeFixture>(value),
    );
  }
}

String _$_feedbackProbeFixtureHash() =>
    r'7c6c5aa0b3b86437c027a0f01b70360e45497ad3';

abstract class _$FeedbackProbeFixture extends $Notifier<FeedbackProbeFixture> {
  FeedbackProbeFixture build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FeedbackProbeFixture, FeedbackProbeFixture>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FeedbackProbeFixture, FeedbackProbeFixture>,
              FeedbackProbeFixture,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// UI-facing command facade for the App-scoped validation configuration.

@ProviderFor(ValidationLabController)
final validationLabControllerProvider = ValidationLabControllerProvider._();

/// UI-facing command facade for the App-scoped validation configuration.
final class ValidationLabControllerProvider
    extends $NotifierProvider<ValidationLabController, ValidationLabState> {
  /// UI-facing command facade for the App-scoped validation configuration.
  ValidationLabControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'validationLabControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$validationLabControllerHash();

  @$internal
  @override
  ValidationLabController create() => ValidationLabController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ValidationLabState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ValidationLabState>(value),
    );
  }
}

String _$validationLabControllerHash() =>
    r'a0e1dd2c70a7fd4996a09234d8bb578becb4de03';

/// UI-facing command facade for the App-scoped validation configuration.

abstract class _$ValidationLabController extends $Notifier<ValidationLabState> {
  ValidationLabState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ValidationLabState, ValidationLabState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ValidationLabState, ValidationLabState>,
              ValidationLabState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
