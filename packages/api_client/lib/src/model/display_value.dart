//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/localized_text.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'display_value.g.dart';

/// DisplayValue
///
/// Properties:
/// * [fieldId]
/// * [label]
/// * [value]
@BuiltValue()
abstract class DisplayValue implements Built<DisplayValue, DisplayValueBuilder> {
  @BuiltValueField(wireName: r'fieldId')
  String get fieldId;

  @BuiltValueField(wireName: r'label')
  LocalizedText get label;

  @BuiltValueField(wireName: r'value')
  String get value;

  DisplayValue._();

  factory DisplayValue([void updates(DisplayValueBuilder b)]) = _$DisplayValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DisplayValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DisplayValue> get serializer => _$DisplayValueSerializer();
}

class _$DisplayValueSerializer implements PrimitiveSerializer<DisplayValue> {
  @override
  final Iterable<Type> types = const [DisplayValue, _$DisplayValue];

  @override
  final String wireName = r'DisplayValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DisplayValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'fieldId';
    yield serializers.serialize(object.fieldId, specifiedType: const FullType(String));
    yield r'label';
    yield serializers.serialize(object.label, specifiedType: const FullType(LocalizedText));
    yield r'value';
    yield serializers.serialize(object.value, specifiedType: const FullType(String));
  }

  @override
  Object serialize(Serializers serializers, DisplayValue object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DisplayValueBuilder result,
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
        case r'value':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.value = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DisplayValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DisplayValueBuilder();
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
