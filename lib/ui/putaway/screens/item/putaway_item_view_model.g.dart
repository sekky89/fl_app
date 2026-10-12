// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'putaway_item_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum item contract supplied by its owning flow.

@ProviderFor(PutawayItemViewModel)
final putawayItemViewModelProvider = PutawayItemViewModelProvider._();

/// Uses only the minimum item contract supplied by its owning flow.
final class PutawayItemViewModelProvider
    extends $NotifierProvider<PutawayItemViewModel, PutawayItemViewState> {
  /// Uses only the minimum item contract supplied by its owning flow.
  PutawayItemViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'putawayItemViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$putawayItemViewModelHash();

  @$internal
  @override
  PutawayItemViewModel create() => PutawayItemViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PutawayItemViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PutawayItemViewState>(value),
    );
  }
}

String _$putawayItemViewModelHash() =>
    r'eb370f3d8c87ee2f1dcf8b6c34027972de9e30e1';

/// Uses only the minimum item contract supplied by its owning flow.

abstract class _$PutawayItemViewModel extends $Notifier<PutawayItemViewState> {
  PutawayItemViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PutawayItemViewState, PutawayItemViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PutawayItemViewState, PutawayItemViewState>,
              PutawayItemViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
