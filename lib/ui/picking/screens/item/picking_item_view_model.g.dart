// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'picking_item_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Uses only the minimum item contract supplied by its owning flow.

@ProviderFor(PickingItemViewModel)
final pickingItemViewModelProvider = PickingItemViewModelProvider._();

/// Uses only the minimum item contract supplied by its owning flow.
final class PickingItemViewModelProvider
    extends $NotifierProvider<PickingItemViewModel, PickingItemViewState> {
  /// Uses only the minimum item contract supplied by its owning flow.
  PickingItemViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pickingItemViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pickingItemViewModelHash();

  @$internal
  @override
  PickingItemViewModel create() => PickingItemViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PickingItemViewState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PickingItemViewState>(value),
    );
  }
}

String _$pickingItemViewModelHash() =>
    r'ce91c6bf1dc7bb257a6e77bfbc83aaa2a2135da7';

/// Uses only the minimum item contract supplied by its owning flow.

abstract class _$PickingItemViewModel extends $Notifier<PickingItemViewState> {
  PickingItemViewState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PickingItemViewState, PickingItemViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PickingItemViewState, PickingItemViewState>,
              PickingItemViewState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
