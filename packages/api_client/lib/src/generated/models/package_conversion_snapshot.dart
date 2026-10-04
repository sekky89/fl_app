// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'package_conversion_snapshot.freezed.dart';
part 'package_conversion_snapshot.g.dart';

@Freezed()
abstract class PackageConversionSnapshot with _$PackageConversionSnapshot {
  const factory PackageConversionSnapshot({
    required String parentProductId,
    required String childProductId,
    required int containedChildAtomsPerParentUnit,
    required int parentQuantityScale,
  }) = _PackageConversionSnapshot;
  
  factory PackageConversionSnapshot.fromJson(Map<String, Object?> json) => _$PackageConversionSnapshotFromJson(json);
}
