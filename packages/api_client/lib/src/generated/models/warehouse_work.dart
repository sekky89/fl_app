// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'warehouse_work_line.dart';
import 'warehouse_work_status.dart';
import 'warehouse_work_type.dart';

part 'warehouse_work.freezed.dart';
part 'warehouse_work.g.dart';

@Freezed()
abstract class WarehouseWork with _$WarehouseWork {
  const factory WarehouseWork({
    required String workId,
    required WarehouseWorkType type,
    required WarehouseWorkStatus status,
    required List<WarehouseWorkLine> lines,
  }) = _WarehouseWork;
  
  factory WarehouseWork.fromJson(Map<String, Object?> json) => _$WarehouseWorkFromJson(json);
}
