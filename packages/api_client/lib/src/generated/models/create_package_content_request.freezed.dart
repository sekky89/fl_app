// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_package_content_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatePackageContentRequest {

 String get parentProductId; String get childProductId; PositiveDecimal get quantity;
/// Create a copy of CreatePackageContentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatePackageContentRequestCopyWith<CreatePackageContentRequest> get copyWith => _$CreatePackageContentRequestCopyWithImpl<CreatePackageContentRequest>(this as CreatePackageContentRequest, _$identity);

  /// Serializes this CreatePackageContentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatePackageContentRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePackageContentRequest&&(identical(other.parentProductId, _this.parentProductId) || other.parentProductId == _this.parentProductId)&&(identical(other.childProductId, _this.childProductId) || other.childProductId == _this.childProductId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatePackageContentRequest;
  return Object.hash(runtimeType,_this.parentProductId,_this.childProductId,_this.quantity);
}

@override
String toString() {
  final _this = this as CreatePackageContentRequest;
  return 'CreatePackageContentRequest(parentProductId: ${_this.parentProductId}, childProductId: ${_this.childProductId}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $CreatePackageContentRequestCopyWith<$Res>  {
  factory $CreatePackageContentRequestCopyWith(CreatePackageContentRequest value, $Res Function(CreatePackageContentRequest) _then) = _$CreatePackageContentRequestCopyWithImpl;
@useResult
$Res call({
 String parentProductId, String childProductId, PositiveDecimal quantity
});




}
/// @nodoc
class _$CreatePackageContentRequestCopyWithImpl<$Res>
    implements $CreatePackageContentRequestCopyWith<$Res> {
  _$CreatePackageContentRequestCopyWithImpl(this._self, this._then);

  final CreatePackageContentRequest _self;
  final $Res Function(CreatePackageContentRequest) _then;

/// Create a copy of CreatePackageContentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parentProductId = null,Object? childProductId = null,Object? quantity = null,}) {
  return _then(CreatePackageContentRequest(
parentProductId: null == parentProductId ? _self.parentProductId : parentProductId // ignore: cast_nullable_to_non_nullable
as String,childProductId: null == childProductId ? _self.childProductId : childProductId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatePackageContentRequest].
extension CreatePackageContentRequestPatterns on CreatePackageContentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatePackageContentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePackageContentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatePackageContentRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreatePackageContentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatePackageContentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreatePackageContentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String parentProductId,  String childProductId,  PositiveDecimal quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePackageContentRequest() when $default != null:
return $default(_that.parentProductId,_that.childProductId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String parentProductId,  String childProductId,  PositiveDecimal quantity)  $default,) {final _that = this;
switch (_that) {
case _CreatePackageContentRequest():
return $default(_that.parentProductId,_that.childProductId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String parentProductId,  String childProductId,  PositiveDecimal quantity)?  $default,) {final _that = this;
switch (_that) {
case _CreatePackageContentRequest() when $default != null:
return $default(_that.parentProductId,_that.childProductId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatePackageContentRequest implements CreatePackageContentRequest {
  const _CreatePackageContentRequest({required this.parentProductId, required this.childProductId, required this.quantity});
  factory _CreatePackageContentRequest.fromJson(Map<String, dynamic> json) => _$CreatePackageContentRequestFromJson(json);

@override final  String parentProductId;
@override final  String childProductId;
@override final  PositiveDecimal quantity;

/// Create a copy of CreatePackageContentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePackageContentRequestCopyWith<_CreatePackageContentRequest> get copyWith => __$CreatePackageContentRequestCopyWithImpl<_CreatePackageContentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatePackageContentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePackageContentRequest&&(identical(other.parentProductId, parentProductId) || other.parentProductId == parentProductId)&&(identical(other.childProductId, childProductId) || other.childProductId == childProductId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,parentProductId,childProductId,quantity);
}

@override
String toString() {
    return 'CreatePackageContentRequest(parentProductId: $parentProductId, childProductId: $childProductId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$CreatePackageContentRequestCopyWith<$Res> implements $CreatePackageContentRequestCopyWith<$Res> {
  factory _$CreatePackageContentRequestCopyWith(_CreatePackageContentRequest value, $Res Function(_CreatePackageContentRequest) _then) = __$CreatePackageContentRequestCopyWithImpl;
@override @useResult
$Res call({
 String parentProductId, String childProductId, PositiveDecimal quantity
});




}
/// @nodoc
class __$CreatePackageContentRequestCopyWithImpl<$Res>
    implements _$CreatePackageContentRequestCopyWith<$Res> {
  __$CreatePackageContentRequestCopyWithImpl(this._self, this._then);

  final _CreatePackageContentRequest _self;
  final $Res Function(_CreatePackageContentRequest) _then;

/// Create a copy of CreatePackageContentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parentProductId = null,Object? childProductId = null,Object? quantity = null,}) {
  return _then(_CreatePackageContentRequest(
parentProductId: null == parentProductId ? _self.parentProductId : parentProductId // ignore: cast_nullable_to_non_nullable
as String,childProductId: null == childProductId ? _self.childProductId : childProductId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}


}

// dart format on
