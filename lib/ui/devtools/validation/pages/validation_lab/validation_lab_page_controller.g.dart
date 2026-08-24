// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_lab_page_controller.dart';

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
        isAutoDispose: true,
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
    r'af8d7c0e2a0af8b7b976137df56fd6f57bc880d2';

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

/// Page-scoped command facade for the App-scoped validation configuration.

@ProviderFor(ValidationLabPageController)
final validationLabPageControllerProvider =
    ValidationLabPageControllerProvider._();

/// Page-scoped command facade for the App-scoped validation configuration.
final class ValidationLabPageControllerProvider
    extends
        $NotifierProvider<ValidationLabPageController, ValidationLabPageState> {
  /// Page-scoped command facade for the App-scoped validation configuration.
  ValidationLabPageControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'validationLabPageControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$validationLabPageControllerHash();

  @$internal
  @override
  ValidationLabPageController create() => ValidationLabPageController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ValidationLabPageState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ValidationLabPageState>(value),
    );
  }
}

String _$validationLabPageControllerHash() =>
    r'3935cf64870dea0b1418100d441a22e11c80c1b1';

/// Page-scoped command facade for the App-scoped validation configuration.

abstract class _$ValidationLabPageController
    extends $Notifier<ValidationLabPageState> {
  ValidationLabPageState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<ValidationLabPageState, ValidationLabPageState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ValidationLabPageState, ValidationLabPageState>,
              ValidationLabPageState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
