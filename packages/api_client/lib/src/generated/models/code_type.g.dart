// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'code_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CodeType _$CodeTypeFromJson(Map<String, dynamic> json) => _CodeType(
  id: (json['id'] as num).toInt(),
  code: json['code'] as String,
  name: json['name'] as String,
  parentCodeTypeId: (json['parentCodeTypeId'] as num?)?.toInt(),
);

Map<String, dynamic> _$CodeTypeToJson(_CodeType instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'parentCodeTypeId': instance.parentCodeTypeId,
};
