// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'location.dart';

part 'location_page.freezed.dart';
part 'location_page.g.dart';

@Freezed()
abstract class LocationPage with _$LocationPage {
  const factory LocationPage({
    required List<Location> items,
    required bool hasMore,
    String? nextCursor,
  }) = _LocationPage;
  
  factory LocationPage.fromJson(Map<String, Object?> json) => _$LocationPageFromJson(json);
}
