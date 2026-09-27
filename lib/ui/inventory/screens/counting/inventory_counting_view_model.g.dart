// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_counting_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.

@ProviderFor(InventoryCountingViewModel)
final inventoryCountingViewModelProvider =
    InventoryCountingViewModelProvider._();

/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.
final class InventoryCountingViewModelProvider
    extends
        $NotifierProvider<
          InventoryCountingViewModel,
          InventoryCountingViewModelState
        > {
  /// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.
  InventoryCountingViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryCountingViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryCountingViewModelHash();

  @$internal
  @override
  InventoryCountingViewModel create() => InventoryCountingViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryCountingViewModelState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryCountingViewModelState>(
        value,
      ),
    );
  }
}

String _$inventoryCountingViewModelHash() =>
    r'f0fdf07ae99267728b21fedeac8c575ec3c592d9';

/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.

abstract class _$InventoryCountingViewModel
    extends $Notifier<InventoryCountingViewModelState> {
  InventoryCountingViewModelState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              InventoryCountingViewModelState,
              InventoryCountingViewModelState
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                InventoryCountingViewModelState,
                InventoryCountingViewModelState
              >,
              InventoryCountingViewModelState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
