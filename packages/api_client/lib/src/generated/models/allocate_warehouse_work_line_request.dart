// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'allocate_warehouse_work_line_request.freezed.dart';
part 'allocate_warehouse_work_line_request.g.dart';

@Freezed()
abstract class AllocateWarehouseWorkLineRequest with _$AllocateWarehouseWorkLineRequest {
  const factory AllocateWarehouseWorkLineRequest({
    required String clientOperationId,
    required String documentLineId,
    required PositiveDecimal allocatedQuantity,
  }) = _AllocateWarehouseWorkLineRequest;
  
  factory AllocateWarehouseWorkLineRequest.fromJson(Map<String, Object?> json) => _$AllocateWarehouseWorkLineRequestFromJson(json);
}
