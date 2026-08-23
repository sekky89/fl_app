//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/localized_text.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'list_step_definition.g.dart';

/// ListStepDefinition
///
/// Properties:
/// * [stepId]
/// * [screenId]
/// * [routeId]
/// * [title]
/// * [filterIds]
@BuiltValue()
abstract class ListStepDefinition implements Built<ListStepDefinition, ListStepDefinitionBuilder> {
  @BuiltValueField(wireName: r'stepId')
  ListStepDefinitionStepIdEnum get stepId;
  // enum stepIdEnum {  step1,  step2,  };

  @BuiltValueField(wireName: r'screenId')
  String get screenId;

  @BuiltValueField(wireName: r'routeId')
  String get routeId;

  @BuiltValueField(wireName: r'title')
  LocalizedText get title;

  @BuiltValueField(wireName: r'filterIds')
  BuiltSet<String>? get filterIds;

  ListStepDefinition._();

  factory ListStepDefinition([void updates(ListStepDefinitionBuilder b)]) = _$ListStepDefinition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ListStepDefinitionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ListStepDefinition> get serializer => _$ListStepDefinitionSerializer();
}

class _$ListStepDefinitionSerializer implements PrimitiveSerializer<ListStepDefinition> {
  @override
  final Iterable<Type> types = const [ListStepDefinition, _$ListStepDefinition];

  @override
  final String wireName = r'ListStepDefinition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ListStepDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'stepId';
    yield serializers.serialize(object.stepId, specifiedType: const FullType(ListStepDefinitionStepIdEnum));
    yield r'screenId';
    yield serializers.serialize(object.screenId, specifiedType: const FullType(String));
    yield r'routeId';
    yield serializers.serialize(object.routeId, specifiedType: const FullType(String));
    yield r'title';
    yield serializers.serialize(object.title, specifiedType: const FullType(LocalizedText));
    if (object.filterIds != null) {
      yield r'filterIds';
      yield serializers.serialize(object.filterIds, specifiedType: const FullType(BuiltSet, [FullType(String)]));
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ListStepDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ListStepDefinitionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'stepId':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ListStepDefinitionStepIdEnum))
                  as ListStepDefinitionStepIdEnum;
          result.stepId = valueDes;
          break;
        case r'screenId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.screenId = valueDes;
          break;
        case r'routeId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.routeId = valueDes;
          break;
        case r'title':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(LocalizedText)) as LocalizedText;
          result.title.replace(valueDes);
          break;
        case r'filterIds':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType.nullable(BuiltSet, [FullType(String)]))
                  as BuiltSet<String>?;
          if (valueDes == null) continue;
          result.filterIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ListStepDefinition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ListStepDefinitionBuilder();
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

class ListStepDefinitionStepIdEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'step1')
  static const ListStepDefinitionStepIdEnum step1 = _$listStepDefinitionStepIdEnum_step1;
  @BuiltValueEnumConst(wireName: r'step2')
  static const ListStepDefinitionStepIdEnum step2 = _$listStepDefinitionStepIdEnum_step2;

  static Serializer<ListStepDefinitionStepIdEnum> get serializer => _$listStepDefinitionStepIdEnumSerializer;

  const ListStepDefinitionStepIdEnum._(String name) : super(name);

  static BuiltSet<ListStepDefinitionStepIdEnum> get values => _$listStepDefinitionStepIdEnumValues;
  static ListStepDefinitionStepIdEnum valueOf(String name) => _$listStepDefinitionStepIdEnumValueOf(name);
}
