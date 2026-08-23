// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'navigation_intent.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RouteParameter {

 String get name; String get value;
/// Create a copy of RouteParameter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RouteParameterCopyWith<RouteParameter> get copyWith => _$RouteParameterCopyWithImpl<RouteParameter>(this as RouteParameter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RouteParameter&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,name,value);

@override
String toString() {
  return 'RouteParameter(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class $RouteParameterCopyWith<$Res>  {
  factory $RouteParameterCopyWith(RouteParameter value, $Res Function(RouteParameter) _then) = _$RouteParameterCopyWithImpl;
@useResult
$Res call({
 String name, String value
});




}
/// @nodoc
class _$RouteParameterCopyWithImpl<$Res>
    implements $RouteParameterCopyWith<$Res> {
  _$RouteParameterCopyWithImpl(this._self, this._then);

  final RouteParameter _self;
  final $Res Function(RouteParameter) _then;

/// Create a copy of RouteParameter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,}) {
  return _then(RouteParameter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RouteParameter].
extension RouteParameterPatterns on RouteParameter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RouteParameter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RouteParameter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RouteParameter value)  $default,){
final _that = this;
switch (_that) {
case _RouteParameter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RouteParameter value)?  $default,){
final _that = this;
switch (_that) {
case _RouteParameter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RouteParameter() when $default != null:
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String value)  $default,) {final _that = this;
switch (_that) {
case _RouteParameter():
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String value)?  $default,) {final _that = this;
switch (_that) {
case _RouteParameter() when $default != null:
return $default(_that.name,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _RouteParameter implements RouteParameter {
  const _RouteParameter({required this.name, required this.value}): assert(name != ''),assert(value != '');
  

@override final  String name;
@override final  String value;

/// Create a copy of RouteParameter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RouteParameterCopyWith<_RouteParameter> get copyWith => __$RouteParameterCopyWithImpl<_RouteParameter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RouteParameter&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,name,value);

@override
String toString() {
  return 'RouteParameter(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class _$RouteParameterCopyWith<$Res> implements $RouteParameterCopyWith<$Res> {
  factory _$RouteParameterCopyWith(_RouteParameter value, $Res Function(_RouteParameter) _then) = __$RouteParameterCopyWithImpl;
@override @useResult
$Res call({
 String name, String value
});




}
/// @nodoc
class __$RouteParameterCopyWithImpl<$Res>
    implements _$RouteParameterCopyWith<$Res> {
  __$RouteParameterCopyWithImpl(this._self, this._then);

  final _RouteParameter _self;
  final $Res Function(_RouteParameter) _then;

/// Create a copy of RouteParameter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,}) {
  return _then(_RouteParameter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$OpenRouteNavigationIntent {

 UiEffectId get id; String get routeId; List<RouteParameter> get pathParameters; List<RouteParameter> get queryParameters;
/// Create a copy of OpenRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenRouteNavigationIntentCopyWith<OpenRouteNavigationIntent> get copyWith => _$OpenRouteNavigationIntentCopyWithImpl<OpenRouteNavigationIntent>(this as OpenRouteNavigationIntent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenRouteNavigationIntent&&(identical(other.id, id) || other.id == id)&&(identical(other.routeId, routeId) || other.routeId == routeId)&&const DeepCollectionEquality().equals(other.pathParameters, pathParameters)&&const DeepCollectionEquality().equals(other.queryParameters, queryParameters));
}


@override
int get hashCode => Object.hash(runtimeType,id,routeId,const DeepCollectionEquality().hash(pathParameters),const DeepCollectionEquality().hash(queryParameters));

@override
String toString() {
  return 'OpenRouteNavigationIntent(id: $id, routeId: $routeId, pathParameters: $pathParameters, queryParameters: $queryParameters)';
}


}

/// @nodoc
abstract mixin class $OpenRouteNavigationIntentCopyWith<$Res>  {
  factory $OpenRouteNavigationIntentCopyWith(OpenRouteNavigationIntent value, $Res Function(OpenRouteNavigationIntent) _then) = _$OpenRouteNavigationIntentCopyWithImpl;
@useResult
$Res call({
 UiEffectId id, String routeId, List<RouteParameter> pathParameters, List<RouteParameter> queryParameters
});




}
/// @nodoc
class _$OpenRouteNavigationIntentCopyWithImpl<$Res>
    implements $OpenRouteNavigationIntentCopyWith<$Res> {
  _$OpenRouteNavigationIntentCopyWithImpl(this._self, this._then);

  final OpenRouteNavigationIntent _self;
  final $Res Function(OpenRouteNavigationIntent) _then;

/// Create a copy of OpenRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? routeId = null,Object? pathParameters = null,Object? queryParameters = null,}) {
  return _then(OpenRouteNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as String,pathParameters: null == pathParameters ? _self.pathParameters : pathParameters // ignore: cast_nullable_to_non_nullable
as List<RouteParameter>,queryParameters: null == queryParameters ? _self.queryParameters : queryParameters // ignore: cast_nullable_to_non_nullable
as List<RouteParameter>,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenRouteNavigationIntent].
extension OpenRouteNavigationIntentPatterns on OpenRouteNavigationIntent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenRouteNavigationIntent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenRouteNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenRouteNavigationIntent value)  $default,){
final _that = this;
switch (_that) {
case _OpenRouteNavigationIntent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenRouteNavigationIntent value)?  $default,){
final _that = this;
switch (_that) {
case _OpenRouteNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UiEffectId id,  String routeId,  List<RouteParameter> pathParameters,  List<RouteParameter> queryParameters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenRouteNavigationIntent() when $default != null:
return $default(_that.id,_that.routeId,_that.pathParameters,_that.queryParameters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UiEffectId id,  String routeId,  List<RouteParameter> pathParameters,  List<RouteParameter> queryParameters)  $default,) {final _that = this;
switch (_that) {
case _OpenRouteNavigationIntent():
return $default(_that.id,_that.routeId,_that.pathParameters,_that.queryParameters);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UiEffectId id,  String routeId,  List<RouteParameter> pathParameters,  List<RouteParameter> queryParameters)?  $default,) {final _that = this;
switch (_that) {
case _OpenRouteNavigationIntent() when $default != null:
return $default(_that.id,_that.routeId,_that.pathParameters,_that.queryParameters);case _:
  return null;

}
}

}

/// @nodoc


class _OpenRouteNavigationIntent extends OpenRouteNavigationIntent {
   _OpenRouteNavigationIntent({required this.id, required this.routeId,  List<RouteParameter> pathParameters = const [],  List<RouteParameter> queryParameters = const []}): assert(routeId != ''),assert(_hasUniqueNames(pathParameters)),assert(_hasUniqueNames(queryParameters)),_pathParameters = pathParameters,_queryParameters = queryParameters,super._();
  

@override final  UiEffectId id;
@override final  String routeId;
 final  List<RouteParameter> _pathParameters;
@override@JsonKey() List<RouteParameter> get pathParameters {
  if (_pathParameters is EqualUnmodifiableListView) return _pathParameters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pathParameters);
}

 final  List<RouteParameter> _queryParameters;
@override@JsonKey() List<RouteParameter> get queryParameters {
  if (_queryParameters is EqualUnmodifiableListView) return _queryParameters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queryParameters);
}


/// Create a copy of OpenRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenRouteNavigationIntentCopyWith<_OpenRouteNavigationIntent> get copyWith => __$OpenRouteNavigationIntentCopyWithImpl<_OpenRouteNavigationIntent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenRouteNavigationIntent&&(identical(other.id, id) || other.id == id)&&(identical(other.routeId, routeId) || other.routeId == routeId)&&const DeepCollectionEquality().equals(other._pathParameters, _pathParameters)&&const DeepCollectionEquality().equals(other._queryParameters, _queryParameters));
}


@override
int get hashCode => Object.hash(runtimeType,id,routeId,const DeepCollectionEquality().hash(_pathParameters),const DeepCollectionEquality().hash(_queryParameters));

@override
String toString() {
  return 'OpenRouteNavigationIntent(id: $id, routeId: $routeId, pathParameters: $pathParameters, queryParameters: $queryParameters)';
}


}

/// @nodoc
abstract mixin class _$OpenRouteNavigationIntentCopyWith<$Res> implements $OpenRouteNavigationIntentCopyWith<$Res> {
  factory _$OpenRouteNavigationIntentCopyWith(_OpenRouteNavigationIntent value, $Res Function(_OpenRouteNavigationIntent) _then) = __$OpenRouteNavigationIntentCopyWithImpl;
@override @useResult
$Res call({
 UiEffectId id, String routeId, List<RouteParameter> pathParameters, List<RouteParameter> queryParameters
});




}
/// @nodoc
class __$OpenRouteNavigationIntentCopyWithImpl<$Res>
    implements _$OpenRouteNavigationIntentCopyWith<$Res> {
  __$OpenRouteNavigationIntentCopyWithImpl(this._self, this._then);

  final _OpenRouteNavigationIntent _self;
  final $Res Function(_OpenRouteNavigationIntent) _then;

/// Create a copy of OpenRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? routeId = null,Object? pathParameters = null,Object? queryParameters = null,}) {
  return _then(_OpenRouteNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as String,pathParameters: null == pathParameters ? _self._pathParameters : pathParameters // ignore: cast_nullable_to_non_nullable
as List<RouteParameter>,queryParameters: null == queryParameters ? _self._queryParameters : queryParameters // ignore: cast_nullable_to_non_nullable
as List<RouteParameter>,
  ));
}


}

