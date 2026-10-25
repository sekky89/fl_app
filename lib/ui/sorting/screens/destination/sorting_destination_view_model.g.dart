// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sorting_destination_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(SortingDestinationViewModel)
final sortingDestinationViewModelProvider = SortingDestinationViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class SortingDestinationViewModelProvider
    extends $NotifierProvider<SortingDestinationViewModel, SortingDestinationViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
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
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SortingDestinationViewState>(value));
  }
}

String _$sortingDestinationViewModelHash() => r'e784c3264730a57fc13b9f0457389b2a7cfb43b7';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$SortingDestinationViewModel extends $Notifier<SortingDestinationViewState> {
  SortingDestinationViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SortingDestinationViewState, SortingDestinationViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SortingDestinationViewState, SortingDestinationViewState>,
              SortingDestinationViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
