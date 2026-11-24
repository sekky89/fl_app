// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['errorId', 'code', 'parameters', 'retryable'],
    requiredKeys: const ['errorId', 'code', 'parameters', 'retryable'],
    disallowNullValues: const ['errorId', 'code', 'parameters', 'retryable'],
  );
  return ErrorResponse(
    errorId: json['errorId'] as String,
    code: json['code'] as String,
    parameters: (json['parameters'] as List<dynamic>)
        .map((e) => ErrorParameter.fromJson(e as Map<String, dynamic>))
        .toList(),
    retryable: json['retryable'] as bool,
  );
}

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) => <String, dynamic>{
  'errorId': instance.errorId,
  'code': instance.code,
  'parameters': instance.parameters.map((e) => e.toJson()).toList(),
  'retryable': instance.retryable,
};
