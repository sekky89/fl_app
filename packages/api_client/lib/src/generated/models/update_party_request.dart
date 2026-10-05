// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'update_party_request_roles.dart';

part 'update_party_request.freezed.dart';
part 'update_party_request.g.dart';

@Freezed()
abstract class UpdatePartyRequest with _$UpdatePartyRequest {
  const factory UpdatePartyRequest({
    String? code,
    String? name,
    List<UpdatePartyRequestRoles>? roles,
    bool? active,
  }) = _UpdatePartyRequest;
  
  factory UpdatePartyRequest.fromJson(Map<String, Object?> json) => _$UpdatePartyRequestFromJson(json);
}
