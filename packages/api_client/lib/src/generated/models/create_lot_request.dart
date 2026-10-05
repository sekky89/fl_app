// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_lot_request.freezed.dart';
part 'create_lot_request.g.dart';

@Freezed()
abstract class CreateLotRequest with _$CreateLotRequest {
  const factory CreateLotRequest({
    required String productFamilyId,
    required String code,
    required DateTime? expiresOn,
    required bool active,
  }) = _CreateLotRequest;
  
  factory CreateLotRequest.fromJson(Map<String, Object?> json) => _$CreateLotRequestFromJson(json);
}
