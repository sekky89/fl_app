// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_warehouse_request.freezed.dart';
part 'create_warehouse_request.g.dart';

@Freezed()
abstract class CreateWarehouseRequest with _$CreateWarehouseRequest {
  const factory CreateWarehouseRequest({
    required String operatorSiteId,
    required String code,
    required String name,
    required bool active,
  }) = _CreateWarehouseRequest;
  
  factory CreateWarehouseRequest.fromJson(Map<String, Object?> json) => _$CreateWarehouseRequestFromJson(json);
}
