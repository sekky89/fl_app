// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'warehouse_work.dart';

part 'warehouse_work_page.freezed.dart';
part 'warehouse_work_page.g.dart';

@Freezed()
abstract class WarehouseWorkPage with _$WarehouseWorkPage {
  const factory WarehouseWorkPage({
    required List<WarehouseWork> items,
    required bool hasMore,
    String? nextCursor,
  }) = _WarehouseWorkPage;
  
  factory WarehouseWorkPage.fromJson(Map<String, Object?> json) => _$WarehouseWorkPageFromJson(json);
}
