// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_configuration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionConfiguration {


/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<SessionConfiguration> get copyWith => _$SessionConfigurationCopyWithImpl<SessionConfiguration>(this as SessionConfiguration, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionConfiguration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionConfiguration&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.configurationVersion, _this.configurationVersion) || other.configurationVersion == _this.configurationVersion)&&(identical(other.generatedAt, _this.generatedAt) || other.generatedAt == _this.generatedAt)&&(identical(other.currentUser, _this.currentUser) || other.currentUser == _this.currentUser)&&const DeepCollectionEquality().equals(other.workflows, _this.workflows)&&const DeepCollectionEquality().equals(other.routes, _this.routes));
}


@override
int get hashCode {
  final _this = this as SessionConfiguration;
  return Object.hash(runtimeType,_this.schemaVersion,_this.configurationVersion,_this.generatedAt,_this.currentUser,const DeepCollectionEquality().hash(_this.workflows),const DeepCollectionEquality().hash(_this.routes));
}

@override
String toString() {
  final _this = this as SessionConfiguration;
  return 'SessionConfiguration(schemaVersion: ${_this.schemaVersion}, configurationVersion: ${_this.configurationVersion}, generatedAt: ${_this.generatedAt}, currentUser: ${_this.currentUser}, workflows: ${_this.workflows}, routes: ${_this.routes})';
}


}

/// @nodoc
abstract mixin class $SessionConfigurationCopyWith<$Res>  {
  factory $SessionConfigurationCopyWith(SessionConfiguration value, $Res Function(SessionConfiguration) _then) = _$SessionConfigurationCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_schemaVersion, toJson: SessionConfiguration._write_schemaVersion) int schemaVersion,@JsonKey(required: true, disallowNullValue: true) String configurationVersion,@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_generatedAt, toJson: SessionConfiguration._write_generatedAt) DateTime generatedAt,@JsonKey(required: true, disallowNullValue: true) CurrentUser currentUser,@JsonKey(required: true, disallowNullValue: true) List<WorkflowDefinition> workflows,@JsonKey(required: true, disallowNullValue: true) List<RouteDefinition> routes
});


$CurrentUserCopyWith<$Res> get currentUser;

}
/// @nodoc
class _$SessionConfigurationCopyWithImpl<$Res>
    implements $SessionConfigurationCopyWith<$Res> {
  _$SessionConfigurationCopyWithImpl(this._self, this._then);

  final SessionConfiguration _self;
  final $Res Function(SessionConfiguration) _then;

/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? configurationVersion = null,Object? generatedAt = null,Object? currentUser = null,Object? workflows = null,Object? routes = null,}) {
  return _then(SessionConfiguration(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,currentUser: null == currentUser ? _self.currentUser : currentUser // ignore: cast_nullable_to_non_nullable
as CurrentUser,workflows: null == workflows ? _self.workflows : workflows // ignore: cast_nullable_to_non_nullable
as List<WorkflowDefinition>,routes: null == routes ? _self.routes : routes // ignore: cast_nullable_to_non_nullable
as List<RouteDefinition>,
  ));
}
/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentUserCopyWith<$Res> get currentUser {
  
  return $CurrentUserCopyWith<$Res>(_self.currentUser, (value) {
    return _then(_self.copyWith(currentUser: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionConfiguration].
extension SessionConfigurationPatterns on SessionConfiguration {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionConfiguration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionConfiguration value)  $default,){
final _that = this;
switch (_that) {
case _SessionConfiguration():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionConfiguration value)?  $default,){
final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_schemaVersion, toJson: SessionConfiguration._write_schemaVersion)  int schemaVersion, @JsonKey(required: true, disallowNullValue: true)  String configurationVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_generatedAt, toJson: SessionConfiguration._write_generatedAt)  DateTime generatedAt, @JsonKey(required: true, disallowNullValue: true)  CurrentUser currentUser, @JsonKey(required: true, disallowNullValue: true)  List<WorkflowDefinition> workflows, @JsonKey(required: true, disallowNullValue: true)  List<RouteDefinition> routes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
return $default(_that.schemaVersion,_that.configurationVersion,_that.generatedAt,_that.currentUser,_that.workflows,_that.routes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_schemaVersion, toJson: SessionConfiguration._write_schemaVersion)  int schemaVersion, @JsonKey(required: true, disallowNullValue: true)  String configurationVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_generatedAt, toJson: SessionConfiguration._write_generatedAt)  DateTime generatedAt, @JsonKey(required: true, disallowNullValue: true)  CurrentUser currentUser, @JsonKey(required: true, disallowNullValue: true)  List<WorkflowDefinition> workflows, @JsonKey(required: true, disallowNullValue: true)  List<RouteDefinition> routes)  $default,) {final _that = this;
switch (_that) {
case _SessionConfiguration():
return $default(_that.schemaVersion,_that.configurationVersion,_that.generatedAt,_that.currentUser,_that.workflows,_that.routes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_schemaVersion, toJson: SessionConfiguration._write_schemaVersion)  int schemaVersion, @JsonKey(required: true, disallowNullValue: true)  String configurationVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_generatedAt, toJson: SessionConfiguration._write_generatedAt)  DateTime generatedAt, @JsonKey(required: true, disallowNullValue: true)  CurrentUser currentUser, @JsonKey(required: true, disallowNullValue: true)  List<WorkflowDefinition> workflows, @JsonKey(required: true, disallowNullValue: true)  List<RouteDefinition> routes)?  $default,) {final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
return $default(_that.schemaVersion,_that.configurationVersion,_that.generatedAt,_that.currentUser,_that.workflows,_that.routes);case _:
  return null;

}
}

}

