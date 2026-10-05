// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_warehouse_request.freezed.dart';
part 'update_warehouse_request.g.dart';

@Freezed()
abstract class UpdateWarehouseRequest with _$UpdateWarehouseRequest {
  const factory UpdateWarehouseRequest({
    String? operatorSiteId,
    String? code,
    String? name,
    bool? active,
  }) = _UpdateWarehouseRequest;
  
  factory UpdateWarehouseRequest.fromJson(Map<String, Object?> json) => _$UpdateWarehouseRequestFromJson(json);
}
