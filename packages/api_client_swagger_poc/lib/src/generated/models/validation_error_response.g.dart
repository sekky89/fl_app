// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ValidationErrorResponse _$ValidationErrorResponseFromJson(
  Map<String, dynamic> json,
) => _ValidationErrorResponse(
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

Map<String, dynamic> _$ValidationErrorResponseToJson(
  _ValidationErrorResponse instance,
) => <String, dynamic>{
  'errorId': instance.errorId,
  'code': instance.code,
  'parameters': instance.parameters,
  'retryable': instance.retryable,
  'fieldErrors': instance.fieldErrors,
};
