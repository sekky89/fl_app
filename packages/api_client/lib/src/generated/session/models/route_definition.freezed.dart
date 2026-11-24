// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'route_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RouteDefinition {


/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RouteDefinitionCopyWith<RouteDefinition> get copyWith => _$RouteDefinitionCopyWithImpl<RouteDefinition>(this as RouteDefinition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RouteDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RouteDefinition&&(identical(other.routeId, _this.routeId) || other.routeId == _this.routeId)&&(identical(other.screenId, _this.screenId) || other.screenId == _this.screenId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.parentRouteId, _this.parentRouteId) || other.parentRouteId == _this.parentRouteId)&&(identical(other.presentation, _this.presentation) || other.presentation == _this.presentation)&&(identical(other.scope, _this.scope) || other.scope == _this.scope));
}


@override
int get hashCode {
  final _this = this as RouteDefinition;
  return Object.hash(runtimeType,_this.routeId,_this.screenId,_this.path,_this.parentRouteId,_this.presentation,_this.scope);
}

@override
String toString() {
  final _this = this as RouteDefinition;
  return 'RouteDefinition(routeId: ${_this.routeId}, screenId: ${_this.screenId}, path: ${_this.path}, parentRouteId: ${_this.parentRouteId}, presentation: ${_this.presentation}, scope: ${_this.scope})';
}


}

/// @nodoc
abstract mixin class $RouteDefinitionCopyWith<$Res>  {
  factory $RouteDefinitionCopyWith(RouteDefinition value, $Res Function(RouteDefinition) _then) = _$RouteDefinitionCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, fromJson: RouteDefinition._read_routeId, toJson: RouteDefinition._write_routeId) TechnicalId routeId,@JsonKey(required: true, fromJson: RouteDefinition._read_screenId, toJson: RouteDefinition._write_screenId) TechnicalId screenId,@JsonKey(required: true, disallowNullValue: true) String path,@JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: RouteDefinition._read_parentRouteId, toJson: RouteDefinition._write_parentRouteId) TechnicalId? parentRouteId,@JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_presentation, toJson: RouteDefinition._write_presentation) RouteDefinitionPresentation presentation,@JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_scope, toJson: RouteDefinition._write_scope) RouteDefinitionScope scope
});


$TechnicalIdCopyWith<$Res> get routeId;$TechnicalIdCopyWith<$Res> get screenId;$TechnicalIdCopyWith<$Res>? get parentRouteId;

}
/// @nodoc
class _$RouteDefinitionCopyWithImpl<$Res>
    implements $RouteDefinitionCopyWith<$Res> {
  _$RouteDefinitionCopyWithImpl(this._self, this._then);

  final RouteDefinition _self;
  final $Res Function(RouteDefinition) _then;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routeId = null,Object? screenId = null,Object? path = null,Object? parentRouteId = freezed,Object? presentation = null,Object? scope = null,}) {
  return _then(RouteDefinition(
routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,parentRouteId: freezed == parentRouteId ? _self.parentRouteId : parentRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId?,presentation: null == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as RouteDefinitionPresentation,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RouteDefinitionScope,
  ));
}
/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get routeId {
  
  return $TechnicalIdCopyWith<$Res>(_self.routeId, (value) {
    return _then(_self.copyWith(routeId: value));
  });
}/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get screenId {
  
  return $TechnicalIdCopyWith<$Res>(_self.screenId, (value) {
    return _then(_self.copyWith(screenId: value));
  });
}/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res>? get parentRouteId {
    if (_self.parentRouteId == null) {
    return null;
  }

  return $TechnicalIdCopyWith<$Res>(_self.parentRouteId!, (value) {
    return _then(_self.copyWith(parentRouteId: value));
  });
}
}


/// Adds pattern-matching-related methods to [RouteDefinition].
extension RouteDefinitionPatterns on RouteDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RouteDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RouteDefinition value)  $default,){
final _that = this;
switch (_that) {
case _RouteDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RouteDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: RouteDefinition._read_routeId, toJson: RouteDefinition._write_routeId)  TechnicalId routeId, @JsonKey(required: true, fromJson: RouteDefinition._read_screenId, toJson: RouteDefinition._write_screenId)  TechnicalId screenId, @JsonKey(required: true, disallowNullValue: true)  String path, @JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: RouteDefinition._read_parentRouteId, toJson: RouteDefinition._write_parentRouteId)  TechnicalId? parentRouteId, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_presentation, toJson: RouteDefinition._write_presentation)  RouteDefinitionPresentation presentation, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_scope, toJson: RouteDefinition._write_scope)  RouteDefinitionScope scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
return $default(_that.routeId,_that.screenId,_that.path,_that.parentRouteId,_that.presentation,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: RouteDefinition._read_routeId, toJson: RouteDefinition._write_routeId)  TechnicalId routeId, @JsonKey(required: true, fromJson: RouteDefinition._read_screenId, toJson: RouteDefinition._write_screenId)  TechnicalId screenId, @JsonKey(required: true, disallowNullValue: true)  String path, @JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: RouteDefinition._read_parentRouteId, toJson: RouteDefinition._write_parentRouteId)  TechnicalId? parentRouteId, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_presentation, toJson: RouteDefinition._write_presentation)  RouteDefinitionPresentation presentation, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_scope, toJson: RouteDefinition._write_scope)  RouteDefinitionScope scope)  $default,) {final _that = this;
switch (_that) {
case _RouteDefinition():
return $default(_that.routeId,_that.screenId,_that.path,_that.parentRouteId,_that.presentation,_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, fromJson: RouteDefinition._read_routeId, toJson: RouteDefinition._write_routeId)  TechnicalId routeId, @JsonKey(required: true, fromJson: RouteDefinition._read_screenId, toJson: RouteDefinition._write_screenId)  TechnicalId screenId, @JsonKey(required: true, disallowNullValue: true)  String path, @JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: RouteDefinition._read_parentRouteId, toJson: RouteDefinition._write_parentRouteId)  TechnicalId? parentRouteId, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_presentation, toJson: RouteDefinition._write_presentation)  RouteDefinitionPresentation presentation, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_scope, toJson: RouteDefinition._write_scope)  RouteDefinitionScope scope)?  $default,) {final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
return $default(_that.routeId,_that.screenId,_that.path,_that.parentRouteId,_that.presentation,_that.scope);case _:
  return null;

}
}

}

