// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_configuration.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionConfiguration extends SessionConfiguration {
  @override
  final int schemaVersion;
  @override
  final String configurationVersion;
  @override
  final DateTime generatedAt;
  @override
  final CurrentUser currentUser;
  @override
  final BuiltSet<WorkflowDefinition> workflows;
  @override
  final BuiltList<RouteDefinition> routes;

  factory _$SessionConfiguration([void Function(SessionConfigurationBuilder)? updates]) =>
      (SessionConfigurationBuilder()..update(updates))._build();

  _$SessionConfiguration._({
    required this.schemaVersion,
    required this.configurationVersion,
    required this.generatedAt,
    required this.currentUser,
    required this.workflows,
    required this.routes,
  }) : super._();
  @override
  SessionConfiguration rebuild(void Function(SessionConfigurationBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionConfigurationBuilder toBuilder() => SessionConfigurationBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionConfiguration &&
        schemaVersion == other.schemaVersion &&
        configurationVersion == other.configurationVersion &&
        generatedAt == other.generatedAt &&
        currentUser == other.currentUser &&
        workflows == other.workflows &&
        routes == other.routes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, schemaVersion.hashCode);
    _$hash = $jc(_$hash, configurationVersion.hashCode);
    _$hash = $jc(_$hash, generatedAt.hashCode);
    _$hash = $jc(_$hash, currentUser.hashCode);
    _$hash = $jc(_$hash, workflows.hashCode);
    _$hash = $jc(_$hash, routes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionConfiguration')
          ..add('schemaVersion', schemaVersion)
          ..add('configurationVersion', configurationVersion)
          ..add('generatedAt', generatedAt)
          ..add('currentUser', currentUser)
          ..add('workflows', workflows)
          ..add('routes', routes))
        .toString();
  }
}

class SessionConfigurationBuilder implements Builder<SessionConfiguration, SessionConfigurationBuilder> {
  _$SessionConfiguration? _$v;

  int? _schemaVersion;
  int? get schemaVersion => _$this._schemaVersion;
  set schemaVersion(int? schemaVersion) => _$this._schemaVersion = schemaVersion;

  String? _configurationVersion;
  String? get configurationVersion => _$this._configurationVersion;
  set configurationVersion(String? configurationVersion) => _$this._configurationVersion = configurationVersion;

  DateTime? _generatedAt;
  DateTime? get generatedAt => _$this._generatedAt;
  set generatedAt(DateTime? generatedAt) => _$this._generatedAt = generatedAt;

  CurrentUserBuilder? _currentUser;
  CurrentUserBuilder get currentUser => _$this._currentUser ??= CurrentUserBuilder();
  set currentUser(CurrentUserBuilder? currentUser) => _$this._currentUser = currentUser;

  SetBuilder<WorkflowDefinition>? _workflows;
  SetBuilder<WorkflowDefinition> get workflows => _$this._workflows ??= SetBuilder<WorkflowDefinition>();
  set workflows(SetBuilder<WorkflowDefinition>? workflows) => _$this._workflows = workflows;

  ListBuilder<RouteDefinition>? _routes;
  ListBuilder<RouteDefinition> get routes => _$this._routes ??= ListBuilder<RouteDefinition>();
  set routes(ListBuilder<RouteDefinition>? routes) => _$this._routes = routes;

  SessionConfigurationBuilder() {
    SessionConfiguration._defaults(this);
  }

  SessionConfigurationBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _schemaVersion = $v.schemaVersion;
      _configurationVersion = $v.configurationVersion;
      _generatedAt = $v.generatedAt;
      _currentUser = $v.currentUser.toBuilder();
      _workflows = $v.workflows.toBuilder();
      _routes = $v.routes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionConfiguration other) {
    _$v = other as _$SessionConfiguration;
  }

  @override
  void update(void Function(SessionConfigurationBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionConfiguration build() => _build();

  _$SessionConfiguration _build() {
    _$SessionConfiguration _$result;
    try {
      _$result =
          _$v ??
          _$SessionConfiguration._(
            schemaVersion: BuiltValueNullFieldError.checkNotNull(
              schemaVersion,
              r'SessionConfiguration',
              'schemaVersion',
            ),
            configurationVersion: BuiltValueNullFieldError.checkNotNull(
              configurationVersion,
              r'SessionConfiguration',
              'configurationVersion',
            ),
            generatedAt: BuiltValueNullFieldError.checkNotNull(generatedAt, r'SessionConfiguration', 'generatedAt'),
            currentUser: currentUser.build(),
            workflows: workflows.build(),
            routes: routes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'currentUser';
        currentUser.build();
        _$failedField = 'workflows';
        workflows.build();
        _$failedField = 'routes';
        routes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'SessionConfiguration', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
