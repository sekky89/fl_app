// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_location_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns local screen behavior and delegates business actions to its dedicated flow.

@ProviderFor(PutawayLocationViewModel)
final putawayLocationViewModelProvider = PutawayLocationViewModelProvider._();

/// Owns local screen behavior and delegates business actions to its dedicated flow.
final class PutawayLocationViewModelProvider
    extends $NotifierProvider<PutawayLocationViewModel, PutawayLocationViewState> {
  /// Owns local screen behavior and delegates business actions to its dedicated flow.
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
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<PutawayLocationViewState>(value));
  }
}

String _$putawayLocationViewModelHash() => r'517dbfed5428edb1e088917a91a96c559f52d279';

/// Owns local screen behavior and delegates business actions to its dedicated flow.

abstract class _$PutawayLocationViewModel extends $Notifier<PutawayLocationViewState> {
  PutawayLocationViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawayLocationViewState, PutawayLocationViewState>;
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