/// @nodoc
mixin _$BackNavigationIntent {

 UiEffectId get id;
/// Create a copy of BackNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackNavigationIntentCopyWith<BackNavigationIntent> get copyWith => _$BackNavigationIntentCopyWithImpl<BackNavigationIntent>(this as BackNavigationIntent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackNavigationIntent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'BackNavigationIntent(id: $id)';
}


}

/// @nodoc
abstract mixin class $BackNavigationIntentCopyWith<$Res>  {
  factory $BackNavigationIntentCopyWith(BackNavigationIntent value, $Res Function(BackNavigationIntent) _then) = _$BackNavigationIntentCopyWithImpl;
@useResult
$Res call({
 UiEffectId id
});




}
/// @nodoc
class _$BackNavigationIntentCopyWithImpl<$Res>
    implements $BackNavigationIntentCopyWith<$Res> {
  _$BackNavigationIntentCopyWithImpl(this._self, this._then);

  final BackNavigationIntent _self;
  final $Res Function(BackNavigationIntent) _then;

/// Create a copy of BackNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(BackNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,
  ));
}

}


/// Adds pattern-matching-related methods to [BackNavigationIntent].
extension BackNavigationIntentPatterns on BackNavigationIntent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackNavigationIntent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackNavigationIntent value)  $default,){
final _that = this;
switch (_that) {
case _BackNavigationIntent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackNavigationIntent value)?  $default,){
final _that = this;
switch (_that) {
case _BackNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UiEffectId id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackNavigationIntent() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UiEffectId id)  $default,) {final _that = this;
switch (_that) {
case _BackNavigationIntent():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UiEffectId id)?  $default,) {final _that = this;
switch (_that) {
case _BackNavigationIntent() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _BackNavigationIntent extends BackNavigationIntent {
  const _BackNavigationIntent({required this.id}): super._();
  

@override final  UiEffectId id;

/// Create a copy of BackNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackNavigationIntentCopyWith<_BackNavigationIntent> get copyWith => __$BackNavigationIntentCopyWithImpl<_BackNavigationIntent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackNavigationIntent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'BackNavigationIntent(id: $id)';
}


}

/// @nodoc
abstract mixin class _$BackNavigationIntentCopyWith<$Res> implements $BackNavigationIntentCopyWith<$Res> {
  factory _$BackNavigationIntentCopyWith(_BackNavigationIntent value, $Res Function(_BackNavigationIntent) _then) = __$BackNavigationIntentCopyWithImpl;
@override @useResult
$Res call({
 UiEffectId id
});




}
/// @nodoc
class __$BackNavigationIntentCopyWithImpl<$Res>
    implements _$BackNavigationIntentCopyWith<$Res> {
  __$BackNavigationIntentCopyWithImpl(this._self, this._then);

  final _BackNavigationIntent _self;
  final $Res Function(_BackNavigationIntent) _then;

/// Create a copy of BackNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_BackNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,
  ));
}


}

