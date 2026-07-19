//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'item_reference.g.dart';

/// ItemReference
///
/// Properties:
/// * [itemId]
/// * [version]
/// * [title]
@BuiltValue()
abstract class ItemReference implements Built<ItemReference, ItemReferenceBuilder> {
  @BuiltValueField(wireName: r'itemId')
  String get itemId;

  @BuiltValueField(wireName: r'version')
  String get version;

  @BuiltValueField(wireName: r'title')
  String get title;

  ItemReference._();

  factory ItemReference([void updates(ItemReferenceBuilder b)]) = _$ItemReference;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ItemReferenceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ItemReference> get serializer => _$ItemReferenceSerializer();
}

class _$ItemReferenceSerializer implements PrimitiveSerializer<ItemReference> {
  @override
  final Iterable<Type> types = const [ItemReference, _$ItemReference];

  @override
  final String wireName = r'ItemReference';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ItemReference object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'itemId';
    yield serializers.serialize(object.itemId, specifiedType: const FullType(String));
    yield r'version';
    yield serializers.serialize(object.version, specifiedType: const FullType(String));
    yield r'title';
    yield serializers.serialize(object.title, specifiedType: const FullType(String));
  }

  @override
  Object serialize(Serializers serializers, ItemReference object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ItemReferenceBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ItemReference deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ItemReferenceBuilder();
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
