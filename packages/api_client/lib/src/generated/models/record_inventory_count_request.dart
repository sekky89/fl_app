// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'record_inventory_count_request.freezed.dart';
part 'record_inventory_count_request.g.dart';

@Freezed()
abstract class RecordInventoryCountRequest with _$RecordInventoryCountRequest {
  const factory RecordInventoryCountRequest({required int expectedVersion, required int quantity}) =
      _RecordInventoryCountRequest;

  factory RecordInventoryCountRequest.fromJson(Map<String, Object?> json) =>
      _$RecordInventoryCountRequestFromJson(json);
}
