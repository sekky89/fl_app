// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_movement_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockMovementDetail {


/// Create a copy of StockMovementDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockMovementDetailCopyWith<StockMovementDetail> get copyWith => _$StockMovementDetailCopyWithImpl<StockMovementDetail>(this as StockMovementDetail, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockMovementDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockMovementDetail&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as StockMovementDetail;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as StockMovementDetail;
  return 'StockMovementDetail(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $StockMovementDetailCopyWith<$Res>  {
  factory $StockMovementDetailCopyWith(StockMovementDetail value, $Res Function(StockMovementDetail) _then) = _$StockMovementDetailCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockMovementDetail._read_id, toJson: StockMovementDetail._write_id) int id
});




}
/// @nodoc
class _$StockMovementDetailCopyWithImpl<$Res>
    implements $StockMovementDetailCopyWith<$Res> {
  _$StockMovementDetailCopyWithImpl(this._self, this._then);

  final StockMovementDetail _self;
  final $Res Function(StockMovementDetail) _then;

/// Create a copy of StockMovementDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(StockMovementDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StockMovementDetail].
extension StockMovementDetailPatterns on StockMovementDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockMovementDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockMovementDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockMovementDetail value)  $default,){
final _that = this;
switch (_that) {
case _StockMovementDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockMovementDetail value)?  $default,){
final _that = this;
switch (_that) {
case _StockMovementDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockMovementDetail._read_id, toJson: StockMovementDetail._write_id)  int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockMovementDetail() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockMovementDetail._read_id, toJson: StockMovementDetail._write_id)  int id)  $default,) {final _that = this;
switch (_that) {
case _StockMovementDetail():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: StockMovementDetail._read_id, toJson: StockMovementDetail._write_id)  int id)?  $default,) {final _that = this;
switch (_that) {
case _StockMovementDetail() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _StockMovementDetail extends StockMovementDetail {
  const _StockMovementDetail({@JsonKey(required: true, disallowNullValue: true, fromJson: StockMovementDetail._read_id, toJson: StockMovementDetail._write_id) required this.id}): super(id: id);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: StockMovementDetail._read_id, toJson: StockMovementDetail._write_id) final  int id;

/// Create a copy of StockMovementDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockMovementDetailCopyWith<_StockMovementDetail> get copyWith => __$StockMovementDetailCopyWithImpl<_StockMovementDetail>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockMovementDetail&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'StockMovementDetail(id: $id)';
}


}

/// @nodoc
abstract mixin class _$StockMovementDetailCopyWith<$Res> implements $StockMovementDetailCopyWith<$Res> {
  factory _$StockMovementDetailCopyWith(_StockMovementDetail value, $Res Function(_StockMovementDetail) _then) = __$StockMovementDetailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: StockMovementDetail._read_id, toJson: StockMovementDetail._write_id) int id
});




}
/// @nodoc
class __$StockMovementDetailCopyWithImpl<$Res>
    implements _$StockMovementDetailCopyWith<$Res> {
  __$StockMovementDetailCopyWithImpl(this._self, this._then);

  final _StockMovementDetail _self;
  final $Res Function(_StockMovementDetail) _then;

/// Create a copy of StockMovementDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_StockMovementDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
