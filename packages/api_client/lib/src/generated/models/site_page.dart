// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'site.dart';

part 'site_page.freezed.dart';
part 'site_page.g.dart';

@Freezed()
abstract class SitePage with _$SitePage {
  const factory SitePage({
    required List<Site> items,
    required bool hasMore,
    String? nextCursor,
  }) = _SitePage;
  
  factory SitePage.fromJson(Map<String, Object?> json) => _$SitePageFromJson(json);
}
