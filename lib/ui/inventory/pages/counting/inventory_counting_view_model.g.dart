// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_counting_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns counting-screen commands while the flow store owns count data.

@ProviderFor(InventoryCountingViewModel)
final inventoryCountingViewModelProvider = InventoryCountingViewModelFamily._();

/// Owns counting-screen commands while the flow store owns count data.
final class InventoryCountingViewModelProvider
    extends
        $NotifierProvider<InventoryCountingViewModel, InventoryCountingState> {
  /// Owns counting-screen commands while the flow store owns count data.
  InventoryCountingViewModelProvider._({
    required InventoryCountingViewModelFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryCountingViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryCountingViewModelHash();

  @override
  String toString() {
    return r'inventoryCountingViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InventoryCountingViewModel create() => InventoryCountingViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryCountingState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryCountingState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryCountingViewModelProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryCountingViewModelHash() =>
    r'648b915a680ea488c5d432c0bd494db4d9953060';

/// Owns counting-screen commands while the flow store owns count data.

final class InventoryCountingViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryCountingViewModel,
          InventoryCountingState,
          InventoryCountingState,
          InventoryCountingState,
          FlowInstanceId
        > {
  InventoryCountingViewModelFamily._()
    : super(
        retry: null,
        name: r'inventoryCountingViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns counting-screen commands while the flow store owns count data.

  InventoryCountingViewModelProvider call(FlowInstanceId flowInstanceId) =>
      InventoryCountingViewModelProvider._(
        argument: flowInstanceId,
        from: this,
      );

  @override
  String toString() => r'inventoryCountingViewModelProvider';
}

/// Owns counting-screen commands while the flow store owns count data.

abstract class _$InventoryCountingViewModel
    extends $Notifier<InventoryCountingState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowInstanceId => _$args;

  InventoryCountingState build(FlowInstanceId flowInstanceId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<InventoryCountingState, InventoryCountingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InventoryCountingState, InventoryCountingState>,
              InventoryCountingState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
