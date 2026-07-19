//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/field_error.dart';
import 'package:api_client/src/model/error_parameter.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'validation_error_response.g.dart';

/// ValidationErrorResponse
///
/// Properties:
/// * [errorId]
/// * [code]
/// * [parameters]
/// * [retryable]
/// * [fieldErrors]
@BuiltValue()
abstract class ValidationErrorResponse implements Built<ValidationErrorResponse, ValidationErrorResponseBuilder> {
  @BuiltValueField(wireName: r'errorId')
  String get errorId;

  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'parameters')
  BuiltList<ErrorParameter> get parameters;

  @BuiltValueField(wireName: r'retryable')
  bool get retryable;

  @BuiltValueField(wireName: r'fieldErrors')
  BuiltList<FieldError> get fieldErrors;

  ValidationErrorResponse._();

  factory ValidationErrorResponse([void updates(ValidationErrorResponseBuilder b)]) = _$ValidationErrorResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ValidationErrorResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ValidationErrorResponse> get serializer => _$ValidationErrorResponseSerializer();
}

class _$ValidationErrorResponseSerializer implements PrimitiveSerializer<ValidationErrorResponse> {
  @override
  final Iterable<Type> types = const [ValidationErrorResponse, _$ValidationErrorResponse];

  @override
  final String wireName = r'ValidationErrorResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ValidationErrorResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'errorId';
    yield serializers.serialize(object.errorId, specifiedType: const FullType(String));
    yield r'code';
    yield serializers.serialize(object.code, specifiedType: const FullType(String));
    yield r'parameters';
    yield serializers.serialize(
      object.parameters,
      specifiedType: const FullType(BuiltList, [FullType(ErrorParameter)]),
    );
    yield r'retryable';
    yield serializers.serialize(object.retryable, specifiedType: const FullType(bool));
    yield r'fieldErrors';
    yield serializers.serialize(object.fieldErrors, specifiedType: const FullType(BuiltList, [FullType(FieldError)]));
  }

  @override
  Object serialize(
    Serializers serializers,
    ValidationErrorResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ValidationErrorResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'errorId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.errorId = valueDes;
          break;
        case r'code':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.code = valueDes;
          break;
        case r'parameters':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(ErrorParameter)]))
                  as BuiltList<ErrorParameter>;
          result.parameters.replace(valueDes);
          break;
        case r'retryable':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(bool)) as bool;
          result.retryable = valueDes;
          break;
        case r'fieldErrors':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(FieldError)]))
                  as BuiltList<FieldError>;
          result.fieldErrors.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ValidationErrorResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ValidationErrorResponseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}
