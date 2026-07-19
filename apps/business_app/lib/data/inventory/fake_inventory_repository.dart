import 'dart:collection';

import 'package:fl_app/data/inventory/fixture_inventory_dataset.dart';
import 'package:fl_app/data/inventory/inventory_repository.dart';
import 'package:fl_app/domain/inventory/inventory_models.dart';

final class FakeInventoryRepository implements InventoryRepository {
  FakeInventoryRepository({
    this.delay = const Duration(milliseconds: 250),
    this.shelves = fixtureInventoryShelves,
    this.productsByShelf = fixtureInventoryProductsByShelf,
  });

  FakeInventoryRepository.fromDataset(FixtureInventoryDataset dataset, {this.delay = const Duration(milliseconds: 250)})
    : shelves = dataset.shelves,
      productsByShelf = dataset.productsByShelf;

  final Duration delay;
  final List<InventoryShelf> shelves;
  final Map<String, List<InventoryProduct>> productsByShelf;
  final List<InventorySubmissionRequest> _submittedRequests = [];

  List<InventorySubmissionRequest> get submittedRequests => UnmodifiableListView(_submittedRequests);

  @override
  Future<List<InventoryShelf>> loadShelves() async {
    await Future<void>.delayed(delay);
    return List.unmodifiable(shelves);
  }

  @override
  Future<List<InventoryProduct>> loadProducts(String shelfId) async {
    await Future<void>.delayed(delay);
    return List.unmodifiable(productsByShelf[shelfId] ?? const []);
  }

  @override
  Future<InventorySubmissionReceipt> submit(InventorySubmissionRequest request) async {
    await Future<void>.delayed(delay);
    _submittedRequests.add(request);
    return InventorySubmissionReceipt(submissionId: 'fixture-${_submittedRequests.length}');
  }
}

const fixtureInventoryShelves = [
  InventoryShelf(id: 'shelf-a-01', name: 'A-01', locationCount: 2),
  InventoryShelf(id: 'shelf-b-01', name: 'B-01', locationCount: 2),
];

const fixtureInventoryProductsByShelf = <String, List<InventoryProduct>>{
  'shelf-a-01': [
    InventoryProduct(id: 'product-001', code: '490000000001', name: '商品 001', expectedQuantity: 24, unit: '個'),
    InventoryProduct(id: 'product-002', code: '490000000002', name: '商品 002', expectedQuantity: 8, unit: '個'),
  ],
  'shelf-b-01': [
    InventoryProduct(id: 'product-003', code: '490000000003', name: '商品 003', expectedQuantity: 12, unit: '箱'),
    InventoryProduct(id: 'product-004', code: '490000000004', name: '商品 004', expectedQuantity: 6, unit: '箱'),
  ],
};

const fixtureInventoryScans = [
  InventoryScanResult(eventId: 'scan-001', productCode: '490000000001'),
  InventoryScanResult(eventId: 'scan-002', productCode: '490000000002'),
];
