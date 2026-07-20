//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/action_input.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_target.g.dart';

/// ActionTarget
///
/// Properties:
/// * [itemId]
/// * [expectedVersion]
/// * [inputs]
@BuiltValue()
abstract class ActionTarget implements Built<ActionTarget, ActionTargetBuilder> {
  @BuiltValueField(wireName: r'itemId')
  String get itemId;

  @BuiltValueField(wireName: r'expectedVersion')
  String get expectedVersion;

  @BuiltValueField(wireName: r'inputs')
  BuiltList<ActionInput> get inputs;

  ActionTarget._();

  factory ActionTarget([void updates(ActionTargetBuilder b)]) = _$ActionTarget;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionTargetBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionTarget> get serializer => _$ActionTargetSerializer();
}

class _$ActionTargetSerializer implements PrimitiveSerializer<ActionTarget> {
  @override
  final Iterable<Type> types = const [ActionTarget, _$ActionTarget];

  @override
  final String wireName = r'ActionTarget';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionTarget object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'itemId';
    yield serializers.serialize(object.itemId, specifiedType: const FullType(String));
    yield r'expectedVersion';
    yield serializers.serialize(object.expectedVersion, specifiedType: const FullType(String));
    yield r'inputs';
    yield serializers.serialize(object.inputs, specifiedType: const FullType(BuiltList, [FullType(ActionInput)]));
  }

  @override
  Object serialize(Serializers serializers, ActionTarget object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionTargetBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'itemId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.itemId = valueDes;
          break;
        case r'expectedVersion':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.expectedVersion = valueDes;
          break;
        case r'inputs':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(ActionInput)]))
                  as BuiltList<ActionInput>;
          result.inputs.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActionTarget deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionTargetBuilder();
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
