// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_flow_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(inventoryOperationIdFactory)
final inventoryOperationIdFactoryProvider =
    InventoryOperationIdFactoryProvider._();

final class InventoryOperationIdFactoryProvider
    extends
        $FunctionalProvider<
          InventoryOperationIdFactory,
          InventoryOperationIdFactory,
          InventoryOperationIdFactory
        >
    with $Provider<InventoryOperationIdFactory> {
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
    r'bd35b32dc9cbcfa6a19ba39531518fc8ae77fcd3';

@ProviderFor(InventoryFlowStore)
final inventoryFlowStoreProvider = InventoryFlowStoreFamily._();

final class InventoryFlowStoreProvider
    extends $NotifierProvider<InventoryFlowStore, InventoryFlowState> {
  InventoryFlowStoreProvider._({
    required InventoryFlowStoreFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryFlowStoreProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryFlowStoreHash();

  @override
  String toString() {
    return r'inventoryFlowStoreProvider'
        ''
        '($argument)';
  }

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

  @override
  bool operator ==(Object other) {
    return other is InventoryFlowStoreProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryFlowStoreHash() =>
    r'8bf9821113eb66067d3087640864340ecd2a8f00';

final class InventoryFlowStoreFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryFlowStore,
          InventoryFlowState,
          InventoryFlowState,
          InventoryFlowState,
          FlowInstanceId
        > {
  InventoryFlowStoreFamily._()
    : super(
        retry: null,
        name: r'inventoryFlowStoreProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InventoryFlowStoreProvider call(FlowInstanceId flowId) =>
      InventoryFlowStoreProvider._(argument: flowId, from: this);

  @override
  String toString() => r'inventoryFlowStoreProvider';
}

abstract class _$InventoryFlowStore extends $Notifier<InventoryFlowState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowId => _$args;

  InventoryFlowState build(FlowInstanceId flowId);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
