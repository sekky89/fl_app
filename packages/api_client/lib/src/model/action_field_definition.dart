//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/localized_text.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'action_field_definition.g.dart';

/// ActionFieldDefinition
///
/// Properties:
/// * [fieldId]
/// * [label]
/// * [valueType]
/// * [required_]
/// * [maxLength]
/// * [minimum]
/// * [maximum]
@BuiltValue()
abstract class ActionFieldDefinition implements Built<ActionFieldDefinition, ActionFieldDefinitionBuilder> {
  @BuiltValueField(wireName: r'fieldId')
  String get fieldId;

  @BuiltValueField(wireName: r'label')
  LocalizedText get label;

  @BuiltValueField(wireName: r'valueType')
  ActionFieldDefinitionValueTypeEnum get valueType;
  // enum valueTypeEnum {  string,  integer,  decimal,  boolean,  date,  date_time,  };

  @BuiltValueField(wireName: r'required')
  bool get required_;

  @BuiltValueField(wireName: r'maxLength')
  int? get maxLength;

  @BuiltValueField(wireName: r'minimum')
  num? get minimum;

  @BuiltValueField(wireName: r'maximum')
  num? get maximum;

  ActionFieldDefinition._();

  factory ActionFieldDefinition([void updates(ActionFieldDefinitionBuilder b)]) = _$ActionFieldDefinition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionFieldDefinitionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionFieldDefinition> get serializer => _$ActionFieldDefinitionSerializer();
}

class _$ActionFieldDefinitionSerializer implements PrimitiveSerializer<ActionFieldDefinition> {
  @override
  final Iterable<Type> types = const [ActionFieldDefinition, _$ActionFieldDefinition];

  @override
  final String wireName = r'ActionFieldDefinition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionFieldDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fieldId';
    yield serializers.serialize(object.fieldId, specifiedType: const FullType(String));
    yield r'label';
    yield serializers.serialize(object.label, specifiedType: const FullType(LocalizedText));
    yield r'valueType';
    yield serializers.serialize(object.valueType, specifiedType: const FullType(ActionFieldDefinitionValueTypeEnum));
    yield r'required';
    yield serializers.serialize(object.required_, specifiedType: const FullType(bool));
    if (object.maxLength != null) {
      yield r'maxLength';
      yield serializers.serialize(object.maxLength, specifiedType: const FullType(int));
    }
    if (object.minimum != null) {
      yield r'minimum';
      yield serializers.serialize(object.minimum, specifiedType: const FullType(num));
    }
    if (object.maximum != null) {
      yield r'maximum';
      yield serializers.serialize(object.maximum, specifiedType: const FullType(num));
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ActionFieldDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActionFieldDefinitionBuilder result,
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
        case r'label':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(LocalizedText)) as LocalizedText;
          result.label.replace(valueDes);
          break;
        case r'valueType':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ActionFieldDefinitionValueTypeEnum))
                  as ActionFieldDefinitionValueTypeEnum;
          result.valueType = valueDes;
          break;
        case r'required':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(bool)) as bool;
          result.required_ = valueDes;
          break;
        case r'maxLength':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(int)) as int?;
          if (valueDes == null) continue;
          result.maxLength = valueDes;
          break;
        case r'minimum':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(num)) as num?;
          if (valueDes == null) continue;
          result.minimum = valueDes;
          break;
        case r'maximum':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(num)) as num?;
          if (valueDes == null) continue;
          result.maximum = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActionFieldDefinition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionFieldDefinitionBuilder();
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

class ActionFieldDefinitionValueTypeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'string')
  static const ActionFieldDefinitionValueTypeEnum string = _$actionFieldDefinitionValueTypeEnum_string;
  @BuiltValueEnumConst(wireName: r'integer')
  static const ActionFieldDefinitionValueTypeEnum integer = _$actionFieldDefinitionValueTypeEnum_integer;
  @BuiltValueEnumConst(wireName: r'decimal')
  static const ActionFieldDefinitionValueTypeEnum decimal = _$actionFieldDefinitionValueTypeEnum_decimal;
  @BuiltValueEnumConst(wireName: r'boolean')
  static const ActionFieldDefinitionValueTypeEnum boolean = _$actionFieldDefinitionValueTypeEnum_boolean;
  @BuiltValueEnumConst(wireName: r'date')
  static const ActionFieldDefinitionValueTypeEnum date = _$actionFieldDefinitionValueTypeEnum_date;
  @BuiltValueEnumConst(wireName: r'date_time')
  static const ActionFieldDefinitionValueTypeEnum dateTime = _$actionFieldDefinitionValueTypeEnum_dateTime;

  static Serializer<ActionFieldDefinitionValueTypeEnum> get serializer =>
      _$actionFieldDefinitionValueTypeEnumSerializer;

  const ActionFieldDefinitionValueTypeEnum._(String name) : super(name);

  static BuiltSet<ActionFieldDefinitionValueTypeEnum> get values => _$actionFieldDefinitionValueTypeEnumValues;
  static ActionFieldDefinitionValueTypeEnum valueOf(String name) => _$actionFieldDefinitionValueTypeEnumValueOf(name);
}
