//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/display_value.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'step1_item.g.dart';

/// Step1Item
///
/// Properties:
/// * [itemId]
/// * [version]
/// * [title]
/// * [subtitle]
/// * [status]
/// * [displayValues]
@BuiltValue()
abstract class Step1Item implements Built<Step1Item, Step1ItemBuilder> {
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

  Step1Item._();

  factory Step1Item([void updates(Step1ItemBuilder b)]) = _$Step1Item;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(Step1ItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Step1Item> get serializer => _$Step1ItemSerializer();
}

class _$Step1ItemSerializer implements PrimitiveSerializer<Step1Item> {
  @override
  final Iterable<Type> types = const [Step1Item, _$Step1Item];

  @override
  final String wireName = r'Step1Item';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Step1Item object, {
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
  }

  @override
  Object serialize(Serializers serializers, Step1Item object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required Step1ItemBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Step1Item deserialize(Serializers serializers, Object serialized, {FullType specifiedType = FullType.unspecified}) {
    final result = Step1ItemBuilder();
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
