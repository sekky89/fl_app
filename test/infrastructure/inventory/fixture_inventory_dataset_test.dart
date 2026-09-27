import 'package:fl_app/infrastructure/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/infrastructure/inventory/fake_inventory_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('small preset remains equivalent to the original fixture size', () {
    final dataset = FixtureInventoryDataset.small();

    expect(dataset.shelves, hasLength(2));
    expect(dataset.productCount, 4);
    expect(dataset.productsByShelf.values, everyElement(hasLength(2)));
  });

  test('medium preset has 50 shelves and 100 unique products per shelf', () {
    final dataset = FixtureInventoryDataset.medium(seed: 42);
    final products = dataset.productsByShelf.values.expand((products) => products).toList();

    expect(dataset.shelves, hasLength(50));
    expect(dataset.productsByShelf.values, everyElement(hasLength(100)));
    expect(products, hasLength(5000));
    expect(products.map((product) => product.id).toSet(), hasLength(5000));
    expect(products.map((product) => product.code).toSet(), hasLength(5000));
  });

  test('large preset has 100 shelves and 2000 products on its target shelf', () {
    final dataset = FixtureInventoryDataset.large(seed: 7);

    expect(dataset.shelves, hasLength(100));
    expect(dataset.productsByShelf[dataset.targetShelfId], hasLength(2000));
    expect(dataset.productCount, 5960);
  });

  test('same seed reproduces values while a different seed changes them', () {
    final first = FixtureInventoryDataset.medium(seed: 23);
    final repeated = FixtureInventoryDataset.medium(seed: 23);
    final different = FixtureInventoryDataset.medium(seed: 24);

    final firstProduct = first.productsByShelf[first.targetShelfId]!.first;
    final repeatedProduct = repeated.productsByShelf[repeated.targetShelfId]!.first;
    final differentProduct = different.productsByShelf[different.targetShelfId]!.first;

    expect(repeated.targetShelfId, first.targetShelfId);
    expect(repeatedProduct.id, firstProduct.id);
    expect(repeatedProduct.code, firstProduct.code);
    expect(repeatedProduct.expectedQuantity, firstProduct.expectedQuantity);
    expect(differentProduct.id, isNot(firstProduct.id));
  });

  test('repository can consume a generated dataset without changing the default fixture', () async {
    final dataset = FixtureInventoryDataset.large(seed: 9);
    final repository = FakeInventoryRepository.fromDataset(dataset, delay: Duration.zero);

    expect(await repository.loadShelves(), hasLength(100));
    expect(await repository.loadProducts(dataset.targetShelfId), hasLength(2000));
  });
}
