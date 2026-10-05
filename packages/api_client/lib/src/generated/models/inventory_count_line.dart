// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'decimal.dart';
import 'nonnegative_decimal.dart';

part 'inventory_count_line.freezed.dart';
part 'inventory_count_line.g.dart';

@Freezed()
abstract class InventoryCountLine with _$InventoryCountLine {
  const factory InventoryCountLine({
    required String countLineId,
    required String ownerPartyId,
    required String productId,
    required String? lotId,
    required String locationId,
    required NonnegativeDecimal countedQuantity,
    required int baselinePostingSequence,
    required Decimal baselineQuantity,
    required int version,
  }) = _InventoryCountLine;
  
  factory InventoryCountLine.fromJson(Map<String, Object?> json) => _$InventoryCountLineFromJson(json);
}
