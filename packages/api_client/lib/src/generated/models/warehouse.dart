// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'warehouse.freezed.dart';
part 'warehouse.g.dart';

@Freezed()
abstract class Warehouse with _$Warehouse {
  const factory Warehouse({
    required String warehouseId,
    required String operatorSiteId,
    required String code,
    required String name,
    required bool active,
  }) = _Warehouse;
  
  factory Warehouse.fromJson(Map<String, Object?> json) => _$WarehouseFromJson(json);
}
