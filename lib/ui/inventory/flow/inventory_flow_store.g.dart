// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Supplies the operation identity generator independently of flow state.

@ProviderFor(inventoryOperationIdFactory)
final inventoryOperationIdFactoryProvider =
    InventoryOperationIdFactoryProvider._();

/// Supplies the operation identity generator independently of flow state.

final class InventoryOperationIdFactoryProvider
    extends
        $FunctionalProvider<
          InventoryOperationIdFactory,
          InventoryOperationIdFactory,
          InventoryOperationIdFactory
        >
    with $Provider<InventoryOperationIdFactory> {
  /// Supplies the operation identity generator independently of flow state.
  InventoryOperationIdFactoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryOperationIdFactoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryOperationIdFactoryHash();

  @$internal
  @override
  $ProviderElement<InventoryOperationIdFactory> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryOperationIdFactory create(Ref ref) {
    return inventoryOperationIdFactory(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryOperationIdFactory value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryOperationIdFactory>(value),
    );
  }
}

String _$inventoryOperationIdFactoryHash() =>
    r'1d2dba5af2bc4a965e905e117dfedd691b90ed0f';

/// Owns in-memory counting data, cancellable reads, and explicit submission retries.

@ProviderFor(InventoryFlowStore)
final inventoryFlowStoreProvider = InventoryFlowStoreProvider._();

/// Owns in-memory counting data, cancellable reads, and explicit submission retries.
final class InventoryFlowStoreProvider
    extends $NotifierProvider<InventoryFlowStore, InventoryFlowState> {
  /// Owns in-memory counting data, cancellable reads, and explicit submission retries.
  InventoryFlowStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryFlowStoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryFlowStoreHash();

  @$internal
  @override
  InventoryFlowStore create() => InventoryFlowStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryFlowState>(value),
    );
  }
}

String _$inventoryFlowStoreHash() =>
    r'7bd048259147af573c2a7512e73cb1b5bb0939f7';

/// Owns in-memory counting data, cancellable reads, and explicit submission retries.

abstract class _$InventoryFlowStore extends $Notifier<InventoryFlowState> {
  InventoryFlowState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<InventoryFlowState, InventoryFlowState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InventoryFlowState, InventoryFlowState>,
              InventoryFlowState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
