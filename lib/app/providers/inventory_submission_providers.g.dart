// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_submission_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(inventorySubmissionContext)
final inventorySubmissionContextProvider =
    InventorySubmissionContextProvider._();

final class InventorySubmissionContextProvider
    extends
        $FunctionalProvider<
          InventorySubmissionContext,
          InventorySubmissionContext,
          InventorySubmissionContext
        >
    with $Provider<InventorySubmissionContext> {
  InventorySubmissionContextProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventorySubmissionContextProvider',
        isAutoDispose: false,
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
    r'ad06c29e525998b191f0bc6b166ad6bec5c8584e';

@ProviderFor(inventorySubmissionGateway)
final inventorySubmissionGatewayProvider =
    InventorySubmissionGatewayProvider._();

final class InventorySubmissionGatewayProvider
    extends
        $FunctionalProvider<
          InventorySubmissionGateway,
          InventorySubmissionGateway,
          InventorySubmissionGateway
        >
    with $Provider<InventorySubmissionGateway> {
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
    r'd7ee614df8c68b5c7f33fd83a687732600c5e6af';
