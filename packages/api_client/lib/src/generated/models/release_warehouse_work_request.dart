// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'release_warehouse_work_request.freezed.dart';
part 'release_warehouse_work_request.g.dart';

@Freezed()
abstract class ReleaseWarehouseWorkRequest with _$ReleaseWarehouseWorkRequest {
  const factory ReleaseWarehouseWorkRequest({
    required String clientOperationId,
  }) = _ReleaseWarehouseWorkRequest;
  
  factory ReleaseWarehouseWorkRequest.fromJson(Map<String, Object?> json) => _$ReleaseWarehouseWorkRequestFromJson(json);
}
