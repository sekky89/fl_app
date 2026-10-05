// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_site_request.freezed.dart';
part 'create_site_request.g.dart';

@Freezed()
abstract class CreateSiteRequest with _$CreateSiteRequest {
  const factory CreateSiteRequest({
    required String partyId,
    required String code,
    required String name,
    required bool active,
  }) = _CreateSiteRequest;
  
  factory CreateSiteRequest.fromJson(Map<String, Object?> json) => _$CreateSiteRequestFromJson(json);
}
