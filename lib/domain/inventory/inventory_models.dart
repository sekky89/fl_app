import 'dart:collection';

final class InventoryShelf {
  const InventoryShelf({required this.id, required this.version, required this.name, required this.locationCount});

  final String id;
  final String version;
  String get expectedVersion => version;
  final String name;
  final int locationCount;
}

final class InventoryProduct {
  const InventoryProduct({
    required this.id,
    required this.version,
    required this.code,
    required this.name,
    required this.expectedQuantity,
    required this.unit,
  });

  final String id;
  final String version;
  String get expectedVersion => version;
  final String code;
  final String name;
  final int expectedQuantity;
  final String unit;
}

final class InventoryScanResult {
  const InventoryScanResult({required this.eventId, required this.productCode});

  final String eventId;
  final String productCode;
}

final class InventoryCountLine {
  const InventoryCountLine({required this.product, this.countedQuantity});

  final InventoryProduct product;
  final int? countedQuantity;

  InventoryCountLine withCountedQuantity(int? countedQuantity) =>
      InventoryCountLine(product: product, countedQuantity: countedQuantity);
}

final class InventorySubmissionLine {
  const InventorySubmissionLine({required this.productId, required this.expectedVersion, required this.quantity});

  final String productId;
  final String expectedVersion;
  final int quantity;
}

final class InventorySubmissionRequest {
  InventorySubmissionRequest({
    required this.operationId,
    required this.shelfId,
    required List<InventorySubmissionLine> lines,
  }) : lines = UnmodifiableListView(List.of(lines));

  final String operationId;
  final String shelfId;
  final List<InventorySubmissionLine> lines;
}

final class InventorySubmissionReceipt {
  const InventorySubmissionReceipt({required this.submissionId});

  final String submissionId;
}

enum InventoryValidationIssue { shelfNotSelected, noProducts, quantityRequired, quantityNegative }

List<InventoryValidationIssue> validateInventoryCount({
  required InventoryShelf? shelf,
  required List<InventoryCountLine> lines,
}) {
  final issues = <InventoryValidationIssue>[];
  if (shelf == null) issues.add(InventoryValidationIssue.shelfNotSelected);
  if (lines.isEmpty) issues.add(InventoryValidationIssue.noProducts);
  if (lines.any((line) => line.countedQuantity == null)) {
    issues.add(InventoryValidationIssue.quantityRequired);
  }
  if (lines.any((line) => (line.countedQuantity ?? 0) < 0)) {
    issues.add(InventoryValidationIssue.quantityNegative);
  }
  return List.unmodifiable(issues);
}
