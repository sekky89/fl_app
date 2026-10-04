// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'inventory_count_line.dart';
import 'inventory_count_state.dart';

part 'inventory_count.freezed.dart';
part 'inventory_count.g.dart';

@Freezed()
abstract class InventoryCount with _$InventoryCount {
  const factory InventoryCount({
    required String countId,
    required String warehouseId,
    required String? scopeLocationId,
    required InventoryCountState state,
    required DateTime openedAt,
    required List<InventoryCountLine> lines,
    DateTime? approvedAt,
  }) = _InventoryCount;
  
  factory InventoryCount.fromJson(Map<String, Object?> json) => _$InventoryCountFromJson(json);
}
