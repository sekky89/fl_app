// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'confirm_warehouse_work_line_request.freezed.dart';
part 'confirm_warehouse_work_line_request.g.dart';

@Freezed()
abstract class ConfirmWarehouseWorkLineRequest with _$ConfirmWarehouseWorkLineRequest {
  const factory ConfirmWarehouseWorkLineRequest({
    required String clientOperationId,
    required PositiveDecimal quantity,
  }) = _ConfirmWarehouseWorkLineRequest;
  
  factory ConfirmWarehouseWorkLineRequest.fromJson(Map<String, Object?> json) => _$ConfirmWarehouseWorkLineRequestFromJson(json);
}
