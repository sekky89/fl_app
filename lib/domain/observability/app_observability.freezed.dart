// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_observability.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLogContext {

 LogOperationId? get operationId;
/// Create a copy of AppLogContext
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLogContextCopyWith<AppLogContext> get copyWith => _$AppLogContextCopyWithImpl<AppLogContext>(this as AppLogContext, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppLogContext;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLogContext&&const DeepCollectionEquality().equals(other.attributes, _this.attributes)&&(identical(other.operationId, _this.operationId) || other.operationId == _this.operationId));
}


@override
int get hashCode {
  final _this = this as AppLogContext;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.attributes),_this.operationId);
}

@override
String toString() {
  final _this = this as AppLogContext;
  return 'AppLogContext(attributes: ${_this.attributes}, operationId: ${_this.operationId})';
}


}

/// @nodoc
abstract mixin class $AppLogContextCopyWith<$Res>  {
  factory $AppLogContextCopyWith(AppLogContext value, $Res Function(AppLogContext) _then) = _$AppLogContextCopyWithImpl;
@useResult
$Res call({
 LogOperationId? operationId, Map<String, String> attributes
});




}
/// @nodoc
class _$AppLogContextCopyWithImpl<$Res>
    implements $AppLogContextCopyWith<$Res> {
  _$AppLogContextCopyWithImpl(this._self, this._then);

  final AppLogContext _self;
  final $Res Function(AppLogContext) _then;

/// Create a copy of AppLogContext
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? operationId = freezed,Object? attributes = null,}) {
  return _then(AppLogContext(
operationId: freezed == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as LogOperationId?,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AppLogContext].
extension AppLogContextPatterns on AppLogContext {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLogContext value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLogContext() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLogContext value)  $default,){
final _that = this;
switch (_that) {
case _AppLogContext():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLogContext value)?  $default,){
final _that = this;
switch (_that) {
case _AppLogContext() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogOperationId? operationId,  Map<String, String> attributes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLogContext() when $default != null:
return $default(_that.operationId,_that.attributes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogOperationId? operationId,  Map<String, String> attributes)  $default,) {final _that = this;
switch (_that) {
case _AppLogContext():
return $default(_that.operationId,_that.attributes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogOperationId? operationId,  Map<String, String> attributes)?  $default,) {final _that = this;
switch (_that) {
case _AppLogContext() when $default != null:
return $default(_that.operationId,_that.attributes);case _:
  return null;

}
}

}

/// @nodoc


class _AppLogContext extends AppLogContext {
   _AppLogContext({this.operationId,  Map<String, String> attributes = const {}}): super._(attributes: attributes);
  

@override final  LogOperationId? operationId;

/// Create a copy of AppLogContext
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLogContextCopyWith<_AppLogContext> get copyWith => __$AppLogContextCopyWithImpl<_AppLogContext>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLogContext&&(identical(other.operationId, operationId) || other.operationId == operationId)&&const DeepCollectionEquality().equals(other.attributes, attributes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,operationId,const DeepCollectionEquality().hash(attributes));
}

@override
String toString() {
    return 'AppLogContext(operationId: $operationId, attributes: $attributes)';
}


}

/// @nodoc
abstract mixin class _$AppLogContextCopyWith<$Res> implements $AppLogContextCopyWith<$Res> {
  factory _$AppLogContextCopyWith(_AppLogContext value, $Res Function(_AppLogContext) _then) = __$AppLogContextCopyWithImpl;
@override @useResult
$Res call({
 LogOperationId? operationId, Map<String, String> attributes
});




}
/// @nodoc
class __$AppLogContextCopyWithImpl<$Res>
    implements _$AppLogContextCopyWith<$Res> {
  __$AppLogContextCopyWithImpl(this._self, this._then);

  final _AppLogContext _self;
  final $Res Function(_AppLogContext) _then;

/// Create a copy of AppLogContext
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? operationId = freezed,Object? attributes = null,}) {
  return _then(_AppLogContext(
operationId: freezed == operationId ? _self.operationId : operationId // ignore: cast_nullable_to_non_nullable
as LogOperationId?,attributes: null == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