/// @nodoc
mixin _$ResetToSessionRootNavigationIntent {

 UiEffectId get id;
/// Create a copy of ResetToSessionRootNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetToSessionRootNavigationIntentCopyWith<ResetToSessionRootNavigationIntent> get copyWith => _$ResetToSessionRootNavigationIntentCopyWithImpl<ResetToSessionRootNavigationIntent>(this as ResetToSessionRootNavigationIntent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetToSessionRootNavigationIntent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ResetToSessionRootNavigationIntent(id: $id)';
}


}

/// @nodoc
abstract mixin class $ResetToSessionRootNavigationIntentCopyWith<$Res>  {
  factory $ResetToSessionRootNavigationIntentCopyWith(ResetToSessionRootNavigationIntent value, $Res Function(ResetToSessionRootNavigationIntent) _then) = _$ResetToSessionRootNavigationIntentCopyWithImpl;
@useResult
$Res call({
 UiEffectId id
});




}
/// @nodoc
class _$ResetToSessionRootNavigationIntentCopyWithImpl<$Res>
    implements $ResetToSessionRootNavigationIntentCopyWith<$Res> {
  _$ResetToSessionRootNavigationIntentCopyWithImpl(this._self, this._then);

  final ResetToSessionRootNavigationIntent _self;
  final $Res Function(ResetToSessionRootNavigationIntent) _then;

/// Create a copy of ResetToSessionRootNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(ResetToSessionRootNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetToSessionRootNavigationIntent].
extension ResetToSessionRootNavigationIntentPatterns on ResetToSessionRootNavigationIntent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetToSessionRootNavigationIntent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetToSessionRootNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetToSessionRootNavigationIntent value)  $default,){
final _that = this;
switch (_that) {
case _ResetToSessionRootNavigationIntent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetToSessionRootNavigationIntent value)?  $default,){
final _that = this;
switch (_that) {
case _ResetToSessionRootNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UiEffectId id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetToSessionRootNavigationIntent() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UiEffectId id)  $default,) {final _that = this;
switch (_that) {
case _ResetToSessionRootNavigationIntent():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UiEffectId id)?  $default,) {final _that = this;
switch (_that) {
case _ResetToSessionRootNavigationIntent() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _ResetToSessionRootNavigationIntent extends ResetToSessionRootNavigationIntent {
  const _ResetToSessionRootNavigationIntent({required this.id}): super._();
  

@override final  UiEffectId id;

/// Create a copy of ResetToSessionRootNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetToSessionRootNavigationIntentCopyWith<_ResetToSessionRootNavigationIntent> get copyWith => __$ResetToSessionRootNavigationIntentCopyWithImpl<_ResetToSessionRootNavigationIntent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetToSessionRootNavigationIntent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ResetToSessionRootNavigationIntent(id: $id)';
}


}

/// @nodoc
abstract mixin class _$ResetToSessionRootNavigationIntentCopyWith<$Res> implements $ResetToSessionRootNavigationIntentCopyWith<$Res> {
  factory _$ResetToSessionRootNavigationIntentCopyWith(_ResetToSessionRootNavigationIntent value, $Res Function(_ResetToSessionRootNavigationIntent) _then) = __$ResetToSessionRootNavigationIntentCopyWithImpl;
@override @useResult
$Res call({
 UiEffectId id
});




}
/// @nodoc
class __$ResetToSessionRootNavigationIntentCopyWithImpl<$Res>
    implements _$ResetToSessionRootNavigationIntentCopyWith<$Res> {
  __$ResetToSessionRootNavigationIntentCopyWithImpl(this._self, this._then);

  final _ResetToSessionRootNavigationIntent _self;
  final $Res Function(_ResetToSessionRootNavigationIntent) _then;

/// Create a copy of ResetToSessionRootNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_ResetToSessionRootNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,
  ));
}


}

