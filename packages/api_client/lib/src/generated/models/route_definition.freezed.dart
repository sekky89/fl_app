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

 TechnicalId get routeId; TechnicalId get screenId; String get path; RouteDefinitionPresentation get presentation; RouteDefinitionScope get scope; TechnicalId? get parentRouteId;
/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RouteDefinitionCopyWith<RouteDefinition> get copyWith => _$RouteDefinitionCopyWithImpl<RouteDefinition>(this as RouteDefinition, _$identity);

  /// Serializes this RouteDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RouteDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RouteDefinition&&(identical(other.routeId, _this.routeId) || other.routeId == _this.routeId)&&(identical(other.screenId, _this.screenId) || other.screenId == _this.screenId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.presentation, _this.presentation) || other.presentation == _this.presentation)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.parentRouteId, _this.parentRouteId) || other.parentRouteId == _this.parentRouteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RouteDefinition;
  return Object.hash(runtimeType,_this.routeId,_this.screenId,_this.path,_this.presentation,_this.scope,_this.parentRouteId);
}

@override
String toString() {
  final _this = this as RouteDefinition;
  return 'RouteDefinition(routeId: ${_this.routeId}, screenId: ${_this.screenId}, path: ${_this.path}, presentation: ${_this.presentation}, scope: ${_this.scope}, parentRouteId: ${_this.parentRouteId})';
}


}

/// @nodoc
abstract mixin class $RouteDefinitionCopyWith<$Res>  {
  factory $RouteDefinitionCopyWith(RouteDefinition value, $Res Function(RouteDefinition) _then) = _$RouteDefinitionCopyWithImpl;
@useResult
$Res call({
 TechnicalId routeId, TechnicalId screenId, String path, RouteDefinitionPresentation presentation, RouteDefinitionScope scope, TechnicalId? parentRouteId
});




}
/// @nodoc
class _$RouteDefinitionCopyWithImpl<$Res>
    implements $RouteDefinitionCopyWith<$Res> {
  _$RouteDefinitionCopyWithImpl(this._self, this._then);

  final RouteDefinition _self;
  final $Res Function(RouteDefinition) _then;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routeId = null,Object? screenId = null,Object? path = null,Object? presentation = null,Object? scope = null,Object? parentRouteId = freezed,}) {
  return _then(RouteDefinition(
routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,presentation: null == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as RouteDefinitionPresentation,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RouteDefinitionScope,parentRouteId: freezed == parentRouteId ? _self.parentRouteId : parentRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId?,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TechnicalId routeId,  TechnicalId screenId,  String path,  RouteDefinitionPresentation presentation,  RouteDefinitionScope scope,  TechnicalId? parentRouteId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
return $default(_that.routeId,_that.screenId,_that.path,_that.presentation,_that.scope,_that.parentRouteId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TechnicalId routeId,  TechnicalId screenId,  String path,  RouteDefinitionPresentation presentation,  RouteDefinitionScope scope,  TechnicalId? parentRouteId)  $default,) {final _that = this;
switch (_that) {
case _RouteDefinition():
return $default(_that.routeId,_that.screenId,_that.path,_that.presentation,_that.scope,_that.parentRouteId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TechnicalId routeId,  TechnicalId screenId,  String path,  RouteDefinitionPresentation presentation,  RouteDefinitionScope scope,  TechnicalId? parentRouteId)?  $default,) {final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
return $default(_that.routeId,_that.screenId,_that.path,_that.presentation,_that.scope,_that.parentRouteId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RouteDefinition implements RouteDefinition {
  const _RouteDefinition({required this.routeId, required this.screenId, required this.path, required this.presentation, required this.scope, this.parentRouteId});
  factory _RouteDefinition.fromJson(Map<String, dynamic> json) => _$RouteDefinitionFromJson(json);

@override final  TechnicalId routeId;
@override final  TechnicalId screenId;
@override final  String path;
@override final  RouteDefinitionPresentation presentation;
@override final  RouteDefinitionScope scope;
@override final  TechnicalId? parentRouteId;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RouteDefinitionCopyWith<_RouteDefinition> get copyWith => __$RouteDefinitionCopyWithImpl<_RouteDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RouteDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RouteDefinition&&(identical(other.routeId, routeId) || other.routeId == routeId)&&(identical(other.screenId, screenId) || other.screenId == screenId)&&(identical(other.path, path) || other.path == path)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.parentRouteId, parentRouteId) || other.parentRouteId == parentRouteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,routeId,screenId,path,presentation,scope,parentRouteId);
}

@override
String toString() {
    return 'RouteDefinition(routeId: $routeId, screenId: $screenId, path: $path, presentation: $presentation, scope: $scope, parentRouteId: $parentRouteId)';
}


}

/// @nodoc
abstract mixin class _$RouteDefinitionCopyWith<$Res> implements $RouteDefinitionCopyWith<$Res> {
  factory _$RouteDefinitionCopyWith(_RouteDefinition value, $Res Function(_RouteDefinition) _then) = __$RouteDefinitionCopyWithImpl;
@override @useResult
$Res call({
 TechnicalId routeId, TechnicalId screenId, String path, RouteDefinitionPresentation presentation, RouteDefinitionScope scope, TechnicalId? parentRouteId
});




}
/// @nodoc
class __$RouteDefinitionCopyWithImpl<$Res>
    implements _$RouteDefinitionCopyWith<$Res> {
  __$RouteDefinitionCopyWithImpl(this._self, this._then);

  final _RouteDefinition _self;
  final $Res Function(_RouteDefinition) _then;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routeId = null,Object? screenId = null,Object? path = null,Object? presentation = null,Object? scope = null,Object? parentRouteId = freezed,}) {
  return _then(_RouteDefinition(
routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,presentation: null == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as RouteDefinitionPresentation,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RouteDefinitionScope,parentRouteId: freezed == parentRouteId ? _self.parentRouteId : parentRouteId // ignore: cast_nullable_to_non_nullable
as TechnicalId?,
  ));
}


}

// dart format on
