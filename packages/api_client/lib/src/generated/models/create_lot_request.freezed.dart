// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_lot_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateLotRequest {

 String get productFamilyId; String get code; DateTime? get expiresOn; bool get active;
/// Create a copy of CreateLotRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateLotRequestCopyWith<CreateLotRequest> get copyWith => _$CreateLotRequestCopyWithImpl<CreateLotRequest>(this as CreateLotRequest, _$identity);

  /// Serializes this CreateLotRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateLotRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateLotRequest&&(identical(other.productFamilyId, _this.productFamilyId) || other.productFamilyId == _this.productFamilyId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.expiresOn, _this.expiresOn) || other.expiresOn == _this.expiresOn)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateLotRequest;
  return Object.hash(runtimeType,_this.productFamilyId,_this.code,_this.expiresOn,_this.active);
}

@override
String toString() {
  final _this = this as CreateLotRequest;
  return 'CreateLotRequest(productFamilyId: ${_this.productFamilyId}, code: ${_this.code}, expiresOn: ${_this.expiresOn}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $CreateLotRequestCopyWith<$Res>  {
  factory $CreateLotRequestCopyWith(CreateLotRequest value, $Res Function(CreateLotRequest) _then) = _$CreateLotRequestCopyWithImpl;
@useResult
$Res call({
 String productFamilyId, String code, DateTime? expiresOn, bool active
});




}
/// @nodoc
class _$CreateLotRequestCopyWithImpl<$Res>
    implements $CreateLotRequestCopyWith<$Res> {
  _$CreateLotRequestCopyWithImpl(this._self, this._then);

  final CreateLotRequest _self;
  final $Res Function(CreateLotRequest) _then;

/// Create a copy of CreateLotRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productFamilyId = null,Object? code = null,Object? expiresOn = freezed,Object? active = null,}) {
  return _then(CreateLotRequest(
productFamilyId: null == productFamilyId ? _self.productFamilyId : productFamilyId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateLotRequest].
extension CreateLotRequestPatterns on CreateLotRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateLotRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateLotRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateLotRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateLotRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateLotRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateLotRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productFamilyId,  String code,  DateTime? expiresOn,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateLotRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productFamilyId,  String code,  DateTime? expiresOn,  bool active)  $default,) {final _that = this;
switch (_that) {
case _CreateLotRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productFamilyId,  String code,  DateTime? expiresOn,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _CreateLotRequest() when $default != null:
return $default(_that.productFamilyId,_that.code,_that.expiresOn,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateLotRequest implements CreateLotRequest {
  const _CreateLotRequest({required this.productFamilyId, required this.code, required this.expiresOn, required this.active});
  factory _CreateLotRequest.fromJson(Map<String, dynamic> json) => _$CreateLotRequestFromJson(json);

@override final  String productFamilyId;
@override final  String code;
@override final  DateTime? expiresOn;
@override final  bool active;

/// Create a copy of CreateLotRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateLotRequestCopyWith<_CreateLotRequest> get copyWith => __$CreateLotRequestCopyWithImpl<_CreateLotRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateLotRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateLotRequest&&(identical(other.productFamilyId, productFamilyId) || other.productFamilyId == productFamilyId)&&(identical(other.code, code) || other.code == code)&&(identical(other.expiresOn, expiresOn) || other.expiresOn == expiresOn)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,productFamilyId,code,expiresOn,active);
}

@override
String toString() {
    return 'CreateLotRequest(productFamilyId: $productFamilyId, code: $code, expiresOn: $expiresOn, active: $active)';
}


}

/// @nodoc
abstract mixin class _$CreateLotRequestCopyWith<$Res> implements $CreateLotRequestCopyWith<$Res> {
  factory _$CreateLotRequestCopyWith(_CreateLotRequest value, $Res Function(_CreateLotRequest) _then) = __$CreateLotRequestCopyWithImpl;
@override @useResult
$Res call({
 String productFamilyId, String code, DateTime? expiresOn, bool active
});




}
/// @nodoc
class __$CreateLotRequestCopyWithImpl<$Res>
    implements _$CreateLotRequestCopyWith<$Res> {
  __$CreateLotRequestCopyWithImpl(this._self, this._then);

  final _CreateLotRequest _self;
  final $Res Function(_CreateLotRequest) _then;

/// Create a copy of CreateLotRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productFamilyId = null,Object? code = null,Object? expiresOn = freezed,Object? active = null,}) {
  return _then(_CreateLotRequest(
productFamilyId: null == productFamilyId ? _self.productFamilyId : productFamilyId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
