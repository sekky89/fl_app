// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(SortingWorkViewModel)
final sortingWorkViewModelProvider = SortingWorkViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class SortingWorkViewModelProvider extends $NotifierProvider<SortingWorkViewModel, SortingWorkViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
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
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SortingWorkViewState>(value));
  }
}

String _$sortingWorkViewModelHash() => r'01c6b89d799594dab0f6a1300aa4dec2148e27aa';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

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
