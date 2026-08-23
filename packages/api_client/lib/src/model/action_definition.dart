//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/action_field_definition.dart';
import 'package:api_client/src/model/localized_text.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_definition.g.dart';

/// ActionDefinition
///
/// Properties:
/// * [actionId]
/// * [label]
/// * [target]
/// * [requiresConfirmation]
/// * [inputFields]
@BuiltValue()
abstract class ActionDefinition implements Built<ActionDefinition, ActionDefinitionBuilder> {
  @BuiltValueField(wireName: r'actionId')
  String get actionId;

  @BuiltValueField(wireName: r'label')
  LocalizedText get label;

  @BuiltValueField(wireName: r'target')
  ActionDefinitionTargetEnum get target;
  // enum targetEnum {  single_item,  selected_items,  entire_step,  };

  @BuiltValueField(wireName: r'requiresConfirmation')
  bool? get requiresConfirmation;

  @BuiltValueField(wireName: r'inputFields')
  BuiltList<ActionFieldDefinition> get inputFields;

  ActionDefinition._();

  factory ActionDefinition([void updates(ActionDefinitionBuilder b)]) = _$ActionDefinition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionDefinitionBuilder b) => b..requiresConfirmation = false;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionDefinition> get serializer => _$ActionDefinitionSerializer();
}

class _$ActionDefinitionSerializer implements PrimitiveSerializer<ActionDefinition> {
  @override
  final Iterable<Type> types = const [ActionDefinition, _$ActionDefinition];

  @override
  final String wireName = r'ActionDefinition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'actionId';
    yield serializers.serialize(object.actionId, specifiedType: const FullType(String));
    yield r'label';
    yield serializers.serialize(object.label, specifiedType: const FullType(LocalizedText));
    yield r'target';
    yield serializers.serialize(object.target, specifiedType: const FullType(ActionDefinitionTargetEnum));
    if (object.requiresConfirmation != null) {
      yield r'requiresConfirmation';
      yield serializers.serialize(object.requiresConfirmation, specifiedType: const FullType(bool));
    }
    yield r'inputFields';
    yield serializers.serialize(
      object.inputFields,
      specifiedType: const FullType(BuiltList, [FullType(ActionFieldDefinition)]),
    );
  }

  @override
  Object serialize(Serializers serializers, ActionDefinition object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionDefinitionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'actionId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.actionId = valueDes;
          break;
        case r'label':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(LocalizedText)) as LocalizedText;
          result.label.replace(valueDes);
          break;
        case r'target':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ActionDefinitionTargetEnum))
                  as ActionDefinitionTargetEnum;
          result.target = valueDes;
          break;
        case r'requiresConfirmation':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(bool)) as bool?;
          if (valueDes == null) continue;
          result.requiresConfirmation = valueDes;
          break;
        case r'inputFields':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [FullType(ActionFieldDefinition)]),
                  )
                  as BuiltList<ActionFieldDefinition>;
          result.inputFields.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActionDefinition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionDefinitionBuilder();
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

class ActionDefinitionTargetEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'single_item')
  static const ActionDefinitionTargetEnum singleItem = _$actionDefinitionTargetEnum_singleItem;
  @BuiltValueEnumConst(wireName: r'selected_items')
  static const ActionDefinitionTargetEnum selectedItems = _$actionDefinitionTargetEnum_selectedItems;
  @BuiltValueEnumConst(wireName: r'entire_step')
  static const ActionDefinitionTargetEnum entireStep = _$actionDefinitionTargetEnum_entireStep;

  static Serializer<ActionDefinitionTargetEnum> get serializer => _$actionDefinitionTargetEnumSerializer;

  const ActionDefinitionTargetEnum._(String name) : super(name);

  static BuiltSet<ActionDefinitionTargetEnum> get values => _$actionDefinitionTargetEnumValues;
  static ActionDefinitionTargetEnum valueOf(String name) => _$actionDefinitionTargetEnumValueOf(name);
}
