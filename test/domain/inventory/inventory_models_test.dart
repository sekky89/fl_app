import 'package:fl_app/domain/inventory/inventory_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const shelf = InventoryShelf(id: 'shelf', version: 'v1', name: 'Shelf', locationCount: 1);
  const product = InventoryProduct(
    id: 'product',
    version: 'v1',
    code: 'code',
    name: 'Product',
    expectedQuantity: 2,
    unit: 'piece',
  );

  test('validation reports missing and invalid count values', () {
    expect(
      validateInventoryCount(shelf: null, lines: const []),
      containsAll([InventoryValidationIssue.shelfNotSelected, InventoryValidationIssue.noProducts]),
    );
    expect(
      validateInventoryCount(
        shelf: shelf,
        lines: const [InventoryCountLine(product: product)],
      ),
      [InventoryValidationIssue.quantityRequired],
    );
    expect(
      validateInventoryCount(
        shelf: shelf,
        lines: const [InventoryCountLine(product: product, countedQuantity: -1)],
      ),
      [InventoryValidationIssue.quantityNegative],
    );
  });

  test('submission request owns an immutable line snapshot', () {
    final source = [const InventorySubmissionLine(productId: 'product', expectedVersion: 'v1', quantity: 1)];
    final request = InventorySubmissionRequest(operationId: 'operation', shelfId: 'shelf', lines: source);

    source.add(const InventorySubmissionLine(productId: 'other', expectedVersion: 'v2', quantity: 2));

    expect(request.lines, hasLength(1));
    expect(() => request.lines.add(source.last), throwsUnsupportedError);
  });

  test('repository data carriers use value equality and copyWith', () {
    expect(
      product,
      const InventoryProduct(
        id: 'product',
        version: 'v1',
        code: 'code',
        name: 'Product',
        expectedQuantity: 2,
        unit: 'piece',
      ),
    );
    expect(product.copyWith(expectedQuantity: 3).expectedQuantity, 3);
    expect(product.copyWith(expectedQuantity: 3).expectedVersion, 'v1');
  });
}
