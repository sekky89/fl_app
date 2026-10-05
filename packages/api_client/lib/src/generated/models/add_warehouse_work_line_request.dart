// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'add_warehouse_work_line_request.freezed.dart';
part 'add_warehouse_work_line_request.g.dart';

@Freezed()
abstract class AddWarehouseWorkLineRequest with _$AddWarehouseWorkLineRequest {
  const factory AddWarehouseWorkLineRequest({
    required String clientOperationId,
    required int lineNo,
    required String ownerPartyId,
    required String productId,
    required String? lotId,
    required String? sourceLocationId,
    required String? destinationLocationId,
    required PositiveDecimal plannedQuantity,
  }) = _AddWarehouseWorkLineRequest;
  
  factory AddWarehouseWorkLineRequest.fromJson(Map<String, Object?> json) => _$AddWarehouseWorkLineRequestFromJson(json);
}
