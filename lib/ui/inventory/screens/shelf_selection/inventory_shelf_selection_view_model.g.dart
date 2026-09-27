// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_shelf_selection_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Screen-facing projection of the inventory flow shared with later screens.

@ProviderFor(InventoryShelfSelectionViewModel)
final inventoryShelfSelectionViewModelProvider =
    InventoryShelfSelectionViewModelProvider._();

/// Screen-facing projection of the inventory flow shared with later screens.
final class InventoryShelfSelectionViewModelProvider
    extends
        $NotifierProvider<
          InventoryShelfSelectionViewModel,
          InventoryShelfSelectionState
        > {
  /// Screen-facing projection of the inventory flow shared with later screens.
  InventoryShelfSelectionViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryShelfSelectionViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryShelfSelectionViewModelHash();

  @$internal
  @override
  InventoryShelfSelectionViewModel create() =>
      InventoryShelfSelectionViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryShelfSelectionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryShelfSelectionState>(value),
    );
  }
}

String _$inventoryShelfSelectionViewModelHash() =>
    r'8b6fc73fb4077fa126bb59b040f7ae5d0515d163';

/// Screen-facing projection of the inventory flow shared with later screens.

abstract class _$InventoryShelfSelectionViewModel
    extends $Notifier<InventoryShelfSelectionState> {
  InventoryShelfSelectionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<InventoryShelfSelectionState, InventoryShelfSelectionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InventoryShelfSelectionState,
                InventoryShelfSelectionState
              >,
              InventoryShelfSelectionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
