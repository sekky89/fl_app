//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/action_execution_result.dart';
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/error_response.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'operation_status.g.dart';

/// OperationStatus
///
/// Properties:
/// * [operationId]
/// * [clientOperationId]
/// * [state]
/// * [updatedAt]
/// * [result]
/// * [error]
@BuiltValue()
abstract class OperationStatus implements Built<OperationStatus, OperationStatusBuilder> {
  @BuiltValueField(wireName: r'operationId')
  String get operationId;

  @BuiltValueField(wireName: r'clientOperationId')
  String get clientOperationId;

  @BuiltValueField(wireName: r'state')
  OperationStatusStateEnum get state;
  // enum stateEnum {  accepted,  processing,  completed,  failed,  };

  @BuiltValueField(wireName: r'updatedAt')
  DateTime get updatedAt;

  @BuiltValueField(wireName: r'result')
  ActionExecutionResult? get result;

  @BuiltValueField(wireName: r'error')
  ErrorResponse? get error;

  OperationStatus._();

  factory OperationStatus([void updates(OperationStatusBuilder b)]) = _$OperationStatus;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(OperationStatusBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<OperationStatus> get serializer => _$OperationStatusSerializer();
}

class _$OperationStatusSerializer implements PrimitiveSerializer<OperationStatus> {
  @override
  final Iterable<Type> types = const [OperationStatus, _$OperationStatus];

  @override
  final String wireName = r'OperationStatus';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    OperationStatus object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'operationId';
    yield serializers.serialize(object.operationId, specifiedType: const FullType(String));
    yield r'clientOperationId';
    yield serializers.serialize(object.clientOperationId, specifiedType: const FullType(String));
    yield r'state';
    yield serializers.serialize(object.state, specifiedType: const FullType(OperationStatusStateEnum));
    yield r'updatedAt';
    yield serializers.serialize(object.updatedAt, specifiedType: const FullType(DateTime));
    if (object.result != null) {
      yield r'result';
      yield serializers.serialize(object.result, specifiedType: const FullType.nullable(ActionExecutionResult));
    }
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(object.error, specifiedType: const FullType.nullable(ErrorResponse));
    }
  }

  @override
  Object serialize(Serializers serializers, OperationStatus object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required OperationStatusBuilder result,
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
              serializers.deserialize(value, specifiedType: const FullType(OperationStatusStateEnum))
                  as OperationStatusStateEnum;
          result.state = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(DateTime)) as DateTime;
          result.updatedAt = valueDes;
          break;
        case r'result':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType.nullable(ActionExecutionResult))
                  as ActionExecutionResult?;
          if (valueDes == null) continue;
          result.result.replace(valueDes);
          break;
        case r'error':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType.nullable(ErrorResponse)) as ErrorResponse?;
          if (valueDes == null) continue;
          result.error.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  OperationStatus deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = OperationStatusBuilder();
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

class OperationStatusStateEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'accepted')
  static const OperationStatusStateEnum accepted = _$operationStatusStateEnum_accepted;
  @BuiltValueEnumConst(wireName: r'processing')
  static const OperationStatusStateEnum processing = _$operationStatusStateEnum_processing;
  @BuiltValueEnumConst(wireName: r'completed')
  static const OperationStatusStateEnum completed = _$operationStatusStateEnum_completed;
  @BuiltValueEnumConst(wireName: r'failed')
  static const OperationStatusStateEnum failed = _$operationStatusStateEnum_failed;

  static Serializer<OperationStatusStateEnum> get serializer => _$operationStatusStateEnumSerializer;

  const OperationStatusStateEnum._(String name) : super(name);

  static BuiltSet<OperationStatusStateEnum> get values => _$operationStatusStateEnumValues;
  static OperationStatusStateEnum valueOf(String name) => _$operationStatusStateEnumValueOf(name);
}
