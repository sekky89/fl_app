//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/display_value.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'step2_item.g.dart';

/// Step2Item
///
/// Properties:
/// * [itemId]
/// * [version]
/// * [title]
/// * [subtitle]
/// * [status]
/// * [displayValues]
/// * [availableActionIds]
@BuiltValue()
abstract class Step2Item implements Built<Step2Item, Step2ItemBuilder> {
  @BuiltValueField(wireName: r'itemId')
  String get itemId;

  @BuiltValueField(wireName: r'version')
  String get version;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'subtitle')
  String? get subtitle;

  @BuiltValueField(wireName: r'status')
  String get status;

  @BuiltValueField(wireName: r'displayValues')
  BuiltList<DisplayValue> get displayValues;

  @BuiltValueField(wireName: r'availableActionIds')
  BuiltSet<String> get availableActionIds;

  Step2Item._();

  factory Step2Item([void updates(Step2ItemBuilder b)]) = _$Step2Item;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(Step2ItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Step2Item> get serializer => _$Step2ItemSerializer();
}

class _$Step2ItemSerializer implements PrimitiveSerializer<Step2Item> {
  @override
  final Iterable<Type> types = const [Step2Item, _$Step2Item];

  @override
  final String wireName = r'Step2Item';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Step2Item object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'itemId';
    yield serializers.serialize(object.itemId, specifiedType: const FullType(String));
    yield r'version';
    yield serializers.serialize(object.version, specifiedType: const FullType(String));
    yield r'title';
    yield serializers.serialize(object.title, specifiedType: const FullType(String));
    if (object.subtitle != null) {
      yield r'subtitle';
      yield serializers.serialize(object.subtitle, specifiedType: const FullType.nullable(String));
    }
    yield r'status';
    yield serializers.serialize(object.status, specifiedType: const FullType(String));
    yield r'displayValues';
    yield serializers.serialize(
      object.displayValues,
      specifiedType: const FullType(BuiltList, [FullType(DisplayValue)]),
    );
    yield r'availableActionIds';
    yield serializers.serialize(object.availableActionIds, specifiedType: const FullType(BuiltSet, [FullType(String)]));
  }

  @override
  Object serialize(Serializers serializers, Step2Item object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required Step2ItemBuilder result,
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
        case r'version':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.version = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.title = valueDes;
          break;
        case r'subtitle':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(String)) as String?;
          if (valueDes == null) continue;
          result.subtitle = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.status = valueDes;
          break;
        case r'displayValues':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(DisplayValue)]))
                  as BuiltList<DisplayValue>;
          result.displayValues.replace(valueDes);
          break;
        case r'availableActionIds':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltSet, [FullType(String)]))
                  as BuiltSet<String>;
          result.availableActionIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Step2Item deserialize(Serializers serializers, Object serialized, {FullType specifiedType = FullType.unspecified}) {
    final result = Step2ItemBuilder();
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
