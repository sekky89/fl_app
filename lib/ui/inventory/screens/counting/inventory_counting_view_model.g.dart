// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_counting_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.

@ProviderFor(InventoryCountingViewModel)
final inventoryCountingViewModelProvider = InventoryCountingViewModelFamily._();

/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.
final class InventoryCountingViewModelProvider
    extends
        $NotifierProvider<
          InventoryCountingViewModel,
          InventoryCountingViewModelState
        > {
  /// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.
  InventoryCountingViewModelProvider._({
    required InventoryCountingViewModelFamily super.from,
    required ScreenInstanceId super.argument,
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
  Override overrideWithValue(InventoryCountingViewModelState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryCountingViewModelState>(
        value,
      ),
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
    r'7c376e2a9a16e64b9e27d1e87a0052569af5685e';

/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.

final class InventoryCountingViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryCountingViewModel,
          InventoryCountingViewModelState,
          InventoryCountingViewModelState,
          InventoryCountingViewModelState,
          ScreenInstanceId
        > {
  InventoryCountingViewModelFamily._()
    : super(
        retry: null,
        name: r'inventoryCountingViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.

  InventoryCountingViewModelProvider call(ScreenInstanceId screenInstanceId) =>
      InventoryCountingViewModelProvider._(
        argument: screenInstanceId,
        from: this,
      );

  @override
  String toString() => r'inventoryCountingViewModelProvider';
}

/// Owns counting-screen actions and one-shot UI effects; the flow store owns count data.

abstract class _$InventoryCountingViewModel
    extends $Notifier<InventoryCountingViewModelState> {
  late final _$args = ref.$arg as ScreenInstanceId;
  ScreenInstanceId get screenInstanceId => _$args;

  InventoryCountingViewModelState build(ScreenInstanceId screenInstanceId);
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
    return element.handleCreate(ref, () => build(_$args));
  }
}
