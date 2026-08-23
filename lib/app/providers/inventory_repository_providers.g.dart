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
    extends $FunctionalProvider<InventoryRepository, InventoryRepository, InventoryRepository>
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
  $ProviderElement<InventoryRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  InventoryRepository create(Ref ref) {
    return inventoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InventoryRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<InventoryRepository>(value));
  }
}

String _$inventoryRepositoryHash() => r'ced8c9438e559fa5c0b6b710afdfa6ffe63f30a0';

@ProviderFor(loadInventoryShelvesUseCase)
final loadInventoryShelvesUseCaseProvider = LoadInventoryShelvesUseCaseProvider._();

final class LoadInventoryShelvesUseCaseProvider
    extends $FunctionalProvider<LoadInventoryShelvesUseCase, LoadInventoryShelvesUseCase, LoadInventoryShelvesUseCase>
    with $Provider<LoadInventoryShelvesUseCase> {
  LoadInventoryShelvesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loadInventoryShelvesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loadInventoryShelvesUseCaseHash();

  @$internal
  @override
  $ProviderElement<LoadInventoryShelvesUseCase> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LoadInventoryShelvesUseCase create(Ref ref) {
    return loadInventoryShelvesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoadInventoryShelvesUseCase value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LoadInventoryShelvesUseCase>(value));
  }
}

String _$loadInventoryShelvesUseCaseHash() => r'90d3a5812f69cd28c2528b73819e406033ca0af7';

@ProviderFor(loadInventoryProductsUseCase)
final loadInventoryProductsUseCaseProvider = LoadInventoryProductsUseCaseProvider._();

final class LoadInventoryProductsUseCaseProvider
    extends
        $FunctionalProvider<LoadInventoryProductsUseCase, LoadInventoryProductsUseCase, LoadInventoryProductsUseCase>
    with $Provider<LoadInventoryProductsUseCase> {
  LoadInventoryProductsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loadInventoryProductsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loadInventoryProductsUseCaseHash();

  @$internal
  @override
  $ProviderElement<LoadInventoryProductsUseCase> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LoadInventoryProductsUseCase create(Ref ref) {
    return loadInventoryProductsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoadInventoryProductsUseCase value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LoadInventoryProductsUseCase>(value));
  }
}

String _$loadInventoryProductsUseCaseHash() => r'4798eb869d7c8405c97661e7fb4436e4769a38b5';
