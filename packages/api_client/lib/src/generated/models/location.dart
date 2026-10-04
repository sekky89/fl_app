// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'location_kind.dart';

part 'location.freezed.dart';
part 'location.g.dart';

@Freezed()
abstract class Location with _$Location {
  const factory Location({
    required String locationId,
    required String warehouseId,
    required String? parentLocationId,
    required String code,
    required String name,
    required LocationKind kind,
    required bool active,
  }) = _Location;
  
  factory Location.fromJson(Map<String, Object?> json) => _$LocationFromJson(json);
}
