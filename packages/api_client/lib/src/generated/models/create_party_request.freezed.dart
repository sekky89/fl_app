// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_party_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatePartyRequest {

 String get code; String get name; List<CreatePartyRequestRoles> get roles; bool get active;
/// Create a copy of CreatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatePartyRequestCopyWith<CreatePartyRequest> get copyWith => _$CreatePartyRequestCopyWithImpl<CreatePartyRequest>(this as CreatePartyRequest, _$identity);

  /// Serializes this CreatePartyRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatePartyRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePartyRequest&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.roles, _this.roles)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatePartyRequest;
  return Object.hash(runtimeType,_this.code,_this.name,const DeepCollectionEquality().hash(_this.roles),_this.active);
}

@override
String toString() {
  final _this = this as CreatePartyRequest;
  return 'CreatePartyRequest(code: ${_this.code}, name: ${_this.name}, roles: ${_this.roles}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $CreatePartyRequestCopyWith<$Res>  {
  factory $CreatePartyRequestCopyWith(CreatePartyRequest value, $Res Function(CreatePartyRequest) _then) = _$CreatePartyRequestCopyWithImpl;
@useResult
$Res call({
 String code, String name, List<CreatePartyRequestRoles> roles, bool active
});




}
/// @nodoc
class _$CreatePartyRequestCopyWithImpl<$Res>
    implements $CreatePartyRequestCopyWith<$Res> {
  _$CreatePartyRequestCopyWithImpl(this._self, this._then);

  final CreatePartyRequest _self;
  final $Res Function(CreatePartyRequest) _then;

/// Create a copy of CreatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? roles = null,Object? active = null,}) {
  return _then(CreatePartyRequest(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<CreatePartyRequestRoles>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatePartyRequest].
extension CreatePartyRequestPatterns on CreatePartyRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatePartyRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePartyRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatePartyRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreatePartyRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatePartyRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreatePartyRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name,  List<CreatePartyRequestRoles> roles,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePartyRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name,  List<CreatePartyRequestRoles> roles,  bool active)  $default,) {final _that = this;
switch (_that) {
case _CreatePartyRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name,  List<CreatePartyRequestRoles> roles,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _CreatePartyRequest() when $default != null:
return $default(_that.code,_that.name,_that.roles,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatePartyRequest implements CreatePartyRequest {
  const _CreatePartyRequest({required this.code, required this.name, required  List<CreatePartyRequestRoles> roles, required this.active}): _roles = roles;
  factory _CreatePartyRequest.fromJson(Map<String, dynamic> json) => _$CreatePartyRequestFromJson(json);

@override final  String code;
@override final  String name;
 final  List<CreatePartyRequestRoles> _roles;
@override List<CreatePartyRequestRoles> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override final  bool active;

/// Create a copy of CreatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePartyRequestCopyWith<_CreatePartyRequest> get copyWith => __$CreatePartyRequestCopyWithImpl<_CreatePartyRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatePartyRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePartyRequest&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.roles, _roles)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,const DeepCollectionEquality().hash(_roles),active);
}

@override
String toString() {
    return 'CreatePartyRequest(code: $code, name: $name, roles: $roles, active: $active)';
}


}

/// @nodoc
abstract mixin class _$CreatePartyRequestCopyWith<$Res> implements $CreatePartyRequestCopyWith<$Res> {
  factory _$CreatePartyRequestCopyWith(_CreatePartyRequest value, $Res Function(_CreatePartyRequest) _then) = __$CreatePartyRequestCopyWithImpl;
@override @useResult
$Res call({
 String code, String name, List<CreatePartyRequestRoles> roles, bool active
});




}
/// @nodoc
class __$CreatePartyRequestCopyWithImpl<$Res>
    implements _$CreatePartyRequestCopyWith<$Res> {
  __$CreatePartyRequestCopyWithImpl(this._self, this._then);

  final _CreatePartyRequest _self;
  final $Res Function(_CreatePartyRequest) _then;

/// Create a copy of CreatePartyRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? roles = null,Object? active = null,}) {
  return _then(_CreatePartyRequest(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<CreatePartyRequestRoles>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
