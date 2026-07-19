//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/step1_item.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'step1_item_page.g.dart';

/// Step1ItemPage
///
/// Properties:
/// * [items]
/// * [nextCursor]
/// * [hasMore]
@BuiltValue()
abstract class Step1ItemPage implements Built<Step1ItemPage, Step1ItemPageBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<Step1Item> get items;

  @BuiltValueField(wireName: r'nextCursor')
  String? get nextCursor;

  @BuiltValueField(wireName: r'hasMore')
  bool get hasMore;

  Step1ItemPage._();

  factory Step1ItemPage([void updates(Step1ItemPageBuilder b)]) = _$Step1ItemPage;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(Step1ItemPageBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Step1ItemPage> get serializer => _$Step1ItemPageSerializer();
}

class _$Step1ItemPageSerializer implements PrimitiveSerializer<Step1ItemPage> {
  @override
  final Iterable<Type> types = const [Step1ItemPage, _$Step1ItemPage];

  @override
  final String wireName = r'Step1ItemPage';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Step1ItemPage object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'items';
    yield serializers.serialize(object.items, specifiedType: const FullType(BuiltList, [FullType(Step1Item)]));
    if (object.nextCursor != null) {
      yield r'nextCursor';
      yield serializers.serialize(object.nextCursor, specifiedType: const FullType.nullable(String));
    }
    yield r'hasMore';
    yield serializers.serialize(object.hasMore, specifiedType: const FullType(bool));
  }

  @override
  Object serialize(Serializers serializers, Step1ItemPage object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required Step1ItemPageBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(Step1Item)]))
                  as BuiltList<Step1Item>;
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
  Step1ItemPage deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = Step1ItemPageBuilder();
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
