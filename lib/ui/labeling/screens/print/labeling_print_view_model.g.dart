// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_print_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum print contract supplied by its owning flow.

@ProviderFor(LabelingPrintViewModel)
final labelingPrintViewModelProvider = LabelingPrintViewModelProvider._();

/// Uses only the minimum print contract supplied by its owning flow.
final class LabelingPrintViewModelProvider
    extends $NotifierProvider<LabelingPrintViewModel, LabelingPrintViewState> {
  /// Uses only the minimum print contract supplied by its owning flow.
  LabelingPrintViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labelingPrintViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labelingPrintViewModelHash();

  @$internal
  @override
  LabelingPrintViewModel create() => LabelingPrintViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingPrintViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabelingPrintViewState>(value),
    );
  }
}

String _$labelingPrintViewModelHash() =>
    r'a738e2d544feb197c296509185aeb6de0f812469';

/// Uses only the minimum print contract supplied by its owning flow.

abstract class _$LabelingPrintViewModel
    extends $Notifier<LabelingPrintViewState> {
  LabelingPrintViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<LabelingPrintViewState, LabelingPrintViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LabelingPrintViewState, LabelingPrintViewState>,
              LabelingPrintViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
