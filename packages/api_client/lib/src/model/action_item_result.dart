//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_item_result.g.dart';

/// ActionItemResult
///
/// Properties:
/// * [itemId]
/// * [state]
/// * [newVersion]
/// * [errorCode]
@BuiltValue()
abstract class ActionItemResult implements Built<ActionItemResult, ActionItemResultBuilder> {
  @BuiltValueField(wireName: r'itemId')
  String get itemId;

  @BuiltValueField(wireName: r'state')
  ActionItemResultStateEnum get state;
  // enum stateEnum {  completed,  failed,  };

  @BuiltValueField(wireName: r'newVersion')
  String? get newVersion;

  @BuiltValueField(wireName: r'errorCode')
  String? get errorCode;

  ActionItemResult._();

  factory ActionItemResult([void updates(ActionItemResultBuilder b)]) = _$ActionItemResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionItemResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionItemResult> get serializer => _$ActionItemResultSerializer();
}

class _$ActionItemResultSerializer implements PrimitiveSerializer<ActionItemResult> {
  @override
  final Iterable<Type> types = const [ActionItemResult, _$ActionItemResult];

  @override
  final String wireName = r'ActionItemResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionItemResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'itemId';
    yield serializers.serialize(object.itemId, specifiedType: const FullType(String));
    yield r'state';
    yield serializers.serialize(object.state, specifiedType: const FullType(ActionItemResultStateEnum));
    if (object.newVersion != null) {
      yield r'newVersion';
      yield serializers.serialize(object.newVersion, specifiedType: const FullType.nullable(String));
    }
    if (object.errorCode != null) {
      yield r'errorCode';
      yield serializers.serialize(object.errorCode, specifiedType: const FullType.nullable(String));
    }
  }

  @override
  Object serialize(Serializers serializers, ActionItemResult object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionItemResultBuilder result,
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
        case r'state':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ActionItemResultStateEnum))
                  as ActionItemResultStateEnum;
          result.state = valueDes;
          break;
        case r'newVersion':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(String)) as String?;
          if (valueDes == null) continue;
          result.newVersion = valueDes;
          break;
        case r'errorCode':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(String)) as String?;
          if (valueDes == null) continue;
          result.errorCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActionItemResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionItemResultBuilder();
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

class ActionItemResultStateEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'completed')
  static const ActionItemResultStateEnum completed = _$actionItemResultStateEnum_completed;
  @BuiltValueEnumConst(wireName: r'failed')
  static const ActionItemResultStateEnum failed = _$actionItemResultStateEnum_failed;

  static Serializer<ActionItemResultStateEnum> get serializer => _$actionItemResultStateEnumSerializer;

  const ActionItemResultStateEnum._(String name) : super(name);

  static BuiltSet<ActionItemResultStateEnum> get values => _$actionItemResultStateEnumValues;
  static ActionItemResultStateEnum valueOf(String name) => _$actionItemResultStateEnumValueOf(name);
}
