// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package_content.dart';

part 'package_content_page.freezed.dart';
part 'package_content_page.g.dart';

@Freezed()
abstract class PackageContentPage with _$PackageContentPage {
  const factory PackageContentPage({
    required List<PackageContent> items,
    required bool hasMore,
    String? nextCursor,
  }) = _PackageContentPage;
  
  factory PackageContentPage.fromJson(Map<String, Object?> json) => _$PackageContentPageFromJson(json);
}
