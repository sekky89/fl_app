//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/item_reference.dart';
import 'package:api_client/src/model/step2_item.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'step2_item_page.g.dart';

/// Step2ItemPage
///
/// Properties:
/// * [step1Item]
/// * [items]
/// * [nextCursor]
/// * [hasMore]
@BuiltValue()
abstract class Step2ItemPage implements Built<Step2ItemPage, Step2ItemPageBuilder> {
  @BuiltValueField(wireName: r'step1Item')
  ItemReference get step1Item;

  @BuiltValueField(wireName: r'items')
  BuiltList<Step2Item> get items;

  @BuiltValueField(wireName: r'nextCursor')
  String? get nextCursor;

  @BuiltValueField(wireName: r'hasMore')
  bool get hasMore;

  Step2ItemPage._();

  factory Step2ItemPage([void updates(Step2ItemPageBuilder b)]) = _$Step2ItemPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(Step2ItemPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Step2ItemPage> get serializer => _$Step2ItemPageSerializer();
}

class _$Step2ItemPageSerializer implements PrimitiveSerializer<Step2ItemPage> {
  @override
  final Iterable<Type> types = const [Step2ItemPage, _$Step2ItemPage];

  @override
  final String wireName = r'Step2ItemPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Step2ItemPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'step1Item';
    yield serializers.serialize(object.step1Item, specifiedType: const FullType(ItemReference));
    yield r'items';
    yield serializers.serialize(object.items, specifiedType: const FullType(BuiltList, [FullType(Step2Item)]));
    if (object.nextCursor != null) {
      yield r'nextCursor';
      yield serializers.serialize(object.nextCursor, specifiedType: const FullType.nullable(String));
    }
    yield r'hasMore';
    yield serializers.serialize(object.hasMore, specifiedType: const FullType(bool));
  }

  @override
  Object serialize(Serializers serializers, Step2ItemPage object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required Step2ItemPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'step1Item':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(ItemReference)) as ItemReference;
          result.step1Item.replace(valueDes);
          break;
        case r'items':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(Step2Item)]))
                  as BuiltList<Step2Item>;
          result.items.replace(valueDes);
          break;
        case r'nextCursor':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(String)) as String?;
          if (valueDes == null) continue;
          result.nextCursor = valueDes;
          break;
        case r'hasMore':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(bool)) as bool;
          result.hasMore = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Step2ItemPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = Step2ItemPageBuilder();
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
