// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'approve_inventory_count_request.freezed.dart';
part 'approve_inventory_count_request.g.dart';

@Freezed()
abstract class ApproveInventoryCountRequest with _$ApproveInventoryCountRequest {
  const factory ApproveInventoryCountRequest({
    required String clientOperationId,
  }) = _ApproveInventoryCountRequest;
  
  factory ApproveInventoryCountRequest.fromJson(Map<String, Object?> json) => _$ApproveInventoryCountRequestFromJson(json);
}
