// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Code _$CodeFromJson(Map<String, dynamic> json) => _Code(
  id: (json['id'] as num).toInt(),
  codeTypeId: (json['codeTypeId'] as num).toInt(),
  code: json['code'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$CodeToJson(_Code instance) => <String, dynamic>{
  'id': instance.id,
  'codeTypeId': instance.codeTypeId,
  'code': instance.code,
  'name': instance.name,
};
