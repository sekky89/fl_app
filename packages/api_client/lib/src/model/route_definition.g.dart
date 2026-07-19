// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'route_definition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RouteDefinitionPresentationEnum _$routeDefinitionPresentationEnum_page = const RouteDefinitionPresentationEnum._(
  'page',
);
const RouteDefinitionPresentationEnum _$routeDefinitionPresentationEnum_fullscreenDialog =
    const RouteDefinitionPresentationEnum._('fullscreenDialog');

RouteDefinitionPresentationEnum _$routeDefinitionPresentationEnumValueOf(String name) {
  switch (name) {
    case 'page':
      return _$routeDefinitionPresentationEnum_page;
    case 'fullscreenDialog':
      return _$routeDefinitionPresentationEnum_fullscreenDialog;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RouteDefinitionPresentationEnum> _$routeDefinitionPresentationEnumValues =
    BuiltSet<RouteDefinitionPresentationEnum>(const <RouteDefinitionPresentationEnum>[
      _$routeDefinitionPresentationEnum_page,
      _$routeDefinitionPresentationEnum_fullscreenDialog,
    ]);

const RouteDefinitionScopeEnum _$routeDefinitionScopeEnum_loginSession = const RouteDefinitionScopeEnum._(
  'loginSession',
);
const RouteDefinitionScopeEnum _$routeDefinitionScopeEnum_businessFlow = const RouteDefinitionScopeEnum._(
  'businessFlow',
);
const RouteDefinitionScopeEnum _$routeDefinitionScopeEnum_page = const RouteDefinitionScopeEnum._('page');

RouteDefinitionScopeEnum _$routeDefinitionScopeEnumValueOf(String name) {
  switch (name) {
    case 'loginSession':
      return _$routeDefinitionScopeEnum_loginSession;
    case 'businessFlow':
      return _$routeDefinitionScopeEnum_businessFlow;
    case 'page':
      return _$routeDefinitionScopeEnum_page;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RouteDefinitionScopeEnum> _$routeDefinitionScopeEnumValues = BuiltSet<RouteDefinitionScopeEnum>(
  const <RouteDefinitionScopeEnum>[
    _$routeDefinitionScopeEnum_loginSession,
    _$routeDefinitionScopeEnum_businessFlow,
    _$routeDefinitionScopeEnum_page,
  ],
);

Serializer<RouteDefinitionPresentationEnum> _$routeDefinitionPresentationEnumSerializer =
    _$RouteDefinitionPresentationEnumSerializer();
Serializer<RouteDefinitionScopeEnum> _$routeDefinitionScopeEnumSerializer = _$RouteDefinitionScopeEnumSerializer();

class _$RouteDefinitionPresentationEnumSerializer implements PrimitiveSerializer<RouteDefinitionPresentationEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'page': 'page',
    'fullscreenDialog': 'fullscreen_dialog',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'page': 'page',
    'fullscreen_dialog': 'fullscreenDialog',
  };

  @override
  final Iterable<Type> types = const <Type>[RouteDefinitionPresentationEnum];
  @override
  final String wireName = 'RouteDefinitionPresentationEnum';

  @override
  Object serialize(
    Serializers serializers,
    RouteDefinitionPresentationEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RouteDefinitionPresentationEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RouteDefinitionPresentationEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RouteDefinitionScopeEnumSerializer implements PrimitiveSerializer<RouteDefinitionScopeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'loginSession': 'login_session',
    'businessFlow': 'business_flow',
    'page': 'page',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'login_session': 'loginSession',
    'business_flow': 'businessFlow',
    'page': 'page',
  };

  @override
  final Iterable<Type> types = const <Type>[RouteDefinitionScopeEnum];
  @override
  final String wireName = 'RouteDefinitionScopeEnum';

  @override
  Object serialize(
    Serializers serializers,
    RouteDefinitionScopeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  RouteDefinitionScopeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => RouteDefinitionScopeEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RouteDefinition extends RouteDefinition {
  @override
  final String routeId;
  @override
  final String screenId;
  @override
  final String path;
  @override
  final String? parentRouteId;
  @override
  final RouteDefinitionPresentationEnum presentation;
  @override
  final RouteDefinitionScopeEnum scope;

  factory _$RouteDefinition([void Function(RouteDefinitionBuilder)? updates]) =>
      (RouteDefinitionBuilder()..update(updates))._build();

  _$RouteDefinition._({
    required this.routeId,
    required this.screenId,
    required this.path,
    this.parentRouteId,
    required this.presentation,
    required this.scope,
  }) : super._();
  @override
  RouteDefinition rebuild(void Function(RouteDefinitionBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  RouteDefinitionBuilder toBuilder() => RouteDefinitionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RouteDefinition &&
        routeId == other.routeId &&
        screenId == other.screenId &&
        path == other.path &&
        parentRouteId == other.parentRouteId &&
        presentation == other.presentation &&
        scope == other.scope;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, routeId.hashCode);
    _$hash = $jc(_$hash, screenId.hashCode);
    _$hash = $jc(_$hash, path.hashCode);
    _$hash = $jc(_$hash, parentRouteId.hashCode);
    _$hash = $jc(_$hash, presentation.hashCode);
    _$hash = $jc(_$hash, scope.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RouteDefinition')
          ..add('routeId', routeId)
          ..add('screenId', screenId)
          ..add('path', path)
          ..add('parentRouteId', parentRouteId)
          ..add('presentation', presentation)
          ..add('scope', scope))
        .toString();
  }
}

class RouteDefinitionBuilder implements Builder<RouteDefinition, RouteDefinitionBuilder> {
  _$RouteDefinition? _$v;

  String? _routeId;
  String? get routeId => _$this._routeId;
  set routeId(String? routeId) => _$this._routeId = routeId;

  String? _screenId;
  String? get screenId => _$this._screenId;
  set screenId(String? screenId) => _$this._screenId = screenId;

  String? _path;
  String? get path => _$this._path;
  set path(String? path) => _$this._path = path;

  String? _parentRouteId;
  String? get parentRouteId => _$this._parentRouteId;
  set parentRouteId(String? parentRouteId) => _$this._parentRouteId = parentRouteId;

  RouteDefinitionPresentationEnum? _presentation;
  RouteDefinitionPresentationEnum? get presentation => _$this._presentation;
  set presentation(RouteDefinitionPresentationEnum? presentation) => _$this._presentation = presentation;

  RouteDefinitionScopeEnum? _scope;
  RouteDefinitionScopeEnum? get scope => _$this._scope;
  set scope(RouteDefinitionScopeEnum? scope) => _$this._scope = scope;

  RouteDefinitionBuilder() {
    RouteDefinition._defaults(this);
  }

  RouteDefinitionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _routeId = $v.routeId;
      _screenId = $v.screenId;
      _path = $v.path;
      _parentRouteId = $v.parentRouteId;
      _presentation = $v.presentation;
      _scope = $v.scope;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RouteDefinition other) {
    _$v = other as _$RouteDefinition;
  }

  @override
  void update(void Function(RouteDefinitionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RouteDefinition build() => _build();

  _$RouteDefinition _build() {
    final _$result =
        _$v ??
        _$RouteDefinition._(
          routeId: BuiltValueNullFieldError.checkNotNull(routeId, r'RouteDefinition', 'routeId'),
          screenId: BuiltValueNullFieldError.checkNotNull(screenId, r'RouteDefinition', 'screenId'),
          path: BuiltValueNullFieldError.checkNotNull(path, r'RouteDefinition', 'path'),
          parentRouteId: parentRouteId,
          presentation: BuiltValueNullFieldError.checkNotNull(presentation, r'RouteDefinition', 'presentation'),
          scope: BuiltValueNullFieldError.checkNotNull(scope, r'RouteDefinition', 'scope'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
