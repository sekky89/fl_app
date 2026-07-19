//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/action_item_result.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_execution_result.g.dart';

/// ActionExecutionResult
///
/// Properties:
/// * [operationId]
/// * [clientOperationId]
/// * [state]
/// * [completedAt]
/// * [itemResults]
@BuiltValue()
abstract class ActionExecutionResult implements Built<ActionExecutionResult, ActionExecutionResultBuilder> {
  @BuiltValueField(wireName: r'operationId')
  String get operationId;

  @BuiltValueField(wireName: r'clientOperationId')
  String get clientOperationId;

  @BuiltValueField(wireName: r'state')
  ActionExecutionResultStateEnum get state;
  // enum stateEnum {  completed,  failed,  };

  @BuiltValueField(wireName: r'completedAt')
  DateTime get completedAt;

  @BuiltValueField(wireName: r'itemResults')
  BuiltList<ActionItemResult> get itemResults;

  ActionExecutionResult._();

  factory ActionExecutionResult([void updates(ActionExecutionResultBuilder b)]) = _$ActionExecutionResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionExecutionResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionExecutionResult> get serializer => _$ActionExecutionResultSerializer();
}

class _$ActionExecutionResultSerializer implements PrimitiveSerializer<ActionExecutionResult> {
  @override
  final Iterable<Type> types = const [ActionExecutionResult, _$ActionExecutionResult];

  @override
  final String wireName = r'ActionExecutionResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionExecutionResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'operationId';
    yield serializers.serialize(object.operationId, specifiedType: const FullType(String));
    yield r'clientOperationId';
    yield serializers.serialize(object.clientOperationId, specifiedType: const FullType(String));
    yield r'state';
    yield serializers.serialize(object.state, specifiedType: const FullType(ActionExecutionResultStateEnum));
    yield r'completedAt';
    yield serializers.serialize(object.completedAt, specifiedType: const FullType(DateTime));
    yield r'itemResults';
    yield serializers.serialize(
      object.itemResults,
      specifiedType: const FullType(BuiltList, [FullType(ActionItemResult)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ActionExecutionResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionExecutionResultBuilder result,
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
              serializers.deserialize(value, specifiedType: const FullType(ActionExecutionResultStateEnum))
                  as ActionExecutionResultStateEnum;
          result.state = valueDes;
          break;
        case r'completedAt':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(DateTime)) as DateTime;
          result.completedAt = valueDes;
          break;
        case r'itemResults':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(ActionItemResult)]))
                  as BuiltList<ActionItemResult>;
          result.itemResults.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActionExecutionResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionExecutionResultBuilder();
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

class ActionExecutionResultStateEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'completed')
  static const ActionExecutionResultStateEnum completed = _$actionExecutionResultStateEnum_completed;
  @BuiltValueEnumConst(wireName: r'failed')
  static const ActionExecutionResultStateEnum failed = _$actionExecutionResultStateEnum_failed;

  static Serializer<ActionExecutionResultStateEnum> get serializer => _$actionExecutionResultStateEnumSerializer;

  const ActionExecutionResultStateEnum._(String name) : super(name);

  static BuiltSet<ActionExecutionResultStateEnum> get values => _$actionExecutionResultStateEnumValues;
  static ActionExecutionResultStateEnum valueOf(String name) => _$actionExecutionResultStateEnumValueOf(name);
}
