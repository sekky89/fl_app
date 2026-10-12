// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_item_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum item contract supplied by its owning flow.

@ProviderFor(SortingItemViewModel)
final sortingItemViewModelProvider = SortingItemViewModelProvider._();

/// Uses only the minimum item contract supplied by its owning flow.
final class SortingItemViewModelProvider
    extends $NotifierProvider<SortingItemViewModel, SortingItemViewState> {
  /// Uses only the minimum item contract supplied by its owning flow.
  SortingItemViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortingItemViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortingItemViewModelHash();

  @$internal
  @override
  SortingItemViewModel create() => SortingItemViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingItemViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SortingItemViewState>(value),
    );
  }
}

String _$sortingItemViewModelHash() =>
    r'9c8d0f64a82576f8b4ca75f8ee7368972f0b89c7';

/// Uses only the minimum item contract supplied by its owning flow.

abstract class _$SortingItemViewModel extends $Notifier<SortingItemViewState> {
  SortingItemViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SortingItemViewState, SortingItemViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingItemViewState, SortingItemViewState>,
              SortingItemViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
