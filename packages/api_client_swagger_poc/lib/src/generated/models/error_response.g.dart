// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) =>
    _ErrorResponse(
      errorId: json['errorId'] as String,
      code: json['code'] as String,
      parameters: (json['parameters'] as List<dynamic>)
          .map((e) => ErrorParameter.fromJson(e as Map<String, dynamic>))
          .toList(),
      retryable: json['retryable'] as bool,
    );

Map<String, dynamic> _$ErrorResponseToJson(_ErrorResponse instance) =>
    <String, dynamic>{
      'errorId': instance.errorId,
      'code': instance.code,
      'parameters': instance.parameters,
      'retryable': instance.retryable,
    };
