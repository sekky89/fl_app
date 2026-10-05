// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'release_warehouse_work_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReleaseWarehouseWorkRequest {

 String get clientOperationId;
/// Create a copy of ReleaseWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReleaseWarehouseWorkRequestCopyWith<ReleaseWarehouseWorkRequest> get copyWith => _$ReleaseWarehouseWorkRequestCopyWithImpl<ReleaseWarehouseWorkRequest>(this as ReleaseWarehouseWorkRequest, _$identity);

  /// Serializes this ReleaseWarehouseWorkRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReleaseWarehouseWorkRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReleaseWarehouseWorkRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReleaseWarehouseWorkRequest;
  return Object.hash(runtimeType,_this.clientOperationId);
}

@override
String toString() {
  final _this = this as ReleaseWarehouseWorkRequest;
  return 'ReleaseWarehouseWorkRequest(clientOperationId: ${_this.clientOperationId})';
}


}

/// @nodoc
abstract mixin class $ReleaseWarehouseWorkRequestCopyWith<$Res>  {
  factory $ReleaseWarehouseWorkRequestCopyWith(ReleaseWarehouseWorkRequest value, $Res Function(ReleaseWarehouseWorkRequest) _then) = _$ReleaseWarehouseWorkRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId
});




}
/// @nodoc
class _$ReleaseWarehouseWorkRequestCopyWithImpl<$Res>
    implements $ReleaseWarehouseWorkRequestCopyWith<$Res> {
  _$ReleaseWarehouseWorkRequestCopyWithImpl(this._self, this._then);

  final ReleaseWarehouseWorkRequest _self;
  final $Res Function(ReleaseWarehouseWorkRequest) _then;

/// Create a copy of ReleaseWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,}) {
  return _then(ReleaseWarehouseWorkRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReleaseWarehouseWorkRequest].
extension ReleaseWarehouseWorkRequestPatterns on ReleaseWarehouseWorkRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReleaseWarehouseWorkRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReleaseWarehouseWorkRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReleaseWarehouseWorkRequest value)  $default,){
final _that = this;
switch (_that) {
case _ReleaseWarehouseWorkRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReleaseWarehouseWorkRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ReleaseWarehouseWorkRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReleaseWarehouseWorkRequest() when $default != null:
return $default(_that.clientOperationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId)  $default,) {final _that = this;
switch (_that) {
case _ReleaseWarehouseWorkRequest():
return $default(_that.clientOperationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId)?  $default,) {final _that = this;
switch (_that) {
case _ReleaseWarehouseWorkRequest() when $default != null:
return $default(_that.clientOperationId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReleaseWarehouseWorkRequest implements ReleaseWarehouseWorkRequest {
  const _ReleaseWarehouseWorkRequest({required this.clientOperationId});
  factory _ReleaseWarehouseWorkRequest.fromJson(Map<String, dynamic> json) => _$ReleaseWarehouseWorkRequestFromJson(json);

@override final  String clientOperationId;

/// Create a copy of ReleaseWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReleaseWarehouseWorkRequestCopyWith<_ReleaseWarehouseWorkRequest> get copyWith => __$ReleaseWarehouseWorkRequestCopyWithImpl<_ReleaseWarehouseWorkRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReleaseWarehouseWorkRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReleaseWarehouseWorkRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId);
}

@override
String toString() {
    return 'ReleaseWarehouseWorkRequest(clientOperationId: $clientOperationId)';
}


}

/// @nodoc
abstract mixin class _$ReleaseWarehouseWorkRequestCopyWith<$Res> implements $ReleaseWarehouseWorkRequestCopyWith<$Res> {
  factory _$ReleaseWarehouseWorkRequestCopyWith(_ReleaseWarehouseWorkRequest value, $Res Function(_ReleaseWarehouseWorkRequest) _then) = __$ReleaseWarehouseWorkRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId
});




}
/// @nodoc
class __$ReleaseWarehouseWorkRequestCopyWithImpl<$Res>
    implements _$ReleaseWarehouseWorkRequestCopyWith<$Res> {
  __$ReleaseWarehouseWorkRequestCopyWithImpl(this._self, this._then);

  final _ReleaseWarehouseWorkRequest _self;
  final $Res Function(_ReleaseWarehouseWorkRequest) _then;

/// Create a copy of ReleaseWarehouseWorkRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,}) {
  return _then(_ReleaseWarehouseWorkRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
