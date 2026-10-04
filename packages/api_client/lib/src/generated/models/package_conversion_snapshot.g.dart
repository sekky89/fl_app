// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_conversion_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PackageConversionSnapshot _$PackageConversionSnapshotFromJson(
  Map<String, dynamic> json,
) => _PackageConversionSnapshot(
  parentProductId: json['parentProductId'] as String,
  childProductId: json['childProductId'] as String,
  containedChildAtomsPerParentUnit:
      (json['containedChildAtomsPerParentUnit'] as num).toInt(),
  parentQuantityScale: (json['parentQuantityScale'] as num).toInt(),
);

Map<String, dynamic> _$PackageConversionSnapshotToJson(
  _PackageConversionSnapshot instance,
) => <String, dynamic>{
  'parentProductId': instance.parentProductId,
  'childProductId': instance.childProductId,
  'containedChildAtomsPerParentUnit': instance.containedChildAtomsPerParentUnit,
  'parentQuantityScale': instance.parentQuantityScale,
};
