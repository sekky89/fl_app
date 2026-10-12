// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum work contract supplied by its owning flow.

@ProviderFor(SortingWorkViewModel)
final sortingWorkViewModelProvider = SortingWorkViewModelProvider._();

/// Uses only the minimum work contract supplied by its owning flow.
final class SortingWorkViewModelProvider
    extends $NotifierProvider<SortingWorkViewModel, SortingWorkViewState> {
  /// Uses only the minimum work contract supplied by its owning flow.
  SortingWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortingWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortingWorkViewModelHash();

  @$internal
  @override
  SortingWorkViewModel create() => SortingWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingWorkViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SortingWorkViewState>(value),
    );
  }
}

String _$sortingWorkViewModelHash() =>
    r'bea16513cfa952fa91c8e184ee6e3f1099060d2a';

/// Uses only the minimum work contract supplied by its owning flow.

abstract class _$SortingWorkViewModel extends $Notifier<SortingWorkViewState> {
  SortingWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SortingWorkViewState, SortingWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingWorkViewState, SortingWorkViewState>,
              SortingWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
