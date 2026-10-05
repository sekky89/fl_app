// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_inventory_count_request.freezed.dart';
part 'create_inventory_count_request.g.dart';

@Freezed()
abstract class CreateInventoryCountRequest with _$CreateInventoryCountRequest {
  const factory CreateInventoryCountRequest({
    required String clientOperationId,
    required String warehouseId,
    required String? scopeLocationId,
  }) = _CreateInventoryCountRequest;
  
  factory CreateInventoryCountRequest.fromJson(Map<String, Object?> json) => _$CreateInventoryCountRequestFromJson(json);
}
