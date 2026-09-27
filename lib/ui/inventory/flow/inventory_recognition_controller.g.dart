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
    InventoryRecognitionControllerProvider._();

/// Owns recognition resources for one inventory business-flow instance.
final class InventoryRecognitionControllerProvider
    extends
        $NotifierProvider<
          InventoryRecognitionController,
          InventoryRecognitionState
        > {
  /// Owns recognition resources for one inventory business-flow instance.
  InventoryRecognitionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRecognitionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRecognitionControllerHash();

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
}

String _$inventoryRecognitionControllerHash() =>
    r'de3f12be4ae13f58c254cbb9a4b623ff6609922c';

/// Owns recognition resources for one inventory business-flow instance.

abstract class _$InventoryRecognitionController
    extends $Notifier<InventoryRecognitionState> {
  InventoryRecognitionState build();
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
    return element.handleCreate(ref, build);
  }
}
