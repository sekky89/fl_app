// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_screen_flow_adapters.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Adapts the active flow to the shelf-selection screen contract.

@ProviderFor(inventoryShelfSelectionFlowPort)
final inventoryShelfSelectionFlowPortProvider =
    InventoryShelfSelectionFlowPortProvider._();

/// Adapts the active flow to the shelf-selection screen contract.

final class InventoryShelfSelectionFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryShelfSelectionFlowPort,
          InventoryShelfSelectionFlowPort,
          InventoryShelfSelectionFlowPort
        >
    with $Provider<InventoryShelfSelectionFlowPort> {
  /// Adapts the active flow to the shelf-selection screen contract.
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
    r'30a689afd98a127d1aaf47a6c946192c90f7b75b';

/// Projects current count state and commands through the screen-facing contract.

@ProviderFor(inventoryCountingFlowPort)
final inventoryCountingFlowPortProvider = InventoryCountingFlowPortProvider._();

/// Projects current count state and commands through the screen-facing contract.

final class InventoryCountingFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryCountingFlowPort,
          InventoryCountingFlowPort,
          InventoryCountingFlowPort
        >
    with $Provider<InventoryCountingFlowPort> {
  /// Projects current count state and commands through the screen-facing contract.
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
    r'136e5c9731b2e6d4eee076e5e7c06f78c9501583';

/// Projects current review state and commands through the screen-facing contract.

@ProviderFor(inventoryReviewFlowPort)
final inventoryReviewFlowPortProvider = InventoryReviewFlowPortProvider._();

/// Projects current review state and commands through the screen-facing contract.

final class InventoryReviewFlowPortProvider
    extends
        $FunctionalProvider<
          InventoryReviewFlowPort,
          InventoryReviewFlowPort,
          InventoryReviewFlowPort
        >
    with $Provider<InventoryReviewFlowPort> {
  /// Projects current review state and commands through the screen-facing contract.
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
    r'a72a05066e63bd2b2860a4484ef7b87d9fd9123a';
