// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_submission_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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

/// Resolves update metadata from the active validated login-session snapshot.
///
/// Throws [StateError] when the session or inventory action is unavailable.

@ProviderFor(inventorySubmissionContext)
final inventorySubmissionContextProvider =
    InventorySubmissionContextProvider._();

/// Resolves update metadata from the active validated login-session snapshot.
///
/// Throws [StateError] when the session or inventory action is unavailable.

final class InventorySubmissionContextProvider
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
    r'49e9e9ed30a79ba48467b4308255e2ae0bea3399';
