// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_lot_request.freezed.dart';
part 'update_lot_request.g.dart';

@Freezed()
abstract class UpdateLotRequest with _$UpdateLotRequest {
  const factory UpdateLotRequest({
    String? productFamilyId,
    String? code,
    DateTime? expiresOn,
    bool? active,
  }) = _UpdateLotRequest;
  
  factory UpdateLotRequest.fromJson(Map<String, Object?> json) => _$UpdateLotRequestFromJson(json);
}
