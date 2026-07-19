//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_accepted.g.dart';

/// ActionAccepted
///
/// Properties:
/// * [operationId]
/// * [clientOperationId]
/// * [state]
/// * [acceptedAt]
@BuiltValue()
abstract class ActionAccepted implements Built<ActionAccepted, ActionAcceptedBuilder> {
  @BuiltValueField(wireName: r'operationId')
  String get operationId;

  @BuiltValueField(wireName: r'clientOperationId')
  String get clientOperationId;

  @BuiltValueField(wireName: r'state')
  ActionAcceptedStateEnum get state;
  // enum stateEnum {  accepted,  processing,  };

  @BuiltValueField(wireName: r'acceptedAt')
  DateTime get acceptedAt;

  ActionAccepted._();

  factory ActionAccepted([void updates(ActionAcceptedBuilder b)]) = _$ActionAccepted;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionAcceptedBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionAccepted> get serializer => _$ActionAcceptedSerializer();
}

class _$ActionAcceptedSerializer implements PrimitiveSerializer<ActionAccepted> {
  @override
  final Iterable<Type> types = const [ActionAccepted, _$ActionAccepted];

  @override
  final String wireName = r'ActionAccepted';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionAccepted object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'operationId';
    yield serializers.serialize(object.operationId, specifiedType: const FullType(String));
    yield r'clientOperationId';
    yield serializers.serialize(object.clientOperationId, specifiedType: const FullType(String));
    yield r'state';
    yield serializers.serialize(object.state, specifiedType: const FullType(ActionAcceptedStateEnum));
    yield r'acceptedAt';
    yield serializers.serialize(object.acceptedAt, specifiedType: const FullType(DateTime));
  }

  @override
  Object serialize(Serializers serializers, ActionAccepted object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionAcceptedBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'operationId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.operationId = valueDes;
          break;
        case r'clientOperationId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.clientOperationId = valueDes;
          break;
        case r'state':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ActionAcceptedStateEnum))
                  as ActionAcceptedStateEnum;
          result.state = valueDes;
          break;
        case r'acceptedAt':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(DateTime)) as DateTime;
          result.acceptedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActionAccepted deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionAcceptedBuilder();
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

class ActionAcceptedStateEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'accepted')
  static const ActionAcceptedStateEnum accepted = _$actionAcceptedStateEnum_accepted;
  @BuiltValueEnumConst(wireName: r'processing')
  static const ActionAcceptedStateEnum processing = _$actionAcceptedStateEnum_processing;

  static Serializer<ActionAcceptedStateEnum> get serializer => _$actionAcceptedStateEnumSerializer;

  const ActionAcceptedStateEnum._(String name) : super(name);

  static BuiltSet<ActionAcceptedStateEnum> get values => _$actionAcceptedStateEnumValues;
  static ActionAcceptedStateEnum valueOf(String name) => _$actionAcceptedStateEnumValueOf(name);
}
