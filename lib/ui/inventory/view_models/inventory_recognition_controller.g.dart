// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_recognition_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns recognition resources for one inventory business-flow instance.

@ProviderFor(InventoryRecognitionController)
final inventoryRecognitionControllerProvider =
    InventoryRecognitionControllerFamily._();

/// Owns recognition resources for one inventory business-flow instance.
final class InventoryRecognitionControllerProvider
    extends
        $NotifierProvider<
          InventoryRecognitionController,
          InventoryRecognitionState
        > {
  /// Owns recognition resources for one inventory business-flow instance.
  InventoryRecognitionControllerProvider._({
    required InventoryRecognitionControllerFamily super.from,
    required FlowInstanceId super.argument,
  }) : super(
         retry: null,
         name: r'inventoryRecognitionControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$inventoryRecognitionControllerHash();

  @override
  String toString() {
    return r'inventoryRecognitionControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  InventoryRecognitionController create() => InventoryRecognitionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRecognitionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRecognitionState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is InventoryRecognitionControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$inventoryRecognitionControllerHash() =>
    r'983a1aa25a8b79210295ef4310db588e8686ec03';

/// Owns recognition resources for one inventory business-flow instance.

final class InventoryRecognitionControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          InventoryRecognitionController,
          InventoryRecognitionState,
          InventoryRecognitionState,
          InventoryRecognitionState,
          FlowInstanceId
        > {
  InventoryRecognitionControllerFamily._()
    : super(
        retry: null,
        name: r'inventoryRecognitionControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Owns recognition resources for one inventory business-flow instance.

  InventoryRecognitionControllerProvider call(FlowInstanceId flowInstanceId) =>
      InventoryRecognitionControllerProvider._(
        argument: flowInstanceId,
        from: this,
      );

  @override
  String toString() => r'inventoryRecognitionControllerProvider';
}

/// Owns recognition resources for one inventory business-flow instance.

abstract class _$InventoryRecognitionController
    extends $Notifier<InventoryRecognitionState> {
  late final _$args = ref.$arg as FlowInstanceId;
  FlowInstanceId get flowInstanceId => _$args;

  InventoryRecognitionState build(FlowInstanceId flowInstanceId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<InventoryRecognitionState, InventoryRecognitionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InventoryRecognitionState, InventoryRecognitionState>,
              InventoryRecognitionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
