// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_submission_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Resolves update metadata from the active validated login-session snapshot.
///
/// Throws [StateError] when the session or inventory action is unavailable.

@ProviderFor(configuredInventorySubmissionContext)
final configuredInventorySubmissionContextProvider =
    ConfiguredInventorySubmissionContextProvider._();

/// Resolves update metadata from the active validated login-session snapshot.
///
/// Throws [StateError] when the session or inventory action is unavailable.

final class ConfiguredInventorySubmissionContextProvider
    extends
        $FunctionalProvider<
          InventorySubmissionContext,
          InventorySubmissionContext,
          InventorySubmissionContext
        >
    with $Provider<InventorySubmissionContext> {
  /// Resolves update metadata from the active validated login-session snapshot.
  ///
  /// Throws [StateError] when the session or inventory action is unavailable.
  ConfiguredInventorySubmissionContextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'configuredInventorySubmissionContextProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$configuredInventorySubmissionContextHash();

  @$internal
  @override
  $ProviderElement<InventorySubmissionContext> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventorySubmissionContext create(Ref ref) {
    return configuredInventorySubmissionContext(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventorySubmissionContext value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventorySubmissionContext>(value),
    );
  }
}

String _$configuredInventorySubmissionContextHash() =>
    r'10a33f1861e3f30d8a5e8c9dbbb756bee2e288f9';

/// Composes the online submission boundary for inventory updates.

@ProviderFor(inventorySubmissionGateway)
final inventorySubmissionGatewayProvider =
    InventorySubmissionGatewayProvider._();

/// Composes the online submission boundary for inventory updates.

final class InventorySubmissionGatewayProvider
    extends
        $FunctionalProvider<
          InventorySubmissionGateway,
          InventorySubmissionGateway,
          InventorySubmissionGateway
        >
    with $Provider<InventorySubmissionGateway> {
  /// Composes the online submission boundary for inventory updates.
  InventorySubmissionGatewayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventorySubmissionGatewayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventorySubmissionGatewayHash();

  @$internal
  @override
  $ProviderElement<InventorySubmissionGateway> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventorySubmissionGateway create(Ref ref) {
    return inventorySubmissionGateway(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventorySubmissionGateway value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventorySubmissionGateway>(value),
    );
  }
}

String _$inventorySubmissionGatewayHash() =>
    r'30db76bd76e9bc6e7b7737d9fbf2ae8dde5fbb65';

/// Exposes configured submission metadata for the active consumer lifetime.

@ProviderFor(inventorySubmissionContext)
final inventorySubmissionContextProvider =
    InventorySubmissionContextProvider._();

/// Exposes configured submission metadata for the active consumer lifetime.

final class InventorySubmissionContextProvider
    extends
        $FunctionalProvider<
          InventorySubmissionContext,
          InventorySubmissionContext,
          InventorySubmissionContext
        >
    with $Provider<InventorySubmissionContext> {
  /// Exposes configured submission metadata for the active consumer lifetime.
  InventorySubmissionContextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventorySubmissionContextProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventorySubmissionContextHash();

  @$internal
  @override
  $ProviderElement<InventorySubmissionContext> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventorySubmissionContext create(Ref ref) {
    return inventorySubmissionContext(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventorySubmissionContext value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventorySubmissionContext>(value),
    );
  }
}

String _$inventorySubmissionContextHash() =>
    r'fde6fab3082011d3ad6fda268ec1fae089c8dc02';
