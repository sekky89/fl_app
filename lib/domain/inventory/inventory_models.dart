import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_models.freezed.dart';

@freezed
abstract class InventoryShelf with _$InventoryShelf {
  const InventoryShelf._();

  const factory InventoryShelf({
    required String id,
    required String version,
    required String name,
    required int locationCount,
  }) = _InventoryShelf;

  String get expectedVersion => version;
}

@freezed
abstract class InventoryProduct with _$InventoryProduct {
  const InventoryProduct._();

  const factory InventoryProduct({
    required String id,
    required String version,
    required String code,
    required String name,
    required int expectedQuantity,
    required String unit,
  }) = _InventoryProduct;

  String get expectedVersion => version;
}

@freezed
abstract class InventoryScanResult with _$InventoryScanResult {
  const factory InventoryScanResult({required String eventId, required String productCode}) = _InventoryScanResult;
}

@freezed
abstract class InventoryCountLine with _$InventoryCountLine {
  const InventoryCountLine._();

  const factory InventoryCountLine({required InventoryProduct product, int? countedQuantity}) = _InventoryCountLine;

  InventoryCountLine withCountedQuantity(int? countedQuantity) =>
      InventoryCountLine(product: product, countedQuantity: countedQuantity);
}

@freezed
abstract class InventorySubmissionLine with _$InventorySubmissionLine {
  const factory InventorySubmissionLine({
    required String productId,
    required String expectedVersion,
    required int quantity,
  }) = _InventorySubmissionLine;
}

@freezed
abstract class InventorySubmissionRequest with _$InventorySubmissionRequest {
  InventorySubmissionRequest._({required List<InventorySubmissionLine> lines}) : lines = List.unmodifiable(lines);

  factory InventorySubmissionRequest({
    required String operationId,
    required String shelfId,
    required List<InventorySubmissionLine> lines,
  }) = _InventorySubmissionRequest;

  @override
  final List<InventorySubmissionLine> lines;
}

@freezed
abstract class InventorySubmissionReceipt with _$InventorySubmissionReceipt {
  const factory InventorySubmissionReceipt({required String submissionId}) = _InventorySubmissionReceipt;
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
