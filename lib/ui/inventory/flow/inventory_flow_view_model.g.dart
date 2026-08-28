// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_flow_view_model.dart';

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

@ProviderFor(InventoryFlowViewModel)
final inventoryFlowViewModelProvider = InventoryFlowViewModelFamily._();

final class InventoryFlowViewModelProvider
    extends $NotifierProvider<InventoryFlowViewModel, InventoryFlowState> {
  InventoryFlowViewModelProvider._({
    required InventoryFlowViewModelFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryFlowViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryFlowViewModelHash();

  @override
  String toString() {
    return r'inventoryFlowViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InventoryFlowViewModel create() => InventoryFlowViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryFlowState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryFlowState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryFlowViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryFlowViewModelHash() =>
    r'a1928c1088c0551f478b6767ad7d6ab2bf0b33f0';

final class InventoryFlowViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryFlowViewModel,
          InventoryFlowState,
          InventoryFlowState,
          InventoryFlowState,
          FlowInstanceId
        > {
  InventoryFlowViewModelFamily._()
    : super(
        retry: null,
        name: r'inventoryFlowViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InventoryFlowViewModelProvider call(FlowInstanceId flowId) =>
      InventoryFlowViewModelProvider._(argument: flowId, from: this);

  @override
  String toString() => r'inventoryFlowViewModelProvider';
}

abstract class _$InventoryFlowViewModel extends $Notifier<InventoryFlowState> {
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
