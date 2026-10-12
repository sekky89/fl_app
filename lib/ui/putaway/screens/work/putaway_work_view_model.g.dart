// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_work_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum work contract supplied by its owning flow.

@ProviderFor(PutawayWorkViewModel)
final putawayWorkViewModelProvider = PutawayWorkViewModelProvider._();

/// Uses only the minimum work contract supplied by its owning flow.
final class PutawayWorkViewModelProvider
    extends $NotifierProvider<PutawayWorkViewModel, PutawayWorkViewState> {
  /// Uses only the minimum work contract supplied by its owning flow.
  PutawayWorkViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'putawayWorkViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$putawayWorkViewModelHash();

  @$internal
  @override
  PutawayWorkViewModel create() => PutawayWorkViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayWorkViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PutawayWorkViewState>(value),
    );
  }
}

String _$putawayWorkViewModelHash() =>
    r'6868e35f04afe45b459a6979643b8eca951c88f6';

/// Uses only the minimum work contract supplied by its owning flow.

abstract class _$PutawayWorkViewModel extends $Notifier<PutawayWorkViewState> {
  PutawayWorkViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawayWorkViewState, PutawayWorkViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawayWorkViewState, PutawayWorkViewState>,
              PutawayWorkViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