/// @nodoc


class _RouteDefinition extends RouteDefinition {
  const _RouteDefinition({@JsonKey(required: true, fromJson: RouteDefinition._read_routeId, toJson: RouteDefinition._write_routeId) required this.routeId, @JsonKey(required: true, fromJson: RouteDefinition._read_screenId, toJson: RouteDefinition._write_screenId) required this.screenId, @JsonKey(required: true, disallowNullValue: true) required this.path, @JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: RouteDefinition._read_parentRouteId, toJson: RouteDefinition._write_parentRouteId) this.parentRouteId, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_presentation, toJson: RouteDefinition._write_presentation) required this.presentation, @JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_scope, toJson: RouteDefinition._write_scope) required this.scope}): super(routeId: routeId, screenId: screenId, path: path, parentRouteId: parentRouteId, presentation: presentation, scope: scope);
  

@override@JsonKey(required: true, fromJson: RouteDefinition._read_routeId, toJson: RouteDefinition._write_routeId) final  TechnicalId routeId;
@override@JsonKey(required: true, fromJson: RouteDefinition._read_screenId, toJson: RouteDefinition._write_screenId) final  TechnicalId screenId;
@override@JsonKey(required: true, disallowNullValue: true) final  String path;
@override@JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: RouteDefinition._read_parentRouteId, toJson: RouteDefinition._write_parentRouteId) final  TechnicalId? parentRouteId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_presentation, toJson: RouteDefinition._write_presentation) final  RouteDefinitionPresentation presentation;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_scope, toJson: RouteDefinition._write_scope) final  RouteDefinitionScope scope;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RouteDefinitionCopyWith<_RouteDefinition> get copyWith => __$RouteDefinitionCopyWithImpl<_RouteDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RouteDefinition&&(identical(other.routeId, routeId) || other.routeId == routeId)&&(identical(other.screenId, screenId) || other.screenId == screenId)&&(identical(other.path, path) || other.path == path)&&(identical(other.parentRouteId, parentRouteId) || other.parentRouteId == parentRouteId)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&(identical(other.scope, scope) || other.scope == scope));
}


@override
int get hashCode {
    return Object.hash(runtimeType,routeId,screenId,path,parentRouteId,presentation,scope);
}

@override
String toString() {
    return 'RouteDefinition(routeId: $routeId, screenId: $screenId, path: $path, parentRouteId: $parentRouteId, presentation: $presentation, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$RouteDefinitionCopyWith<$Res> implements $RouteDefinitionCopyWith<$Res> {
  factory _$RouteDefinitionCopyWith(_RouteDefinition value, $Res Function(_RouteDefinition) _then) = __$RouteDefinitionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, fromJson: RouteDefinition._read_routeId, toJson: RouteDefinition._write_routeId) TechnicalId routeId,@JsonKey(required: true, fromJson: RouteDefinition._read_screenId, toJson: RouteDefinition._write_screenId) TechnicalId screenId,@JsonKey(required: true, disallowNullValue: true) String path,@JsonKey(explicitJsonNullWhenNonNullField: true, fromJson: RouteDefinition._read_parentRouteId, toJson: RouteDefinition._write_parentRouteId) TechnicalId? parentRouteId,@JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_presentation, toJson: RouteDefinition._write_presentation) RouteDefinitionPresentation presentation,@JsonKey(required: true, disallowNullValue: true, fromJson: RouteDefinition._read_scope, toJson: RouteDefinition._write_scope) RouteDefinitionScope scope
});


@override $TechnicalIdCopyWith<$Res> get routeId;@override $TechnicalIdCopyWith<$Res> get screenId;@override $TechnicalIdCopyWith<$Res>? get parentRouteId;

}
/// @nodoc
class __$RouteDefinitionCopyWithImpl<$Res>
    implements _$RouteDefinitionCopyWith<$Res> {
  __$RouteDefinitionCopyWithImpl(this._self, this._then);

  final _RouteDefinition _self;
  final $Res Function(_RouteDefinition) _then;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routeId = null,Object? screenId = null,Object? path = null,Object? parentRouteId = freezed,Object? presentation = null,Object? scope = null,}) {
  return _then(_RouteDefinition(
routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,parentRouteId: freezed == parentRouteId ? _self.parentRouteId : parentRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId?,presentation: null == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as RouteDefinitionPresentation,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RouteDefinitionScope,
  ));
}

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get routeId {
  
  return $TechnicalIdCopyWith<$Res>(_self.routeId, (value) {
    return _then(_self.copyWith(routeId: value));
  });
}/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res> get screenId {
  
  return $TechnicalIdCopyWith<$Res>(_self.screenId, (value) {
    return _then(_self.copyWith(screenId: value));
  });
}/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TechnicalIdCopyWith<$Res>? get parentRouteId {
    if (_self.parentRouteId == null) {
    return null;
  }

  return $TechnicalIdCopyWith<$Res>(_self.parentRouteId!, (value) {
    return _then(_self.copyWith(parentRouteId: value));
  });
}
}

// dart format on
