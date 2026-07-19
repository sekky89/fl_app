//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/error_parameter.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'error_response.g.dart';

/// ErrorResponse
///
/// Properties:
/// * [errorId]
/// * [code]
/// * [parameters]
/// * [retryable]
@BuiltValue()
abstract class ErrorResponse implements Built<ErrorResponse, ErrorResponseBuilder> {
  @BuiltValueField(wireName: r'errorId')
  String get errorId;

  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'parameters')
  BuiltList<ErrorParameter> get parameters;

  @BuiltValueField(wireName: r'retryable')
  bool get retryable;

  ErrorResponse._();

  factory ErrorResponse([void updates(ErrorResponseBuilder b)]) = _$ErrorResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ErrorResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ErrorResponse> get serializer => _$ErrorResponseSerializer();
}

class _$ErrorResponseSerializer implements PrimitiveSerializer<ErrorResponse> {
  @override
  final Iterable<Type> types = const [ErrorResponse, _$ErrorResponse];

  @override
  final String wireName = r'ErrorResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ErrorResponse object, {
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
  }

  @override
  Object serialize(Serializers serializers, ErrorResponse object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ErrorResponseBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ErrorResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ErrorResponseBuilder();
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
