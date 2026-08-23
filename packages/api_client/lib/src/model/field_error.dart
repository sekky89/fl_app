//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/error_parameter.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'field_error.g.dart';

/// FieldError
///
/// Properties:
/// * [targetItemId] - Item whose action input failed validation; omitted for request-wide fields
/// * [fieldId]
/// * [code]
/// * [parameters]
@BuiltValue()
abstract class FieldError implements Built<FieldError, FieldErrorBuilder> {
  /// Item whose action input failed validation; omitted for request-wide fields
  @BuiltValueField(wireName: r'targetItemId')
  String? get targetItemId;

  @BuiltValueField(wireName: r'fieldId')
  String get fieldId;

  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'parameters')
  BuiltList<ErrorParameter> get parameters;

  FieldError._();

  factory FieldError([void updates(FieldErrorBuilder b)]) = _$FieldError;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FieldErrorBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FieldError> get serializer => _$FieldErrorSerializer();
}

class _$FieldErrorSerializer implements PrimitiveSerializer<FieldError> {
  @override
  final Iterable<Type> types = const [FieldError, _$FieldError];

  @override
  final String wireName = r'FieldError';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FieldError object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.targetItemId != null) {
      yield r'targetItemId';
      yield serializers.serialize(object.targetItemId, specifiedType: const FullType(String));
    }
    yield r'fieldId';
    yield serializers.serialize(object.fieldId, specifiedType: const FullType(String));
    yield r'code';
    yield serializers.serialize(object.code, specifiedType: const FullType(String));
    yield r'parameters';
    yield serializers.serialize(
      object.parameters,
      specifiedType: const FullType(BuiltList, [FullType(ErrorParameter)]),
    );
  }

  @override
  Object serialize(Serializers serializers, FieldError object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FieldErrorBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'targetItemId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(String)) as String?;
          if (valueDes == null) continue;
          result.targetItemId = valueDes;
          break;
        case r'fieldId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.fieldId = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FieldError deserialize(Serializers serializers, Object serialized, {FullType specifiedType = FullType.unspecified}) {
    final result = FieldErrorBuilder();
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
