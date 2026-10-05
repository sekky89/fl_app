// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_party_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdatePartyRequest {

 String? get code; String? get name; List<UpdatePartyRequestRoles>? get roles; bool? get active;
/// Create a copy of UpdatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePartyRequestCopyWith<UpdatePartyRequest> get copyWith => _$UpdatePartyRequestCopyWithImpl<UpdatePartyRequest>(this as UpdatePartyRequest, _$identity);

  /// Serializes this UpdatePartyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpdatePartyRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePartyRequest&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpdatePartyRequest;
  return Object.hash(runtimeType,_this.code,_this.name,const DeepCollectionEquality().hash(_this.roles),_this.active);
}

@override
String toString() {
  final _this = this as UpdatePartyRequest;
  return 'UpdatePartyRequest(code: ${_this.code}, name: ${_this.name}, roles: ${_this.roles}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $UpdatePartyRequestCopyWith<$Res>  {
  factory $UpdatePartyRequestCopyWith(UpdatePartyRequest value, $Res Function(UpdatePartyRequest) _then) = _$UpdatePartyRequestCopyWithImpl;
@useResult
$Res call({
 String? code, String? name, List<UpdatePartyRequestRoles>? roles, bool? active
});




}
/// @nodoc
class _$UpdatePartyRequestCopyWithImpl<$Res>
    implements $UpdatePartyRequestCopyWith<$Res> {
  _$UpdatePartyRequestCopyWithImpl(this._self, this._then);

  final UpdatePartyRequest _self;
  final $Res Function(UpdatePartyRequest) _then;

/// Create a copy of UpdatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = freezed,Object? name = freezed,Object? roles = freezed,Object? active = freezed,}) {
  return _then(UpdatePartyRequest(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<UpdatePartyRequestRoles>?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdatePartyRequest].
extension UpdatePartyRequestPatterns on UpdatePartyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdatePartyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdatePartyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdatePartyRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdatePartyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdatePartyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdatePartyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? code,  String? name,  List<UpdatePartyRequestRoles>? roles,  bool? active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdatePartyRequest() when $default != null:
return $default(_that.code,_that.name,_that.roles,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? code,  String? name,  List<UpdatePartyRequestRoles>? roles,  bool? active)  $default,) {final _that = this;
switch (_that) {
case _UpdatePartyRequest():
return $default(_that.code,_that.name,_that.roles,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? code,  String? name,  List<UpdatePartyRequestRoles>? roles,  bool? active)?  $default,) {final _that = this;
switch (_that) {
case _UpdatePartyRequest() when $default != null:
return $default(_that.code,_that.name,_that.roles,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdatePartyRequest implements UpdatePartyRequest {
  const _UpdatePartyRequest({this.code, this.name,  List<UpdatePartyRequestRoles>? roles, this.active}): _roles = roles;
  factory _UpdatePartyRequest.fromJson(Map<String, dynamic> json) => _$UpdatePartyRequestFromJson(json);

@override final  String? code;
@override final  String? name;
 final  List<UpdatePartyRequestRoles>? _roles;
@override List<UpdatePartyRequestRoles>? get roles {
  final value = _roles;
  if (value == null) return null;
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? active;

/// Create a copy of UpdatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePartyRequestCopyWith<_UpdatePartyRequest> get copyWith => __$UpdatePartyRequestCopyWithImpl<_UpdatePartyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePartyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePartyRequest&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.roles, _roles)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,const DeepCollectionEquality().hash(_roles),active);
}

@override
String toString() {
    return 'UpdatePartyRequest(code: $code, name: $name, roles: $roles, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UpdatePartyRequestCopyWith<$Res> implements $UpdatePartyRequestCopyWith<$Res> {
  factory _$UpdatePartyRequestCopyWith(_UpdatePartyRequest value, $Res Function(_UpdatePartyRequest) _then) = __$UpdatePartyRequestCopyWithImpl;
@override @useResult
$Res call({
 String? code, String? name, List<UpdatePartyRequestRoles>? roles, bool? active
});




}
/// @nodoc
class __$UpdatePartyRequestCopyWithImpl<$Res>
    implements _$UpdatePartyRequestCopyWith<$Res> {
  __$UpdatePartyRequestCopyWithImpl(this._self, this._then);

  final _UpdatePartyRequest _self;
  final $Res Function(_UpdatePartyRequest) _then;

/// Create a copy of UpdatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? name = freezed,Object? roles = freezed,Object? active = freezed,}) {
  return _then(_UpdatePartyRequest(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,roles: freezed == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<UpdatePartyRequestRoles>?,active: freezed == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
