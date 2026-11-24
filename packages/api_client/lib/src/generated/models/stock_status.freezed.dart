// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockStatus {


/// Create a copy of StockStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockStatusCopyWith<StockStatus> get copyWith => _$StockStatusCopyWithImpl<StockStatus>(this as StockStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockStatus&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as StockStatus;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as StockStatus;
  return 'StockStatus(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $StockStatusCopyWith<$Res>  {
  factory $StockStatusCopyWith(StockStatus value, $Res Function(StockStatus) _then) = _$StockStatusCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockStatus._read_id, toJson: StockStatus._write_id) int id
});




}
/// @nodoc
class _$StockStatusCopyWithImpl<$Res>
    implements $StockStatusCopyWith<$Res> {
  _$StockStatusCopyWithImpl(this._self, this._then);

  final StockStatus _self;
  final $Res Function(StockStatus) _then;

/// Create a copy of StockStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(StockStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StockStatus].
extension StockStatusPatterns on StockStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockStatus value)  $default,){
final _that = this;
switch (_that) {
case _StockStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockStatus value)?  $default,){
final _that = this;
switch (_that) {
case _StockStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockStatus._read_id, toJson: StockStatus._write_id)  int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockStatus() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockStatus._read_id, toJson: StockStatus._write_id)  int id)  $default,) {final _that = this;
switch (_that) {
case _StockStatus():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockStatus._read_id, toJson: StockStatus._write_id)  int id)?  $default,) {final _that = this;
switch (_that) {
case _StockStatus() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _StockStatus extends StockStatus {
  const _StockStatus({@JsonKey(required: true, disallowNullValue: true, fromJson: StockStatus._read_id, toJson: StockStatus._write_id) required this.id}): super(id: id);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockStatus._read_id, toJson: StockStatus._write_id) final  int id;

/// Create a copy of StockStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockStatusCopyWith<_StockStatus> get copyWith => __$StockStatusCopyWithImpl<_StockStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockStatus&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'StockStatus(id: $id)';
}


}

/// @nodoc
abstract mixin class _$StockStatusCopyWith<$Res> implements $StockStatusCopyWith<$Res> {
  factory _$StockStatusCopyWith(_StockStatus value, $Res Function(_StockStatus) _then) = __$StockStatusCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockStatus._read_id, toJson: StockStatus._write_id) int id
});




}
/// @nodoc
class __$StockStatusCopyWithImpl<$Res>
    implements _$StockStatusCopyWith<$Res> {
  __$StockStatusCopyWithImpl(this._self, this._then);

  final _StockStatus _self;
  final $Res Function(_StockStatus) _then;

/// Create a copy of StockStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_StockStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
