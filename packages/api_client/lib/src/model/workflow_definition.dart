//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/action_definition.dart';
import 'package:api_client/src/model/list_step_definition.dart';
import 'package:api_client/src/model/localized_text.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'workflow_definition.g.dart';

/// WorkflowDefinition
///
/// Properties:
/// * [workflowId]
/// * [menuOrder]
/// * [menuLabel]
/// * [iconKey] - Stable icon identifier registered in the application
/// * [rootRouteId]
/// * [step1]
/// * [step2]
/// * [actions]
@BuiltValue()
abstract class WorkflowDefinition implements Built<WorkflowDefinition, WorkflowDefinitionBuilder> {
  @BuiltValueField(wireName: r'workflowId')
  String get workflowId;

  @BuiltValueField(wireName: r'menuOrder')
  int get menuOrder;

  @BuiltValueField(wireName: r'menuLabel')
  LocalizedText get menuLabel;

  /// Stable icon identifier registered in the application
  @BuiltValueField(wireName: r'iconKey')
  String get iconKey;

  @BuiltValueField(wireName: r'rootRouteId')
  String get rootRouteId;

  @BuiltValueField(wireName: r'step1')
  ListStepDefinition get step1;

  @BuiltValueField(wireName: r'step2')
  ListStepDefinition get step2;

  @BuiltValueField(wireName: r'actions')
  BuiltList<ActionDefinition> get actions;

  WorkflowDefinition._();

  factory WorkflowDefinition([void updates(WorkflowDefinitionBuilder b)]) = _$WorkflowDefinition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(WorkflowDefinitionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<WorkflowDefinition> get serializer => _$WorkflowDefinitionSerializer();
}

class _$WorkflowDefinitionSerializer implements PrimitiveSerializer<WorkflowDefinition> {
  @override
  final Iterable<Type> types = const [WorkflowDefinition, _$WorkflowDefinition];

  @override
  final String wireName = r'WorkflowDefinition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    WorkflowDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'workflowId';
    yield serializers.serialize(object.workflowId, specifiedType: const FullType(String));
    yield r'menuOrder';
    yield serializers.serialize(object.menuOrder, specifiedType: const FullType(int));
    yield r'menuLabel';
    yield serializers.serialize(object.menuLabel, specifiedType: const FullType(LocalizedText));
    yield r'iconKey';
    yield serializers.serialize(object.iconKey, specifiedType: const FullType(String));
    yield r'rootRouteId';
    yield serializers.serialize(object.rootRouteId, specifiedType: const FullType(String));
    yield r'step1';
    yield serializers.serialize(object.step1, specifiedType: const FullType(ListStepDefinition));
    yield r'step2';
    yield serializers.serialize(object.step2, specifiedType: const FullType(ListStepDefinition));
    yield r'actions';
    yield serializers.serialize(object.actions, specifiedType: const FullType(BuiltList, [FullType(ActionDefinition)]));
  }

  @override
  Object serialize(
    Serializers serializers,
    WorkflowDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required WorkflowDefinitionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'workflowId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.workflowId = valueDes;
          break;
        case r'menuOrder':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(int)) as int;
          result.menuOrder = valueDes;
          break;
        case r'menuLabel':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(LocalizedText)) as LocalizedText;
          result.menuLabel.replace(valueDes);
          break;
        case r'iconKey':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.iconKey = valueDes;
          break;
        case r'rootRouteId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.rootRouteId = valueDes;
          break;
        case r'step1':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ListStepDefinition)) as ListStepDefinition;
          result.step1.replace(valueDes);
          break;
        case r'step2':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ListStepDefinition)) as ListStepDefinition;
          result.step2.replace(valueDes);
          break;
        case r'actions':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(ActionDefinition)]))
                  as BuiltList<ActionDefinition>;
          result.actions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  WorkflowDefinition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = WorkflowDefinitionBuilder();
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
