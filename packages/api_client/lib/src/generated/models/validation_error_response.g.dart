// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ValidationErrorResponse _$ValidationErrorResponseFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    allowedKeys: const ['errorId', 'code', 'parameters', 'retryable', 'fieldErrors'],
    requiredKeys: const ['errorId', 'code', 'parameters', 'retryable', 'fieldErrors'],
    disallowNullValues: const ['errorId', 'code', 'parameters', 'retryable', 'fieldErrors'],
  );
  return ValidationErrorResponse(
    errorId: json['errorId'] as String,
    code: json['code'] as String,
    parameters: (json['parameters'] as List<dynamic>)
        .map((e) => ErrorParameter.fromJson(e as Map<String, dynamic>))
        .toList(),
    retryable: json['retryable'] as bool,
    fieldErrors: (json['fieldErrors'] as List<dynamic>)
        .map((e) => FieldError.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

Map<String, dynamic> _$ValidationErrorResponseToJson(ValidationErrorResponse instance) => <String, dynamic>{
  'errorId': instance.errorId,
  'code': instance.code,
  'parameters': instance.parameters.map((e) => e.toJson()).toList(),
  'retryable': instance.retryable,
  'fieldErrors': instance.fieldErrors.map((e) => e.toJson()).toList(),
};