/// @nodoc
mixin _$OpenDebugRouteNavigationIntent {

 UiEffectId get id; DebugNavigationTarget get target;
/// Create a copy of OpenDebugRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenDebugRouteNavigationIntentCopyWith<OpenDebugRouteNavigationIntent> get copyWith => _$OpenDebugRouteNavigationIntentCopyWithImpl<OpenDebugRouteNavigationIntent>(this as OpenDebugRouteNavigationIntent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenDebugRouteNavigationIntent&&(identical(other.id, id) || other.id == id)&&(identical(other.target, target) || other.target == target));
}


@override
int get hashCode => Object.hash(runtimeType,id,target);

@override
String toString() {
  return 'OpenDebugRouteNavigationIntent(id: $id, target: $target)';
}


}

/// @nodoc
abstract mixin class $OpenDebugRouteNavigationIntentCopyWith<$Res>  {
  factory $OpenDebugRouteNavigationIntentCopyWith(OpenDebugRouteNavigationIntent value, $Res Function(OpenDebugRouteNavigationIntent) _then) = _$OpenDebugRouteNavigationIntentCopyWithImpl;
@useResult
$Res call({
 UiEffectId id, DebugNavigationTarget target
});




}
/// @nodoc
class _$OpenDebugRouteNavigationIntentCopyWithImpl<$Res>
    implements $OpenDebugRouteNavigationIntentCopyWith<$Res> {
  _$OpenDebugRouteNavigationIntentCopyWithImpl(this._self, this._then);

  final OpenDebugRouteNavigationIntent _self;
  final $Res Function(OpenDebugRouteNavigationIntent) _then;

/// Create a copy of OpenDebugRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? target = null,}) {
  return _then(OpenDebugRouteNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as DebugNavigationTarget,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenDebugRouteNavigationIntent].
extension OpenDebugRouteNavigationIntentPatterns on OpenDebugRouteNavigationIntent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenDebugRouteNavigationIntent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenDebugRouteNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenDebugRouteNavigationIntent value)  $default,){
final _that = this;
switch (_that) {
case _OpenDebugRouteNavigationIntent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenDebugRouteNavigationIntent value)?  $default,){
final _that = this;
switch (_that) {
case _OpenDebugRouteNavigationIntent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UiEffectId id,  DebugNavigationTarget target)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenDebugRouteNavigationIntent() when $default != null:
return $default(_that.id,_that.target);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UiEffectId id,  DebugNavigationTarget target)  $default,) {final _that = this;
switch (_that) {
case _OpenDebugRouteNavigationIntent():
return $default(_that.id,_that.target);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UiEffectId id,  DebugNavigationTarget target)?  $default,) {final _that = this;
switch (_that) {
case _OpenDebugRouteNavigationIntent() when $default != null:
return $default(_that.id,_that.target);case _:
  return null;

}
}

}

