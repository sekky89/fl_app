// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_work_order_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateWorkOrderRequest {

 int get voucherDetailId; int? get upstreamWorkOrderId; CreateWorkOrderRequestSortingMethod? get sortingMethod;
/// Create a copy of CreateWorkOrderRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateWorkOrderRequestCopyWith<CreateWorkOrderRequest> get copyWith => _$CreateWorkOrderRequestCopyWithImpl<CreateWorkOrderRequest>(this as CreateWorkOrderRequest, _$identity);

  /// Serializes this CreateWorkOrderRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateWorkOrderRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateWorkOrderRequest&&(identical(other.voucherDetailId, _this.voucherDetailId) || other.voucherDetailId == _this.voucherDetailId)&&(identical(other.upstreamWorkOrderId, _this.upstreamWorkOrderId) || other.upstreamWorkOrderId == _this.upstreamWorkOrderId)&&(identical(other.sortingMethod, _this.sortingMethod) || other.sortingMethod == _this.sortingMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateWorkOrderRequest;
  return Object.hash(runtimeType,_this.voucherDetailId,_this.upstreamWorkOrderId,_this.sortingMethod);
}

@override
String toString() {
  final _this = this as CreateWorkOrderRequest;
  return 'CreateWorkOrderRequest(voucherDetailId: ${_this.voucherDetailId}, upstreamWorkOrderId: ${_this.upstreamWorkOrderId}, sortingMethod: ${_this.sortingMethod})';
}


}

/// @nodoc
abstract mixin class $CreateWorkOrderRequestCopyWith<$Res>  {
  factory $CreateWorkOrderRequestCopyWith(CreateWorkOrderRequest value, $Res Function(CreateWorkOrderRequest) _then) = _$CreateWorkOrderRequestCopyWithImpl;
@useResult
$Res call({
 int voucherDetailId, int? upstreamWorkOrderId, CreateWorkOrderRequestSortingMethod? sortingMethod
});




}
/// @nodoc
class _$CreateWorkOrderRequestCopyWithImpl<$Res>
    implements $CreateWorkOrderRequestCopyWith<$Res> {
  _$CreateWorkOrderRequestCopyWithImpl(this._self, this._then);

  final CreateWorkOrderRequest _self;
  final $Res Function(CreateWorkOrderRequest) _then;

/// Create a copy of CreateWorkOrderRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherDetailId = null,Object? upstreamWorkOrderId = freezed,Object? sortingMethod = freezed,}) {
  return _then(CreateWorkOrderRequest(
voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,upstreamWorkOrderId: freezed == upstreamWorkOrderId ? _self.upstreamWorkOrderId : upstreamWorkOrderId // ignore: cast_nullable_to_non_nullable
as int?,sortingMethod: freezed == sortingMethod ? _self.sortingMethod : sortingMethod // ignore: cast_nullable_to_non_nullable
as CreateWorkOrderRequestSortingMethod?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateWorkOrderRequest].
extension CreateWorkOrderRequestPatterns on CreateWorkOrderRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateWorkOrderRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateWorkOrderRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateWorkOrderRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateWorkOrderRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateWorkOrderRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateWorkOrderRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int voucherDetailId,  int? upstreamWorkOrderId,  CreateWorkOrderRequestSortingMethod? sortingMethod)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateWorkOrderRequest() when $default != null:
return $default(_that.voucherDetailId,_that.upstreamWorkOrderId,_that.sortingMethod);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int voucherDetailId,  int? upstreamWorkOrderId,  CreateWorkOrderRequestSortingMethod? sortingMethod)  $default,) {final _that = this;
switch (_that) {
case _CreateWorkOrderRequest():
return $default(_that.voucherDetailId,_that.upstreamWorkOrderId,_that.sortingMethod);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int voucherDetailId,  int? upstreamWorkOrderId,  CreateWorkOrderRequestSortingMethod? sortingMethod)?  $default,) {final _that = this;
switch (_that) {
case _CreateWorkOrderRequest() when $default != null:
return $default(_that.voucherDetailId,_that.upstreamWorkOrderId,_that.sortingMethod);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateWorkOrderRequest implements CreateWorkOrderRequest {
  const _CreateWorkOrderRequest({required this.voucherDetailId, this.upstreamWorkOrderId, this.sortingMethod});
  factory _CreateWorkOrderRequest.fromJson(Map<String, dynamic> json) => _$CreateWorkOrderRequestFromJson(json);

@override final  int voucherDetailId;
@override final  int? upstreamWorkOrderId;
@override final  CreateWorkOrderRequestSortingMethod? sortingMethod;

/// Create a copy of CreateWorkOrderRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateWorkOrderRequestCopyWith<_CreateWorkOrderRequest> get copyWith => __$CreateWorkOrderRequestCopyWithImpl<_CreateWorkOrderRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateWorkOrderRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateWorkOrderRequest&&(identical(other.voucherDetailId, voucherDetailId) || other.voucherDetailId == voucherDetailId)&&(identical(other.upstreamWorkOrderId, upstreamWorkOrderId) || other.upstreamWorkOrderId == upstreamWorkOrderId)&&(identical(other.sortingMethod, sortingMethod) || other.sortingMethod == sortingMethod));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,voucherDetailId,upstreamWorkOrderId,sortingMethod);
}

@override
String toString() {
    return 'CreateWorkOrderRequest(voucherDetailId: $voucherDetailId, upstreamWorkOrderId: $upstreamWorkOrderId, sortingMethod: $sortingMethod)';
}


}

/// @nodoc
abstract mixin class _$CreateWorkOrderRequestCopyWith<$Res> implements $CreateWorkOrderRequestCopyWith<$Res> {
  factory _$CreateWorkOrderRequestCopyWith(_CreateWorkOrderRequest value, $Res Function(_CreateWorkOrderRequest) _then) = __$CreateWorkOrderRequestCopyWithImpl;
@override @useResult
$Res call({
 int voucherDetailId, int? upstreamWorkOrderId, CreateWorkOrderRequestSortingMethod? sortingMethod
});




}
/// @nodoc
class __$CreateWorkOrderRequestCopyWithImpl<$Res>
    implements _$CreateWorkOrderRequestCopyWith<$Res> {
  __$CreateWorkOrderRequestCopyWithImpl(this._self, this._then);

  final _CreateWorkOrderRequest _self;
  final $Res Function(_CreateWorkOrderRequest) _then;

/// Create a copy of CreateWorkOrderRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherDetailId = null,Object? upstreamWorkOrderId = freezed,Object? sortingMethod = freezed,}) {
  return _then(_CreateWorkOrderRequest(
voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,upstreamWorkOrderId: freezed == upstreamWorkOrderId ? _self.upstreamWorkOrderId : upstreamWorkOrderId // ignore: cast_nullable_to_non_nullable
as int?,sortingMethod: freezed == sortingMethod ? _self.sortingMethod : sortingMethod // ignore: cast_nullable_to_non_nullable
as CreateWorkOrderRequestSortingMethod?,
  ));
}


}

// dart format on
