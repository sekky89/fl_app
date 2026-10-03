import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_models.freezed.dart';

/// Versioned shelf available for inventory counting.
@freezed
abstract class InventoryShelf with _$InventoryShelf {
  /// Creates a shelf with its server version and display metadata.
  const factory InventoryShelf({
    required String id,
    required String version,
    required String name,
    required int locationCount,
  }) = _InventoryShelf;
  const InventoryShelf._();

  /// Version submitted to detect a concurrent server-side update.
  String get expectedVersion => version;
}

/// Versioned product with its expected count and measurement unit.
@freezed
abstract class InventoryProduct with _$InventoryProduct {
  /// Creates a product with its version, scan code, and expected quantity.
  const factory InventoryProduct({
    required String id,
    required String version,
    required String code,
    required String name,
    required int expectedQuantity,
    required String unit,
  }) = _InventoryProduct;
  const InventoryProduct._();

  /// Version submitted to detect a concurrent server-side update.
  String get expectedVersion => version;
}

/// Accepted recognition event identifying one product code.
@freezed
abstract class InventoryScanResult with _$InventoryScanResult {
  /// Creates an accepted scan preserving its event identity and product code.
  const factory InventoryScanResult({required String eventId, required String productCode}) = _InventoryScanResult;
}

/// Product and its optional count while the inventory flow is being edited.
@freezed
abstract class InventoryCountLine with _$InventoryCountLine {
  /// Creates an editable count line; null means the count is still missing.
  const factory InventoryCountLine({required InventoryProduct product, int? countedQuantity}) = _InventoryCountLine;
  const InventoryCountLine._();

  /// Returns a new line with the supplied count, preserving its product.
  InventoryCountLine withCountedQuantity(int? countedQuantity) =>
      InventoryCountLine(product: product, countedQuantity: countedQuantity);
}

/// One product update with its optimistic concurrency version.
@freezed
abstract class InventorySubmissionLine with _$InventorySubmissionLine {
  /// Creates one version-checked product quantity update.
  const factory InventorySubmissionLine({
    required String productId,
    required String expectedVersion,
    required int quantity,
  }) = _InventorySubmissionLine;
}

/// Immutable count update preserving one logical operation identity.
@freezed
abstract class InventorySubmissionRequest with _$InventorySubmissionRequest {
  /// Captures one operation and an unmodifiable copy of its product updates.
  factory InventorySubmissionRequest({
    required String operationId,
    required String shelfId,
    required List<InventorySubmissionLine> lines,
  }) = _InventorySubmissionRequest;
  InventorySubmissionRequest._({required List<InventorySubmissionLine> lines}) : lines = List.unmodifiable(lines);

  /// Unmodifiable product updates captured for this submission.
  final List<InventorySubmissionLine> lines;
}

/// Server confirmation identifying the completed submission.
@freezed
abstract class InventorySubmissionReceipt with _$InventorySubmissionReceipt {
  /// Creates a receipt for a server-confirmed submission.
  const factory InventorySubmissionReceipt({required String submissionId}) = _InventorySubmissionReceipt;
}

/// Client-side reasons an inventory count cannot be submitted.
enum InventoryValidationIssue {
  /// No shelf has been selected for the count.
  shelfNotSelected,

  /// The selected count contains no products.
  noProducts,

  /// At least one product has no recorded count.
  quantityRequired,

  /// At least one recorded count is negative.
  quantityNegative,
}

/// Returns all missing or invalid inputs that block count submission.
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
