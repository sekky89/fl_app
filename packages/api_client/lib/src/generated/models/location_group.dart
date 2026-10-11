// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_group.freezed.dart';
part 'location_group.g.dart';

/// Initial design for m_location_groups; attributes and HTTP operations are deferred.
@Freezed()
abstract class LocationGroup with _$LocationGroup {
  const factory LocationGroup({required int id}) = _LocationGroup;

  factory LocationGroup.fromJson(Map<String, Object?> json) => _$LocationGroupFromJson(json);
}
