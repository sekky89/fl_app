//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:api_client/src/model/current_user.dart';
import 'package:built_collection/built_collection.dart';
import 'package:api_client/src/model/route_definition.dart';
import 'package:api_client/src/model/workflow_definition.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'session_configuration.g.dart';

/// SessionConfiguration
///
/// Properties:
/// * [schemaVersion]
/// * [configurationVersion]
/// * [generatedAt]
/// * [currentUser]
/// * [workflows]
/// * [routes]
@BuiltValue()
abstract class SessionConfiguration implements Built<SessionConfiguration, SessionConfigurationBuilder> {
  @BuiltValueField(wireName: r'schemaVersion')
  int get schemaVersion;

  @BuiltValueField(wireName: r'configurationVersion')
  String get configurationVersion;

  @BuiltValueField(wireName: r'generatedAt')
  DateTime get generatedAt;

  @BuiltValueField(wireName: r'currentUser')
  CurrentUser get currentUser;

  @BuiltValueField(wireName: r'workflows')
  BuiltSet<WorkflowDefinition> get workflows;

  @BuiltValueField(wireName: r'routes')
  BuiltList<RouteDefinition> get routes;

  SessionConfiguration._();

  factory SessionConfiguration([void updates(SessionConfigurationBuilder b)]) = _$SessionConfiguration;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionConfigurationBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionConfiguration> get serializer => _$SessionConfigurationSerializer();
}

class _$SessionConfigurationSerializer implements PrimitiveSerializer<SessionConfiguration> {
  @override
  final Iterable<Type> types = const [SessionConfiguration, _$SessionConfiguration];

  @override
  final String wireName = r'SessionConfiguration';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionConfiguration object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'schemaVersion';
    yield serializers.serialize(object.schemaVersion, specifiedType: const FullType(int));
    yield r'configurationVersion';
    yield serializers.serialize(object.configurationVersion, specifiedType: const FullType(String));
    yield r'generatedAt';
    yield serializers.serialize(object.generatedAt, specifiedType: const FullType(DateTime));
    yield r'currentUser';
    yield serializers.serialize(object.currentUser, specifiedType: const FullType(CurrentUser));
    yield r'workflows';
    yield serializers.serialize(
      object.workflows,
      specifiedType: const FullType(BuiltSet, [FullType(WorkflowDefinition)]),
    );
    yield r'routes';
    yield serializers.serialize(object.routes, specifiedType: const FullType(BuiltList, [FullType(RouteDefinition)]));
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionConfiguration object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionConfigurationBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'schemaVersion':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(int)) as int;
          result.schemaVersion = valueDes;
          break;
        case r'configurationVersion':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(String)) as String;
          result.configurationVersion = valueDes;
          break;
        case r'generatedAt':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(DateTime)) as DateTime;
          result.generatedAt = valueDes;
          break;
        case r'currentUser':
          final valueDes = serializers.deserialize(value, specifiedType: const FullType(CurrentUser)) as CurrentUser;
          result.currentUser.replace(valueDes);
          break;
        case r'workflows':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltSet, [FullType(WorkflowDefinition)]))
                  as BuiltSet<WorkflowDefinition>;
          result.workflows.replace(valueDes);
          break;
        case r'routes':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(BuiltList, [FullType(RouteDefinition)]))
                  as BuiltList<RouteDefinition>;
          result.routes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionConfiguration deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionConfigurationBuilder();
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
