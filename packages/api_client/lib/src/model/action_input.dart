//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/action_input_value.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_input.g.dart';

/// ActionInput
///
/// Properties:
/// * [fieldId]
/// * [value]
@BuiltValue()
abstract class ActionInput implements Built<ActionInput, ActionInputBuilder> {
  @BuiltValueField(wireName: r'fieldId')
  String get fieldId;

  @BuiltValueField(wireName: r'value')
  ActionInputValue get value;

  ActionInput._();

  factory ActionInput([void updates(ActionInputBuilder b)]) = _$ActionInput;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionInputBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionInput> get serializer => _$ActionInputSerializer();
}

class _$ActionInputSerializer implements PrimitiveSerializer<ActionInput> {
  @override
  final Iterable<Type> types = const [ActionInput, _$ActionInput];

  @override
  final String wireName = r'ActionInput';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionInput object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fieldId';
    yield serializers.serialize(object.fieldId, specifiedType: const FullType(String));
    yield r'value';
    yield serializers.serialize(object.value, specifiedType: const FullType(ActionInputValue));
  }

  @override
  Object serialize(Serializers serializers, ActionInput object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionInputBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'fieldId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.fieldId = valueDes;
          break;
        case r'value':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ActionInputValue)) as ActionInputValue;
          result.value.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActionInput deserialize(Serializers serializers, Object serialized, {FullType specifiedType = FullType.unspecified}) {
    final result = ActionInputBuilder();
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
