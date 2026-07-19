//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'localized_text.g.dart';

/// LocalizedText
///
/// Properties:
/// * [ja]
/// * [en]
@BuiltValue()
abstract class LocalizedText implements Built<LocalizedText, LocalizedTextBuilder> {
  @BuiltValueField(wireName: r'ja')
  String get ja;

  @BuiltValueField(wireName: r'en')
  String get en;

  LocalizedText._();

  factory LocalizedText([void updates(LocalizedTextBuilder b)]) = _$LocalizedText;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LocalizedTextBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LocalizedText> get serializer => _$LocalizedTextSerializer();
}

class _$LocalizedTextSerializer implements PrimitiveSerializer<LocalizedText> {
  @override
  final Iterable<Type> types = const [LocalizedText, _$LocalizedText];

  @override
  final String wireName = r'LocalizedText';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LocalizedText object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ja';
    yield serializers.serialize(object.ja, specifiedType: const FullType(String));
    yield r'en';
    yield serializers.serialize(object.en, specifiedType: const FullType(String));
  }

  @override
  Object serialize(Serializers serializers, LocalizedText object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required LocalizedTextBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ja':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.ja = valueDes;
          break;
        case r'en':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.en = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LocalizedText deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LocalizedTextBuilder();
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
