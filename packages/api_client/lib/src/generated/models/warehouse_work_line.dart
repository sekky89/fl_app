// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'nonnegative_decimal.dart';
import 'positive_decimal.dart';
import 'work_allocation.dart';
import 'work_result.dart';

part 'warehouse_work_line.freezed.dart';
part 'warehouse_work_line.g.dart';

@Freezed()
abstract class WarehouseWorkLine with _$WarehouseWorkLine {
  const factory WarehouseWorkLine({
    required String workLineId,
    required int lineNo,
    required String ownerPartyId,
    required String productId,
    required String? lotId,
    required String? sourceLocationId,
    required String? destinationLocationId,
    required PositiveDecimal plannedQuantity,
    required NonnegativeDecimal confirmedQuantity,
    required List<WorkAllocation> allocations,
    required List<WorkResult> results,
  }) = _WarehouseWorkLine;
  
  factory WarehouseWorkLine.fromJson(Map<String, Object?> json) => _$WarehouseWorkLineFromJson(json);
}
