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
    InventoryShelfSelectionViewModelFamily._();

/// Screen-facing projection of the inventory flow shared with later screens.
final class InventoryShelfSelectionViewModelProvider
    extends
        $NotifierProvider<
          InventoryShelfSelectionViewModel,
          InventoryShelfSelectionState
        > {
  /// Screen-facing projection of the inventory flow shared with later screens.
  InventoryShelfSelectionViewModelProvider._({
    required InventoryShelfSelectionViewModelFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryShelfSelectionViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryShelfSelectionViewModelHash();

  @override
  String toString() {
    return r'inventoryShelfSelectionViewModelProvider'
        ''
        '($argument)';
  }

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

  @override
  bool operator ==(Object other) {
    return other is InventoryShelfSelectionViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryShelfSelectionViewModelHash() =>
    r'21638dde07506c00cfb563f1439ca5886b8e54d8';

/// Screen-facing projection of the inventory flow shared with later screens.

final class InventoryShelfSelectionViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryShelfSelectionViewModel,
          InventoryShelfSelectionState,
          InventoryShelfSelectionState,
          InventoryShelfSelectionState,
          FlowInstanceId
        > {
  InventoryShelfSelectionViewModelFamily._()
    : super(
        retry: null,
        name: r'inventoryShelfSelectionViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Screen-facing projection of the inventory flow shared with later screens.

  InventoryShelfSelectionViewModelProvider call(
    FlowInstanceId flowInstanceId,
  ) => InventoryShelfSelectionViewModelProvider._(
    argument: flowInstanceId,
    from: this,
  );

  @override
  String toString() => r'inventoryShelfSelectionViewModelProvider';
}

/// Screen-facing projection of the inventory flow shared with later screens.

abstract class _$InventoryShelfSelectionViewModel
    extends $Notifier<InventoryShelfSelectionState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowInstanceId => _$args;

  InventoryShelfSelectionState build(FlowInstanceId flowInstanceId);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
