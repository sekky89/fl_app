// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_lot_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateLotRequest {

 String? get productFamilyId; String? get code; DateTime? get expiresOn; bool? get active;
/// Create a copy of UpdateLotRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateLotRequestCopyWith<UpdateLotRequest> get copyWith => _$UpdateLotRequestCopyWithImpl<UpdateLotRequest>(this as UpdateLotRequest, _$identity);

  /// Serializes this UpdateLotRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateLotRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateLotRequest&&(identical(other.productFamilyId, _this.productFamilyId) || other.productFamilyId == _this.productFamilyId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.expiresOn, _this.expiresOn) || other.expiresOn == _this.expiresOn)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateLotRequest;
  return Object.hash(runtimeType,_this.productFamilyId,_this.code,_this.expiresOn,_this.active);
}

@override
String toString() {
  final _this = this as UpdateLotRequest;
  return 'UpdateLotRequest(productFamilyId: ${_this.productFamilyId}, code: ${_this.code}, expiresOn: ${_this.expiresOn}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $UpdateLotRequestCopyWith<$Res>  {
  factory $UpdateLotRequestCopyWith(UpdateLotRequest value, $Res Function(UpdateLotRequest) _then) = _$UpdateLotRequestCopyWithImpl;
@useResult
$Res call({
 String? productFamilyId, String? code, DateTime? expiresOn, bool? active
});




}
/// @nodoc
class _$UpdateLotRequestCopyWithImpl<$Res>
    implements $UpdateLotRequestCopyWith<$Res> {
  _$UpdateLotRequestCopyWithImpl(this._self, this._then);

  final UpdateLotRequest _self;
  final $Res Function(UpdateLotRequest) _then;

/// Create a copy of UpdateLotRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productFamilyId = freezed,Object? code = freezed,Object? expiresOn = freezed,Object? active = freezed,}) {
  return _then(UpdateLotRequest(
productFamilyId: freezed == productFamilyId ? _self.productFamilyId : productFamilyId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateLotRequest].
extension UpdateLotRequestPatterns on UpdateLotRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateLotRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateLotRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateLotRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateLotRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateLotRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateLotRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? productFamilyId,  String? code,  DateTime? expiresOn,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateLotRequest() when $default != null:
return $default(_that.productFamilyId,_that.code,_that.expiresOn,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? productFamilyId,  String? code,  DateTime? expiresOn,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _UpdateLotRequest():
return $default(_that.productFamilyId,_that.code,_that.expiresOn,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? productFamilyId,  String? code,  DateTime? expiresOn,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _UpdateLotRequest() when $default != null:
return $default(_that.productFamilyId,_that.code,_that.expiresOn,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateLotRequest implements UpdateLotRequest {
  const _UpdateLotRequest({this.productFamilyId, this.code, this.expiresOn, this.active});
  factory _UpdateLotRequest.fromJson(Map<String, dynamic> json) => _$UpdateLotRequestFromJson(json);

@override final  String? productFamilyId;
@override final  String? code;
@override final  DateTime? expiresOn;
@override final  bool? active;

/// Create a copy of UpdateLotRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateLotRequestCopyWith<_UpdateLotRequest> get copyWith => __$UpdateLotRequestCopyWithImpl<_UpdateLotRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateLotRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateLotRequest&&(identical(other.productFamilyId, productFamilyId) || other.productFamilyId == productFamilyId)&&(identical(other.code, code) || other.code == code)&&(identical(other.expiresOn, expiresOn) || other.expiresOn == expiresOn)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productFamilyId,code,expiresOn,active);
}

@override
String toString() {
    return 'UpdateLotRequest(productFamilyId: $productFamilyId, code: $code, expiresOn: $expiresOn, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UpdateLotRequestCopyWith<$Res> implements $UpdateLotRequestCopyWith<$Res> {
  factory _$UpdateLotRequestCopyWith(_UpdateLotRequest value, $Res Function(_UpdateLotRequest) _then) = __$UpdateLotRequestCopyWithImpl;
@override @useResult
$Res call({
 String? productFamilyId, String? code, DateTime? expiresOn, bool? active
});




}
/// @nodoc
class __$UpdateLotRequestCopyWithImpl<$Res>
    implements _$UpdateLotRequestCopyWith<$Res> {
  __$UpdateLotRequestCopyWithImpl(this._self, this._then);

  final _UpdateLotRequest _self;
  final $Res Function(_UpdateLotRequest) _then;

/// Create a copy of UpdateLotRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productFamilyId = freezed,Object? code = freezed,Object? expiresOn = freezed,Object? active = freezed,}) {
  return _then(_UpdateLotRequest(
productFamilyId: freezed == productFamilyId ? _self.productFamilyId : productFamilyId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
