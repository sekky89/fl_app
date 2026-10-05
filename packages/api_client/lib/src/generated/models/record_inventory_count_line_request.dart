// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'nonnegative_decimal.dart';

part 'record_inventory_count_line_request.freezed.dart';
part 'record_inventory_count_line_request.g.dart';

@Freezed()
abstract class RecordInventoryCountLineRequest with _$RecordInventoryCountLineRequest {
  const factory RecordInventoryCountLineRequest({
    required String clientOperationId,
    required String ownerPartyId,
    required String productId,
    required String? lotId,
    required String locationId,
    required NonnegativeDecimal countedQuantity,
  }) = _RecordInventoryCountLineRequest;
  
  factory RecordInventoryCountLineRequest.fromJson(Map<String, Object?> json) => _$RecordInventoryCountLineRequestFromJson(json);
}
