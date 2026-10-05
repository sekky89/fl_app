// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'create_party_request_roles.dart';

part 'create_party_request.freezed.dart';
part 'create_party_request.g.dart';

@Freezed()
abstract class CreatePartyRequest with _$CreatePartyRequest {
  const factory CreatePartyRequest({
    required String code,
    required String name,
    required List<CreatePartyRequestRoles> roles,
    required bool active,
  }) = _CreatePartyRequest;
  
  factory CreatePartyRequest.fromJson(Map<String, Object?> json) => _$CreatePartyRequestFromJson(json);
}
