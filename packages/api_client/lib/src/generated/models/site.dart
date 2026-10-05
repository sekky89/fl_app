// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'site.freezed.dart';
part 'site.g.dart';

@Freezed()
abstract class Site with _$Site {
  const factory Site({
    required String siteId,
    required String partyId,
    required String code,
    required String name,
    required bool active,
  }) = _Site;
  
  factory Site.fromJson(Map<String, Object?> json) => _$SiteFromJson(json);
}
