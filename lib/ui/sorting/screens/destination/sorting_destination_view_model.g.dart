// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_destination_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum destination contract supplied by its owning flow.

@ProviderFor(SortingDestinationViewModel)
final sortingDestinationViewModelProvider =
    SortingDestinationViewModelProvider._();

/// Uses only the minimum destination contract supplied by its owning flow.
final class SortingDestinationViewModelProvider
    extends
        $NotifierProvider<
          SortingDestinationViewModel,
          SortingDestinationViewState
        > {
  /// Uses only the minimum destination contract supplied by its owning flow.
  SortingDestinationViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sortingDestinationViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sortingDestinationViewModelHash();

  @$internal
  @override
  SortingDestinationViewModel create() => SortingDestinationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SortingDestinationViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SortingDestinationViewState>(value),
    );
  }
}

String _$sortingDestinationViewModelHash() =>
    r'96b73dec11b98baae7cb56738e24b0f90c9faa9c';

/// Uses only the minimum destination contract supplied by its owning flow.

abstract class _$SortingDestinationViewModel
    extends $Notifier<SortingDestinationViewState> {
  SortingDestinationViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<SortingDestinationViewState, SortingDestinationViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                SortingDestinationViewState,
                SortingDestinationViewState
              >,
              SortingDestinationViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
