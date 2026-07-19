//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'route_definition.g.dart';

/// RouteDefinition
///
/// Properties:
/// * [routeId]
/// * [screenId]
/// * [path]
/// * [parentRouteId]
/// * [presentation]
/// * [scope]
@BuiltValue()
abstract class RouteDefinition implements Built<RouteDefinition, RouteDefinitionBuilder> {
  @BuiltValueField(wireName: r'routeId')
  String get routeId;

  @BuiltValueField(wireName: r'screenId')
  String get screenId;

  @BuiltValueField(wireName: r'path')
  String get path;

  @BuiltValueField(wireName: r'parentRouteId')
  String? get parentRouteId;

  @BuiltValueField(wireName: r'presentation')
  RouteDefinitionPresentationEnum get presentation;
  // enum presentationEnum {  page,  fullscreen_dialog,  };

  @BuiltValueField(wireName: r'scope')
  RouteDefinitionScopeEnum get scope;
  // enum scopeEnum {  login_session,  business_flow,  page,  };

  RouteDefinition._();

  factory RouteDefinition([void updates(RouteDefinitionBuilder b)]) = _$RouteDefinition;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RouteDefinitionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RouteDefinition> get serializer => _$RouteDefinitionSerializer();
}

class _$RouteDefinitionSerializer implements PrimitiveSerializer<RouteDefinition> {
  @override
  final Iterable<Type> types = const [RouteDefinition, _$RouteDefinition];

  @override
  final String wireName = r'RouteDefinition';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RouteDefinition object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'routeId';
    yield serializers.serialize(object.routeId, specifiedType: const FullType(String));
    yield r'screenId';
    yield serializers.serialize(object.screenId, specifiedType: const FullType(String));
    yield r'path';
    yield serializers.serialize(object.path, specifiedType: const FullType(String));
    if (object.parentRouteId != null) {
      yield r'parentRouteId';
      yield serializers.serialize(object.parentRouteId, specifiedType: const FullType.nullable(String));
    }
    yield r'presentation';
    yield serializers.serialize(object.presentation, specifiedType: const FullType(RouteDefinitionPresentationEnum));
    yield r'scope';
    yield serializers.serialize(object.scope, specifiedType: const FullType(RouteDefinitionScopeEnum));
  }

  @override
  Object serialize(Serializers serializers, RouteDefinition object, {FullType specifiedType = FullType.unspecified}) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RouteDefinitionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'routeId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.routeId = valueDes;
          break;
        case r'screenId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.screenId = valueDes;
          break;
        case r'path':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.path = valueDes;
          break;
        case r'parentRouteId':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType.nullable(String)) as String?;
          if (valueDes == null) continue;
          result.parentRouteId = valueDes;
          break;
        case r'presentation':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(RouteDefinitionPresentationEnum))
                  as RouteDefinitionPresentationEnum;
          result.presentation = valueDes;
          break;
        case r'scope':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(RouteDefinitionScopeEnum))
                  as RouteDefinitionScopeEnum;
          result.scope = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RouteDefinition deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RouteDefinitionBuilder();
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

class RouteDefinitionPresentationEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'page')
  static const RouteDefinitionPresentationEnum page = _$routeDefinitionPresentationEnum_page;
  @BuiltValueEnumConst(wireName: r'fullscreen_dialog')
  static const RouteDefinitionPresentationEnum fullscreenDialog = _$routeDefinitionPresentationEnum_fullscreenDialog;

  static Serializer<RouteDefinitionPresentationEnum> get serializer => _$routeDefinitionPresentationEnumSerializer;

  const RouteDefinitionPresentationEnum._(String name) : super(name);

  static BuiltSet<RouteDefinitionPresentationEnum> get values => _$routeDefinitionPresentationEnumValues;
  static RouteDefinitionPresentationEnum valueOf(String name) => _$routeDefinitionPresentationEnumValueOf(name);
}

class RouteDefinitionScopeEnum extends EnumClass {
  @BuiltValueEnumConst(wireName: r'login_session')
  static const RouteDefinitionScopeEnum loginSession = _$routeDefinitionScopeEnum_loginSession;
  @BuiltValueEnumConst(wireName: r'business_flow')
  static const RouteDefinitionScopeEnum businessFlow = _$routeDefinitionScopeEnum_businessFlow;
  @BuiltValueEnumConst(wireName: r'page')
  static const RouteDefinitionScopeEnum page = _$routeDefinitionScopeEnum_page;

  static Serializer<RouteDefinitionScopeEnum> get serializer => _$routeDefinitionScopeEnumSerializer;

  const RouteDefinitionScopeEnum._(String name) : super(name);

  static BuiltSet<RouteDefinitionScopeEnum> get values => _$routeDefinitionScopeEnumValues;
  static RouteDefinitionScopeEnum valueOf(String name) => _$routeDefinitionScopeEnumValueOf(name);
}