/// @nodoc


class _OpenDebugRouteNavigationIntent extends OpenDebugRouteNavigationIntent {
  const _OpenDebugRouteNavigationIntent({required this.id, required this.target}): super._();
  

@override final  UiEffectId id;
@override final  DebugNavigationTarget target;

/// Create a copy of OpenDebugRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenDebugRouteNavigationIntentCopyWith<_OpenDebugRouteNavigationIntent> get copyWith => __$OpenDebugRouteNavigationIntentCopyWithImpl<_OpenDebugRouteNavigationIntent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenDebugRouteNavigationIntent&&(identical(other.id, id) || other.id == id)&&(identical(other.target, target) || other.target == target));
}


@override
int get hashCode => Object.hash(runtimeType,id,target);

@override
String toString() {
  return 'OpenDebugRouteNavigationIntent(id: $id, target: $target)';
}


}

/// @nodoc
abstract mixin class _$OpenDebugRouteNavigationIntentCopyWith<$Res> implements $OpenDebugRouteNavigationIntentCopyWith<$Res> {
  factory _$OpenDebugRouteNavigationIntentCopyWith(_OpenDebugRouteNavigationIntent value, $Res Function(_OpenDebugRouteNavigationIntent) _then) = __$OpenDebugRouteNavigationIntentCopyWithImpl;
@override @useResult
$Res call({
 UiEffectId id, DebugNavigationTarget target
});




}
/// @nodoc
class __$OpenDebugRouteNavigationIntentCopyWithImpl<$Res>
    implements _$OpenDebugRouteNavigationIntentCopyWith<$Res> {
  __$OpenDebugRouteNavigationIntentCopyWithImpl(this._self, this._then);

  final _OpenDebugRouteNavigationIntent _self;
  final $Res Function(_OpenDebugRouteNavigationIntent) _then;

/// Create a copy of OpenDebugRouteNavigationIntent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? target = null,}) {
  return _then(_OpenDebugRouteNavigationIntent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as DebugNavigationTarget,
  ));
}


}

// dart format on
