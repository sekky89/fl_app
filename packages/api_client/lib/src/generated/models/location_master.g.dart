// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_master.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocationMaster _$LocationMasterFromJson(Map<String, dynamic> json) => _LocationMaster(
  name: json['name'] as String?,
  id: (json['id'] as num).toInt(),
  parentLocationId: (json['parentLocationId'] as num?)?.toInt(),
);

Map<String, dynamic> _$LocationMasterToJson(_LocationMaster instance) => <String, dynamic>{
  'name': instance.name,
  'id': instance.id,
  'parentLocationId': instance.parentLocationId,
};
