//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'dart:core';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'action_input_value.g.dart';

/// Value validated against the ActionFieldDefinition selected during Session loading
@BuiltValue()
abstract class ActionInputValue implements Built<ActionInputValue, ActionInputValueBuilder> {
  /// One Of [String], [bool], [num]
  OneOf get oneOf;

  ActionInputValue._();

  factory ActionInputValue([void updates(ActionInputValueBuilder b)]) = _$ActionInputValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActionInputValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActionInputValue> get serializer => _$ActionInputValueSerializer();
}

class _$ActionInputValueSerializer implements PrimitiveSerializer<ActionInputValue> {
  @override
  final Iterable<Type> types = const [ActionInputValue, _$ActionInputValue];

  @override
  final String wireName = r'ActionInputValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActionInputValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {}

  @override
  Object serialize(Serializers serializers, ActionInputValue object, {FullType specifiedType = FullType.unspecified}) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  ActionInputValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActionInputValueBuilder();
    Object? oneOfDataSrc;
    final targetType = const FullType(OneOf, [FullType(String), FullType(num), FullType(bool)]);
    oneOfDataSrc = serialized;
    result.oneOf = serializers.deserialize(oneOfDataSrc, specifiedType: targetType) as OneOf;
    return result.build();
  }
}
