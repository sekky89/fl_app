// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'positive_decimal.dart';

part 'package_content.freezed.dart';
part 'package_content.g.dart';

@Freezed()
abstract class PackageContent with _$PackageContent {
  const factory PackageContent({
    required String parentProductId,
    required String childProductId,
    required PositiveDecimal quantity,
  }) = _PackageContent;
  
  factory PackageContent.fromJson(Map<String, Object?> json) => _$PackageContentFromJson(json);
}
