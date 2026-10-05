// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_site_request.freezed.dart';
part 'update_site_request.g.dart';

@Freezed()
abstract class UpdateSiteRequest with _$UpdateSiteRequest {
  const factory UpdateSiteRequest({
    String? partyId,
    String? code,
    String? name,
    bool? active,
  }) = _UpdateSiteRequest;
  
  factory UpdateSiteRequest.fromJson(Map<String, Object?> json) => _$UpdateSiteRequestFromJson(json);
}