/// @nodoc


class _SessionConfiguration extends SessionConfiguration {
  const _SessionConfiguration({@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_schemaVersion, toJson: SessionConfiguration._write_schemaVersion) required this.schemaVersion, @JsonKey(required: true, disallowNullValue: true) required this.configurationVersion, @JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_generatedAt, toJson: SessionConfiguration._write_generatedAt) required this.generatedAt, @JsonKey(required: true, disallowNullValue: true) required this.currentUser, @JsonKey(required: true, disallowNullValue: true) required  List<WorkflowDefinition> workflows, @JsonKey(required: true, disallowNullValue: true) required  List<RouteDefinition> routes}): _workflows = workflows,_routes = routes,super(schemaVersion: schemaVersion, configurationVersion: configurationVersion, generatedAt: generatedAt, currentUser: currentUser, workflows: workflows, routes: routes);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_schemaVersion, toJson: SessionConfiguration._write_schemaVersion) final  int schemaVersion;
@override@JsonKey(required: true, disallowNullValue: true) final  String configurationVersion;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_generatedAt, toJson: SessionConfiguration._write_generatedAt) final  DateTime generatedAt;
@override@JsonKey(required: true, disallowNullValue: true) final  CurrentUser currentUser;
 final  List<WorkflowDefinition> _workflows;
@override@JsonKey(required: true, disallowNullValue: true) List<WorkflowDefinition> get workflows {
  if (_workflows is EqualUnmodifiableListView) return _workflows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workflows);
}

 final  List<RouteDefinition> _routes;
@override@JsonKey(required: true, disallowNullValue: true) List<RouteDefinition> get routes {
  if (_routes is EqualUnmodifiableListView) return _routes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_routes);
}


/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionConfigurationCopyWith<_SessionConfiguration> get copyWith => __$SessionConfigurationCopyWithImpl<_SessionConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionConfiguration&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.configurationVersion, configurationVersion) || other.configurationVersion == configurationVersion)&&(identical(other.generatedAt, generatedAt) || other.generatedAt == generatedAt)&&(identical(other.currentUser, currentUser) || other.currentUser == currentUser)&&const DeepCollectionEquality().equals(other.workflows, _workflows)&&const DeepCollectionEquality().equals(other.routes, _routes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,configurationVersion,generatedAt,currentUser,const DeepCollectionEquality().hash(_workflows),const DeepCollectionEquality().hash(_routes));
}

@override
String toString() {
    return 'SessionConfiguration(schemaVersion: $schemaVersion, configurationVersion: $configurationVersion, generatedAt: $generatedAt, currentUser: $currentUser, workflows: $workflows, routes: $routes)';
}


}

/// @nodoc
abstract mixin class _$SessionConfigurationCopyWith<$Res> implements $SessionConfigurationCopyWith<$Res> {
  factory _$SessionConfigurationCopyWith(_SessionConfiguration value, $Res Function(_SessionConfiguration) _then) = __$SessionConfigurationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_schemaVersion, toJson: SessionConfiguration._write_schemaVersion) int schemaVersion,@JsonKey(required: true, disallowNullValue: true) String configurationVersion,@JsonKey(required: true, disallowNullValue: true, fromJson: SessionConfiguration._read_generatedAt, toJson: SessionConfiguration._write_generatedAt) DateTime generatedAt,@JsonKey(required: true, disallowNullValue: true) CurrentUser currentUser,@JsonKey(required: true, disallowNullValue: true) List<WorkflowDefinition> workflows,@JsonKey(required: true, disallowNullValue: true) List<RouteDefinition> routes
});


@override $CurrentUserCopyWith<$Res> get currentUser;

}
/// @nodoc
class __$SessionConfigurationCopyWithImpl<$Res>
    implements _$SessionConfigurationCopyWith<$Res> {
  __$SessionConfigurationCopyWithImpl(this._self, this._then);

  final _SessionConfiguration _self;
  final $Res Function(_SessionConfiguration) _then;

/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? configurationVersion = null,Object? generatedAt = null,Object? currentUser = null,Object? workflows = null,Object? routes = null,}) {
  return _then(_SessionConfiguration(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,generatedAt: null == generatedAt ? _self.generatedAt : generatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,currentUser: null == currentUser ? _self.currentUser : currentUser // ignore: cast_nullable_to_non_nullable
as CurrentUser,workflows: null == workflows ? _self._workflows : workflows // ignore: cast_nullable_to_non_nullable
as List<WorkflowDefinition>,routes: null == routes ? _self._routes : routes // ignore: cast_nullable_to_non_nullable
as List<RouteDefinition>,
  ));
}

/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentUserCopyWith<$Res> get currentUser {
  
  return $CurrentUserCopyWith<$Res>(_self.currentUser, (value) {
    return _then(_self.copyWith(currentUser: value));
  });
}
}

// dart format on
