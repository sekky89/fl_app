import 'dart:collection';

import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:fl_app/domain/validation/validation_scenario.dart';

/// Deterministic inventory data for UI, scrolling, and performance checks.
///
/// The presets deliberately generate their records instead of storing thousands
/// of fixture literals. Supplying the same [seed] always produces the same IDs
/// and values.
final class FixtureInventoryDataset {
  FixtureInventoryDataset._({
    required List<InventoryShelf> shelves,
    required Map<String, List<InventoryProduct>> productsByShelf,
    required this.targetShelfId,
  }) : shelves = UnmodifiableListView(shelves),
       productsByShelf = UnmodifiableMapView({
         for (final entry in productsByShelf.entries) entry.key: UnmodifiableListView(entry.value),
       });

  /// A compact dataset equivalent in size to the original hand-written fixture.
  factory FixtureInventoryDataset.small({int seed = 1}) => _generate(seed: seed, shelfCount: 2, productsPerShelf: 2);

  /// 50 shelves with 100 products each (5,000 products in total).
  factory FixtureInventoryDataset.medium({int seed = 1}) =>
      _generate(seed: seed, shelfCount: 50, productsPerShelf: 100);

  /// 100 shelves, including one target shelf with 2,000 products.
  ///
  /// Non-target shelves contain 40 products so menu and shelf-level screens
  /// also exercise a meaningful data volume without allocating 200,000 rows.
  factory FixtureInventoryDataset.large({int seed = 1}) =>
      _generate(seed: seed, shelfCount: 100, productsPerShelf: 40, targetShelfProductCount: 2000);

  factory FixtureInventoryDataset.forProfile(InventoryDataProfile profile, {int seed = 1}) => switch (profile) {
    InventoryDataProfile.small => FixtureInventoryDataset.small(seed: seed),
    InventoryDataProfile.medium => FixtureInventoryDataset.medium(seed: seed),
    InventoryDataProfile.large => FixtureInventoryDataset.large(seed: seed),
  };

  final List<InventoryShelf> shelves;
  final Map<String, List<InventoryProduct>> productsByShelf;
  final String targetShelfId;

  int get productCount => productsByShelf.values.fold(0, (total, products) => total + products.length);

  static FixtureInventoryDataset _generate({
    required int seed,
    required int shelfCount,
    required int productsPerShelf,
    int? targetShelfProductCount,
  }) {
    if (seed < 0) {
      throw RangeError.value(seed, 'seed', 'must not be negative');
    }

    final seedPart = seed.toString().padLeft(4, '0');
    final shelves = <InventoryShelf>[];
    final productsByShelf = <String, List<InventoryProduct>>{};

    for (var shelfIndex = 0; shelfIndex < shelfCount; shelfIndex++) {
      final shelfNumber = shelfIndex + 1;
      final shelfPart = shelfNumber.toString().padLeft(3, '0');
      final shelfId = 'fixture-$seedPart-shelf-$shelfPart';
      final productCount = shelfIndex == 0 ? targetShelfProductCount ?? productsPerShelf : productsPerShelf;

      shelves.add(
        InventoryShelf(
          id: shelfId,
          version: 'fixture-v1',
          name: 'Shelf $shelfPart',
          locationCount: 1 + ((seed + shelfNumber * 7) % 8),
        ),
      );
      productsByShelf[shelfId] = List.generate(productCount, (productIndex) {
        final productNumber = productIndex + 1;
        final productPart = productNumber.toString().padLeft(4, '0');
        final numericCode = seed * 100000000 + shelfNumber * 10000 + productNumber;
        return InventoryProduct(
          id: 'fixture-$seedPart-product-$shelfPart-$productPart',
          version: 'fixture-v1',
          code: numericCode.toString().padLeft(13, '0'),
          name: 'Product $shelfPart-$productPart',
          expectedQuantity: 1 + ((seed * 31 + shelfNumber * 17 + productNumber * 13) % 200),
          unit: switch ((seed + shelfNumber + productNumber) % 3) {
            0 => 'piece',
            1 => 'case',
            _ => 'box',
          },
        );
      }, growable: false);
    }

    return FixtureInventoryDataset._(
      shelves: shelves,
      productsByShelf: productsByShelf,
      targetShelfId: shelves.first.id,
    );
  }
}
