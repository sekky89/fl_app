// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_site_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateSiteRequest {

 String? get partyId; String? get code; String? get name; bool? get active;
/// Create a copy of UpdateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateSiteRequestCopyWith<UpdateSiteRequest> get copyWith => _$UpdateSiteRequestCopyWithImpl<UpdateSiteRequest>(this as UpdateSiteRequest, _$identity);

  /// Serializes this UpdateSiteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdateSiteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateSiteRequest&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdateSiteRequest;
  return Object.hash(runtimeType,_this.partyId,_this.code,_this.name,_this.active);
}

@override
String toString() {
  final _this = this as UpdateSiteRequest;
  return 'UpdateSiteRequest(partyId: ${_this.partyId}, code: ${_this.code}, name: ${_this.name}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $UpdateSiteRequestCopyWith<$Res>  {
  factory $UpdateSiteRequestCopyWith(UpdateSiteRequest value, $Res Function(UpdateSiteRequest) _then) = _$UpdateSiteRequestCopyWithImpl;
@useResult
$Res call({
 String? partyId, String? code, String? name, bool? active
});




}
/// @nodoc
class _$UpdateSiteRequestCopyWithImpl<$Res>
    implements $UpdateSiteRequestCopyWith<$Res> {
  _$UpdateSiteRequestCopyWithImpl(this._self, this._then);

  final UpdateSiteRequest _self;
  final $Res Function(UpdateSiteRequest) _then;

/// Create a copy of UpdateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = freezed,Object? code = freezed,Object? name = freezed,Object? active = freezed,}) {
  return _then(UpdateSiteRequest(
partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateSiteRequest].
extension UpdateSiteRequestPatterns on UpdateSiteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateSiteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateSiteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateSiteRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateSiteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateSiteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateSiteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? partyId,  String? code,  String? name,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateSiteRequest() when $default != null:
return $default(_that.partyId,_that.code,_that.name,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? partyId,  String? code,  String? name,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _UpdateSiteRequest():
return $default(_that.partyId,_that.code,_that.name,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? partyId,  String? code,  String? name,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _UpdateSiteRequest() when $default != null:
return $default(_that.partyId,_that.code,_that.name,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdateSiteRequest implements UpdateSiteRequest {
  const _UpdateSiteRequest({this.partyId, this.code, this.name, this.active});
  factory _UpdateSiteRequest.fromJson(Map<String, dynamic> json) => _$UpdateSiteRequestFromJson(json);

@override final  String? partyId;
@override final  String? code;
@override final  String? name;
@override final  bool? active;

/// Create a copy of UpdateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateSiteRequestCopyWith<_UpdateSiteRequest> get copyWith => __$UpdateSiteRequestCopyWithImpl<_UpdateSiteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateSiteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateSiteRequest&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,partyId,code,name,active);
}

@override
String toString() {
    return 'UpdateSiteRequest(partyId: $partyId, code: $code, name: $name, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UpdateSiteRequestCopyWith<$Res> implements $UpdateSiteRequestCopyWith<$Res> {
  factory _$UpdateSiteRequestCopyWith(_UpdateSiteRequest value, $Res Function(_UpdateSiteRequest) _then) = __$UpdateSiteRequestCopyWithImpl;
@override @useResult
$Res call({
 String? partyId, String? code, String? name, bool? active
});




}
/// @nodoc
class __$UpdateSiteRequestCopyWithImpl<$Res>
    implements _$UpdateSiteRequestCopyWith<$Res> {
  __$UpdateSiteRequestCopyWithImpl(this._self, this._then);

  final _UpdateSiteRequest _self;
  final $Res Function(_UpdateSiteRequest) _then;

/// Create a copy of UpdateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = freezed,Object? code = freezed,Object? name = freezed,Object? active = freezed,}) {
  return _then(_UpdateSiteRequest(
partyId: freezed == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
