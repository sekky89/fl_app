// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labeling_item_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum item contract supplied by its owning flow.

@ProviderFor(LabelingItemViewModel)
final labelingItemViewModelProvider = LabelingItemViewModelProvider._();

/// Uses only the minimum item contract supplied by its owning flow.
final class LabelingItemViewModelProvider
    extends $NotifierProvider<LabelingItemViewModel, LabelingItemViewState> {
  /// Uses only the minimum item contract supplied by its owning flow.
  LabelingItemViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'labelingItemViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$labelingItemViewModelHash();

  @$internal
  @override
  LabelingItemViewModel create() => LabelingItemViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LabelingItemViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LabelingItemViewState>(value),
    );
  }
}

String _$labelingItemViewModelHash() =>
    r'f239032e4aa4ea2f15c3557d0a18c29716461b4a';

/// Uses only the minimum item contract supplied by its owning flow.

abstract class _$LabelingItemViewModel
    extends $Notifier<LabelingItemViewState> {
  LabelingItemViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LabelingItemViewState, LabelingItemViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LabelingItemViewState, LabelingItemViewState>,
              LabelingItemViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
