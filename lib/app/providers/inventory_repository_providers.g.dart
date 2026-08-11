// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_repository_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Composition root for the inventory repository implementation.
///
/// The inventory ViewModel consumes only [InventoryRepository]. Fixture/API
/// selection and concrete construction stay at the application boundary.

@ProviderFor(inventoryRepository)
final inventoryRepositoryProvider = InventoryRepositoryProvider._();

/// Composition root for the inventory repository implementation.
///
/// The inventory ViewModel consumes only [InventoryRepository]. Fixture/API
/// selection and concrete construction stay at the application boundary.

final class InventoryRepositoryProvider
    extends
        $FunctionalProvider<
          InventoryRepository,
          InventoryRepository,
          InventoryRepository
        >
    with $Provider<InventoryRepository> {
  /// Composition root for the inventory repository implementation.
  ///
  /// The inventory ViewModel consumes only [InventoryRepository]. Fixture/API
  /// selection and concrete construction stay at the application boundary.
  InventoryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inventoryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inventoryRepositoryHash();

  @$internal
  @override
  $ProviderElement<InventoryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InventoryRepository create(Ref ref) {
    return inventoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InventoryRepository>(value),
    );
  }
}

String _$inventoryRepositoryHash() =>
    r'7d0ad9ffcb710b8da3dc911c383703dd91cc7f1f';
