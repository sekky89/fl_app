// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_view_model.dart';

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
    r'2d58180584f295ac2f797590483a8b9bcf97e15e';

@ProviderFor(InventoryViewModel)
final inventoryViewModelProvider = InventoryViewModelFamily._();

final class InventoryViewModelProvider
    extends $NotifierProvider<InventoryViewModel, InventoryState> {
  InventoryViewModelProvider._({
    required InventoryViewModelFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryViewModelHash();

  @override
  String toString() {
    return r'inventoryViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InventoryViewModel create() => InventoryViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryViewModelHash() =>
    r'eebde2f1cf8db9c368d40e700c184d15528ce775';

final class InventoryViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryViewModel,
          InventoryState,
          InventoryState,
          InventoryState,
          FlowInstanceId
        > {
  InventoryViewModelFamily._()
    : super(
        retry: null,
        name: r'inventoryViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  InventoryViewModelProvider call(FlowInstanceId flowId) =>
      InventoryViewModelProvider._(argument: flowId, from: this);

  @override
  String toString() => r'inventoryViewModelProvider';
}

abstract class _$InventoryViewModel extends $Notifier<InventoryState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowId => _$args;

  InventoryState build(FlowInstanceId flowId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<InventoryState, InventoryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InventoryState, InventoryState>,
              InventoryState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
