// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_master.freezed.dart';
part 'location_master.g.dart';

/// Initial design for m_locations; attributes and HTTP operations are deferred.
@Freezed()
abstract class LocationMaster with _$LocationMaster {
  const factory LocationMaster({required String? name, required int id, required int? parentLocationId}) =
      _LocationMaster;

  factory LocationMaster.fromJson(Map<String, Object?> json) => _$LocationMasterFromJson(json);
}
