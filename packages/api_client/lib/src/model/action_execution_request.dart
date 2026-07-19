//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/action_input.dart';
import 'package:api_client/src/model/action_target.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_execution_request.g.dart';

/// ActionExecutionRequest
///
/// Properties:
/// * [clientOperationId]
/// * [step1ItemId]
/// * [targets]
/// * [inputs]
@BuiltValue()
abstract class ActionExecutionRequest implements Built<ActionExecutionRequest, ActionExecutionRequestBuilder> {
  @BuiltValueField(wireName: r'clientOperationId')
  String get clientOperationId;

  @BuiltValueField(wireName: r'step1ItemId')
  String get step1ItemId;

  @BuiltValueField(wireName: r'targets')
  BuiltList<ActionTarget> get targets;

  @BuiltValueField(wireName: r'inputs')
  BuiltList<ActionInput> get inputs;

  ActionExecutionRequest._();

  factory ActionExecutionRequest([void updates(ActionExecutionRequestBuilder b)]) = _$ActionExecutionRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionExecutionRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionExecutionRequest> get serializer => _$ActionExecutionRequestSerializer();
}

class _$ActionExecutionRequestSerializer implements PrimitiveSerializer<ActionExecutionRequest> {
  @override
  final Iterable<Type> types = const [ActionExecutionRequest, _$ActionExecutionRequest];

  @override
  final String wireName = r'ActionExecutionRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionExecutionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'clientOperationId';
    yield serializers.serialize(object.clientOperationId, specifiedType: const FullType(String));
    yield r'step1ItemId';
    yield serializers.serialize(object.step1ItemId, specifiedType: const FullType(String));
    yield r'targets';
    yield serializers.serialize(object.targets, specifiedType: const FullType(BuiltList, [FullType(ActionTarget)]));
    yield r'inputs';
    yield serializers.serialize(object.inputs, specifiedType: const FullType(BuiltList, [FullType(ActionInput)]));
  }

  @override
  Object serialize(
    Serializers serializers,
    ActionExecutionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionExecutionRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'clientOperationId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.clientOperationId = valueDes;
          break;
        case r'step1ItemId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.step1ItemId = valueDes;
          break;
        case r'targets':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(ActionTarget)]))
                  as BuiltList<ActionTarget>;
          result.targets.replace(valueDes);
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
  ActionExecutionRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionExecutionRequestBuilder();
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
