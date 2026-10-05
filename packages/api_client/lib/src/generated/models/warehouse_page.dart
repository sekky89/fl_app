// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'warehouse.dart';

part 'warehouse_page.freezed.dart';
part 'warehouse_page.g.dart';

@Freezed()
abstract class WarehousePage with _$WarehousePage {
  const factory WarehousePage({
    required List<Warehouse> items,
    required bool hasMore,
    String? nextCursor,
  }) = _WarehousePage;
  
  factory WarehousePage.fromJson(Map<String, Object?> json) => _$WarehousePageFromJson(json);
}
