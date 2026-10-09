// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'semantic_id.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SemanticId {

 String get value;
/// Create a copy of SemanticId
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SemanticIdCopyWith<SemanticId> get copyWith => _$SemanticIdCopyWithImpl<SemanticId>(this as SemanticId, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SemanticId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SemanticId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as SemanticId;
  return Object.hash(runtimeType,_this.value);
}



}

/// @nodoc
abstract mixin class $SemanticIdCopyWith<$Res>  {
  factory $SemanticIdCopyWith(SemanticId value, $Res Function(SemanticId) _then) = _$SemanticIdCopyWithImpl;
@useResult
$Res call({
 String value
});




}
/// @nodoc
class _$SemanticIdCopyWithImpl<$Res>
    implements $SemanticIdCopyWith<$Res> {
  _$SemanticIdCopyWithImpl(this._self, this._then);

  final SemanticId _self;
  final $Res Function(SemanticId) _then;

/// Create a copy of SemanticId
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,}) {
  return _then(SemanticId(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SemanticId].
extension SemanticIdPatterns on SemanticId {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SemanticId value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SemanticId() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SemanticId value)  $default,){
final _that = this;
switch (_that) {
case _SemanticId():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SemanticId value)?  $default,){
final _that = this;
switch (_that) {
case _SemanticId() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SemanticId() when $default != null:
return $default(_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String value)  $default,) {final _that = this;
switch (_that) {
case _SemanticId():
return $default(_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String value)?  $default,) {final _that = this;
switch (_that) {
case _SemanticId() when $default != null:
return $default(_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _SemanticId extends SemanticId {
  const _SemanticId(this.value): assert(value != '', 'Semantic identifiers must be non-empty.'),super._();
  

@override final  String value;

/// Create a copy of SemanticId
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SemanticIdCopyWith<_SemanticId> get copyWith => __$SemanticIdCopyWithImpl<_SemanticId>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SemanticId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}



}

/// @nodoc
abstract mixin class _$SemanticIdCopyWith<$Res> implements $SemanticIdCopyWith<$Res> {
  factory _$SemanticIdCopyWith(_SemanticId value, $Res Function(_SemanticId) _then) = __$SemanticIdCopyWithImpl;
@override @useResult
$Res call({
 String value
});




}
/// @nodoc
class __$SemanticIdCopyWithImpl<$Res>
    implements _$SemanticIdCopyWith<$Res> {
  __$SemanticIdCopyWithImpl(this._self, this._then);

  final _SemanticId _self;
  final $Res Function(_SemanticId) _then;

/// Create a copy of SemanticId
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(_SemanticId(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
