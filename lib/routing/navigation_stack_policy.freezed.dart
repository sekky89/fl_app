// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_stack_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveRouteLocation {

 String get routeName; String get matchedLocation;
/// Create a copy of ActiveRouteLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveRouteLocationCopyWith<ActiveRouteLocation> get copyWith => _$ActiveRouteLocationCopyWithImpl<ActiveRouteLocation>(this as ActiveRouteLocation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveRouteLocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveRouteLocation&&(identical(other.routeName, _this.routeName) || other.routeName == _this.routeName)&&(identical(other.matchedLocation, _this.matchedLocation) || other.matchedLocation == _this.matchedLocation));
}


@override
int get hashCode {
  final _this = this as ActiveRouteLocation;
  return Object.hash(runtimeType,_this.routeName,_this.matchedLocation);
}

@override
String toString() {
  final _this = this as ActiveRouteLocation;
  return 'ActiveRouteLocation(routeName: ${_this.routeName}, matchedLocation: ${_this.matchedLocation})';
}


}

/// @nodoc
abstract mixin class $ActiveRouteLocationCopyWith<$Res>  {
  factory $ActiveRouteLocationCopyWith(ActiveRouteLocation value, $Res Function(ActiveRouteLocation) _then) = _$ActiveRouteLocationCopyWithImpl;
@useResult
$Res call({
 String routeName, String matchedLocation
});




}
/// @nodoc
class _$ActiveRouteLocationCopyWithImpl<$Res>
    implements $ActiveRouteLocationCopyWith<$Res> {
  _$ActiveRouteLocationCopyWithImpl(this._self, this._then);

  final ActiveRouteLocation _self;
  final $Res Function(ActiveRouteLocation) _then;

/// Create a copy of ActiveRouteLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routeName = null,Object? matchedLocation = null,}) {
  return _then(ActiveRouteLocation(
routeName: null == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String,matchedLocation: null == matchedLocation ? _self.matchedLocation : matchedLocation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveRouteLocation].
extension ActiveRouteLocationPatterns on ActiveRouteLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveRouteLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveRouteLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveRouteLocation value)  $default,){
final _that = this;
switch (_that) {
case _ActiveRouteLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveRouteLocation value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveRouteLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String routeName,  String matchedLocation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveRouteLocation() when $default != null:
return $default(_that.routeName,_that.matchedLocation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String routeName,  String matchedLocation)  $default,) {final _that = this;
switch (_that) {
case _ActiveRouteLocation():
return $default(_that.routeName,_that.matchedLocation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String routeName,  String matchedLocation)?  $default,) {final _that = this;
switch (_that) {
case _ActiveRouteLocation() when $default != null:
return $default(_that.routeName,_that.matchedLocation);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveRouteLocation implements ActiveRouteLocation {
  const _ActiveRouteLocation({required this.routeName, required this.matchedLocation});
  

@override final  String routeName;
@override final  String matchedLocation;

/// Create a copy of ActiveRouteLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveRouteLocationCopyWith<_ActiveRouteLocation> get copyWith => __$ActiveRouteLocationCopyWithImpl<_ActiveRouteLocation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveRouteLocation&&(identical(other.routeName, routeName) || other.routeName == routeName)&&(identical(other.matchedLocation, matchedLocation) || other.matchedLocation == matchedLocation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,routeName,matchedLocation);
}

@override
String toString() {
    return 'ActiveRouteLocation(routeName: $routeName, matchedLocation: $matchedLocation)';
}


}

/// @nodoc
abstract mixin class _$ActiveRouteLocationCopyWith<$Res> implements $ActiveRouteLocationCopyWith<$Res> {
  factory _$ActiveRouteLocationCopyWith(_ActiveRouteLocation value, $Res Function(_ActiveRouteLocation) _then) = __$ActiveRouteLocationCopyWithImpl;
@override @useResult
$Res call({
 String routeName, String matchedLocation
});




}
/// @nodoc
class __$ActiveRouteLocationCopyWithImpl<$Res>
    implements _$ActiveRouteLocationCopyWith<$Res> {
  __$ActiveRouteLocationCopyWithImpl(this._self, this._then);

  final _ActiveRouteLocation _self;
  final $Res Function(_ActiveRouteLocation) _then;

/// Create a copy of ActiveRouteLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routeName = null,Object? matchedLocation = null,}) {
  return _then(_ActiveRouteLocation(
routeName: null == routeName ? _self.routeName : routeName // ignore: cast_nullable_to_non_nullable
as String,matchedLocation: null == matchedLocation ? _self.matchedLocation : matchedLocation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
