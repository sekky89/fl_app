// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_inventory_count_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateInventoryCountRequest {


/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateInventoryCountRequestCopyWith<CreateInventoryCountRequest> get copyWith => _$CreateInventoryCountRequestCopyWithImpl<CreateInventoryCountRequest>(this as CreateInventoryCountRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateInventoryCountRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateInventoryCountRequest&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId));
}


@override
int get hashCode {
  final _this = this as CreateInventoryCountRequest;
  return Object.hash(runtimeType,_this.stockBalanceId);
}

@override
String toString() {
  final _this = this as CreateInventoryCountRequest;
  return 'CreateInventoryCountRequest(stockBalanceId: ${_this.stockBalanceId})';
}


}

/// @nodoc
abstract mixin class $CreateInventoryCountRequestCopyWith<$Res>  {
  factory $CreateInventoryCountRequestCopyWith(CreateInventoryCountRequest value, $Res Function(CreateInventoryCountRequest) _then) = _$CreateInventoryCountRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateInventoryCountRequest._read_stockBalanceId, toJson: CreateInventoryCountRequest._write_stockBalanceId) int stockBalanceId
});




}
/// @nodoc
class _$CreateInventoryCountRequestCopyWithImpl<$Res>
    implements $CreateInventoryCountRequestCopyWith<$Res> {
  _$CreateInventoryCountRequestCopyWithImpl(this._self, this._then);

  final CreateInventoryCountRequest _self;
  final $Res Function(CreateInventoryCountRequest) _then;

/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stockBalanceId = null,}) {
  return _then(CreateInventoryCountRequest(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateInventoryCountRequest].
extension CreateInventoryCountRequestPatterns on CreateInventoryCountRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateInventoryCountRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateInventoryCountRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateInventoryCountRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateInventoryCountRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateInventoryCountRequest._read_stockBalanceId, toJson: CreateInventoryCountRequest._write_stockBalanceId)  int stockBalanceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
return $default(_that.stockBalanceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateInventoryCountRequest._read_stockBalanceId, toJson: CreateInventoryCountRequest._write_stockBalanceId)  int stockBalanceId)  $default,) {final _that = this;
switch (_that) {
case _CreateInventoryCountRequest():
return $default(_that.stockBalanceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateInventoryCountRequest._read_stockBalanceId, toJson: CreateInventoryCountRequest._write_stockBalanceId)  int stockBalanceId)?  $default,) {final _that = this;
switch (_that) {
case _CreateInventoryCountRequest() when $default != null:
return $default(_that.stockBalanceId);case _:
  return null;

}
}

}

/// @nodoc


class _CreateInventoryCountRequest extends CreateInventoryCountRequest {
  const _CreateInventoryCountRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: CreateInventoryCountRequest._read_stockBalanceId, toJson: CreateInventoryCountRequest._write_stockBalanceId) required this.stockBalanceId}): super(stockBalanceId: stockBalanceId);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: CreateInventoryCountRequest._read_stockBalanceId, toJson: CreateInventoryCountRequest._write_stockBalanceId) final  int stockBalanceId;

/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateInventoryCountRequestCopyWith<_CreateInventoryCountRequest> get copyWith => __$CreateInventoryCountRequestCopyWithImpl<_CreateInventoryCountRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateInventoryCountRequest&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stockBalanceId);
}

@override
String toString() {
    return 'CreateInventoryCountRequest(stockBalanceId: $stockBalanceId)';
}


}

/// @nodoc
abstract mixin class _$CreateInventoryCountRequestCopyWith<$Res> implements $CreateInventoryCountRequestCopyWith<$Res> {
  factory _$CreateInventoryCountRequestCopyWith(_CreateInventoryCountRequest value, $Res Function(_CreateInventoryCountRequest) _then) = __$CreateInventoryCountRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateInventoryCountRequest._read_stockBalanceId, toJson: CreateInventoryCountRequest._write_stockBalanceId) int stockBalanceId
});




}
/// @nodoc
class __$CreateInventoryCountRequestCopyWithImpl<$Res>
    implements _$CreateInventoryCountRequestCopyWith<$Res> {
  __$CreateInventoryCountRequestCopyWithImpl(this._self, this._then);

  final _CreateInventoryCountRequest _self;
  final $Res Function(_CreateInventoryCountRequest) _then;

/// Create a copy of CreateInventoryCountRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stockBalanceId = null,}) {
  return _then(_CreateInventoryCountRequest(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
