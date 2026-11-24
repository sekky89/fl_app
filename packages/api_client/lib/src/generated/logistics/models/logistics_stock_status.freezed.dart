// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_stock_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsStockStatus {


/// Create a copy of LogisticsStockStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsStockStatusCopyWith<LogisticsStockStatus> get copyWith => _$LogisticsStockStatusCopyWithImpl<LogisticsStockStatus>(this as LogisticsStockStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsStockStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsStockStatus&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as LogisticsStockStatus;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as LogisticsStockStatus;
  return 'LogisticsStockStatus(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $LogisticsStockStatusCopyWith<$Res>  {
  factory $LogisticsStockStatusCopyWith(LogisticsStockStatus value, $Res Function(LogisticsStockStatus) _then) = _$LogisticsStockStatusCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsStockStatus._read_id, toJson: LogisticsStockStatus._write_id) int id
});




}
/// @nodoc
class _$LogisticsStockStatusCopyWithImpl<$Res>
    implements $LogisticsStockStatusCopyWith<$Res> {
  _$LogisticsStockStatusCopyWithImpl(this._self, this._then);

  final LogisticsStockStatus _self;
  final $Res Function(LogisticsStockStatus) _then;

/// Create a copy of LogisticsStockStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(LogisticsStockStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsStockStatus].
extension LogisticsStockStatusPatterns on LogisticsStockStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsStockStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsStockStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsStockStatus value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsStockStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsStockStatus value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsStockStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsStockStatus._read_id, toJson: LogisticsStockStatus._write_id)  int id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsStockStatus() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsStockStatus._read_id, toJson: LogisticsStockStatus._write_id)  int id)  $default,) {final _that = this;
switch (_that) {
case _LogisticsStockStatus():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsStockStatus._read_id, toJson: LogisticsStockStatus._write_id)  int id)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsStockStatus() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsStockStatus extends LogisticsStockStatus {
  const _LogisticsStockStatus({@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsStockStatus._read_id, toJson: LogisticsStockStatus._write_id) required this.id}): super(id: id);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsStockStatus._read_id, toJson: LogisticsStockStatus._write_id) final  int id;

/// Create a copy of LogisticsStockStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsStockStatusCopyWith<_LogisticsStockStatus> get copyWith => __$LogisticsStockStatusCopyWithImpl<_LogisticsStockStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsStockStatus&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'LogisticsStockStatus(id: $id)';
}


}

/// @nodoc
abstract mixin class _$LogisticsStockStatusCopyWith<$Res> implements $LogisticsStockStatusCopyWith<$Res> {
  factory _$LogisticsStockStatusCopyWith(_LogisticsStockStatus value, $Res Function(_LogisticsStockStatus) _then) = __$LogisticsStockStatusCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsStockStatus._read_id, toJson: LogisticsStockStatus._write_id) int id
});




}
/// @nodoc
class __$LogisticsStockStatusCopyWithImpl<$Res>
    implements _$LogisticsStockStatusCopyWith<$Res> {
  __$LogisticsStockStatusCopyWithImpl(this._self, this._then);

  final _LogisticsStockStatus _self;
  final $Res Function(_LogisticsStockStatus) _then;

/// Create a copy of LogisticsStockStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_LogisticsStockStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
