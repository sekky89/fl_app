// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_product_family_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateProductFamilyRequest {

 String? get code; String? get name; bool? get active;
/// Create a copy of UpdateProductFamilyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductFamilyRequestCopyWith<UpdateProductFamilyRequest> get copyWith => _$UpdateProductFamilyRequestCopyWithImpl<UpdateProductFamilyRequest>(this as UpdateProductFamilyRequest, _$identity);

  /// Serializes this UpdateProductFamilyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateProductFamilyRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductFamilyRequest&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateProductFamilyRequest;
  return Object.hash(runtimeType,_this.code,_this.name,_this.active);
}

@override
String toString() {
  final _this = this as UpdateProductFamilyRequest;
  return 'UpdateProductFamilyRequest(code: ${_this.code}, name: ${_this.name}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $UpdateProductFamilyRequestCopyWith<$Res>  {
  factory $UpdateProductFamilyRequestCopyWith(UpdateProductFamilyRequest value, $Res Function(UpdateProductFamilyRequest) _then) = _$UpdateProductFamilyRequestCopyWithImpl;
@useResult
$Res call({
 String? code, String? name, bool? active
});




}
/// @nodoc
class _$UpdateProductFamilyRequestCopyWithImpl<$Res>
    implements $UpdateProductFamilyRequestCopyWith<$Res> {
  _$UpdateProductFamilyRequestCopyWithImpl(this._self, this._then);

  final UpdateProductFamilyRequest _self;
  final $Res Function(UpdateProductFamilyRequest) _then;

/// Create a copy of UpdateProductFamilyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? name = freezed,Object? active = freezed,}) {
  return _then(UpdateProductFamilyRequest(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProductFamilyRequest].
extension UpdateProductFamilyRequestPatterns on UpdateProductFamilyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProductFamilyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductFamilyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProductFamilyRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProductFamilyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProductFamilyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProductFamilyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? code,  String? name,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductFamilyRequest() when $default != null:
return $default(_that.code,_that.name,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? code,  String? name,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _UpdateProductFamilyRequest():
return $default(_that.code,_that.name,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? code,  String? name,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProductFamilyRequest() when $default != null:
return $default(_that.code,_that.name,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateProductFamilyRequest implements UpdateProductFamilyRequest {
  const _UpdateProductFamilyRequest({this.code, this.name, this.active});
  factory _UpdateProductFamilyRequest.fromJson(Map<String, dynamic> json) => _$UpdateProductFamilyRequestFromJson(json);

@override final  String? code;
@override final  String? name;
@override final  bool? active;

/// Create a copy of UpdateProductFamilyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductFamilyRequestCopyWith<_UpdateProductFamilyRequest> get copyWith => __$UpdateProductFamilyRequestCopyWithImpl<_UpdateProductFamilyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProductFamilyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductFamilyRequest&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,active);
}

@override
String toString() {
    return 'UpdateProductFamilyRequest(code: $code, name: $name, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductFamilyRequestCopyWith<$Res> implements $UpdateProductFamilyRequestCopyWith<$Res> {
  factory _$UpdateProductFamilyRequestCopyWith(_UpdateProductFamilyRequest value, $Res Function(_UpdateProductFamilyRequest) _then) = __$UpdateProductFamilyRequestCopyWithImpl;
@override @useResult
$Res call({
 String? code, String? name, bool? active
});




}
/// @nodoc
class __$UpdateProductFamilyRequestCopyWithImpl<$Res>
    implements _$UpdateProductFamilyRequestCopyWith<$Res> {
  __$UpdateProductFamilyRequestCopyWithImpl(this._self, this._then);

  final _UpdateProductFamilyRequest _self;
  final $Res Function(_UpdateProductFamilyRequest) _then;

/// Create a copy of UpdateProductFamilyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? name = freezed,Object? active = freezed,}) {
  return _then(_UpdateProductFamilyRequest(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
