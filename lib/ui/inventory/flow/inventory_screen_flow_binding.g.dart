// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_screen_flow_binding.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Selects the screen-facing implementation for this flow instance.

@ProviderFor(inventoryShelfSelectionFlowPort)
final inventoryShelfSelectionFlowPortProvider =
    InventoryShelfSelectionFlowPortProvider._();

/// Selects the screen-facing implementation for this flow instance.

final class InventoryShelfSelectionFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryShelfSelectionFlowPort,
          InventoryShelfSelectionFlowPort,
          InventoryShelfSelectionFlowPort
        >
    with $Provider<InventoryShelfSelectionFlowPort> {
  /// Selects the screen-facing implementation for this flow instance.
  InventoryShelfSelectionFlowPortProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryShelfSelectionFlowPortProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryShelfSelectionFlowPortHash();

  @$internal
  @override
  $ProviderElement<InventoryShelfSelectionFlowPort> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryShelfSelectionFlowPort create(Ref ref) {
    return inventoryShelfSelectionFlowPort(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryShelfSelectionFlowPort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryShelfSelectionFlowPort>(
        value,
      ),
    );
  }
}

String _$inventoryShelfSelectionFlowPortHash() =>
    r'20c9cebbf0e053622f9bb445f8de2842bcc1bdbf';

/// Binds the counting ViewModel to the active flow implementation.

@ProviderFor(inventoryCountingFlowPort)
final inventoryCountingFlowPortProvider = InventoryCountingFlowPortProvider._();

/// Binds the counting ViewModel to the active flow implementation.

final class InventoryCountingFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryCountingFlowPort,
          InventoryCountingFlowPort,
          InventoryCountingFlowPort
        >
    with $Provider<InventoryCountingFlowPort> {
  /// Binds the counting ViewModel to the active flow implementation.
  InventoryCountingFlowPortProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryCountingFlowPortProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryCountingFlowPortHash();

  @$internal
  @override
  $ProviderElement<InventoryCountingFlowPort> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryCountingFlowPort create(Ref ref) {
    return inventoryCountingFlowPort(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryCountingFlowPort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryCountingFlowPort>(value),
    );
  }
}

String _$inventoryCountingFlowPortHash() =>
    r'3f3217305bdc61e86d13efa4f98ed6d5b4145958';

/// Binds the review ViewModel to the active flow implementation.

@ProviderFor(inventoryReviewFlowPort)
final inventoryReviewFlowPortProvider = InventoryReviewFlowPortProvider._();

/// Binds the review ViewModel to the active flow implementation.

final class InventoryReviewFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryReviewFlowPort,
          InventoryReviewFlowPort,
          InventoryReviewFlowPort
        >
    with $Provider<InventoryReviewFlowPort> {
  /// Binds the review ViewModel to the active flow implementation.
  InventoryReviewFlowPortProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryReviewFlowPortProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryReviewFlowPortHash();

  @$internal
  @override
  $ProviderElement<InventoryReviewFlowPort> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryReviewFlowPort create(Ref ref) {
    return inventoryReviewFlowPort(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryReviewFlowPort value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryReviewFlowPort>(value),
    );
  }
}

String _$inventoryReviewFlowPortHash() =>
    r'65dd2f354e4868a02ebc1a3515e4d36820691b6c';
