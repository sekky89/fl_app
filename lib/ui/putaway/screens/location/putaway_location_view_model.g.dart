// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_location_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum location contract supplied by its owning flow.

@ProviderFor(PutawayLocationViewModel)
final putawayLocationViewModelProvider = PutawayLocationViewModelProvider._();

/// Uses only the minimum location contract supplied by its owning flow.
final class PutawayLocationViewModelProvider
    extends
        $NotifierProvider<PutawayLocationViewModel, PutawayLocationViewState> {
  /// Uses only the minimum location contract supplied by its owning flow.
  PutawayLocationViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'putawayLocationViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$putawayLocationViewModelHash();

  @$internal
  @override
  PutawayLocationViewModel create() => PutawayLocationViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayLocationViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PutawayLocationViewState>(value),
    );
  }
}

String _$putawayLocationViewModelHash() =>
    r'77e9ecf5eba14e4526daca87aa6111a5229b335d';

/// Uses only the minimum location contract supplied by its owning flow.

abstract class _$PutawayLocationViewModel
    extends $Notifier<PutawayLocationViewState> {
  PutawayLocationViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<PutawayLocationViewState, PutawayLocationViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawayLocationViewState, PutawayLocationViewState>,
              PutawayLocationViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
