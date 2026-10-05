// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_site_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateSiteRequest {

 String get partyId; String get code; String get name; bool get active;
/// Create a copy of CreateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateSiteRequestCopyWith<CreateSiteRequest> get copyWith => _$CreateSiteRequestCopyWithImpl<CreateSiteRequest>(this as CreateSiteRequest, _$identity);

  /// Serializes this CreateSiteRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateSiteRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateSiteRequest&&(identical(other.partyId, _this.partyId) || other.partyId == _this.partyId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateSiteRequest;
  return Object.hash(runtimeType,_this.partyId,_this.code,_this.name,_this.active);
}

@override
String toString() {
  final _this = this as CreateSiteRequest;
  return 'CreateSiteRequest(partyId: ${_this.partyId}, code: ${_this.code}, name: ${_this.name}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $CreateSiteRequestCopyWith<$Res>  {
  factory $CreateSiteRequestCopyWith(CreateSiteRequest value, $Res Function(CreateSiteRequest) _then) = _$CreateSiteRequestCopyWithImpl;
@useResult
$Res call({
 String partyId, String code, String name, bool active
});




}
/// @nodoc
class _$CreateSiteRequestCopyWithImpl<$Res>
    implements $CreateSiteRequestCopyWith<$Res> {
  _$CreateSiteRequestCopyWithImpl(this._self, this._then);

  final CreateSiteRequest _self;
  final $Res Function(CreateSiteRequest) _then;

/// Create a copy of CreateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partyId = null,Object? code = null,Object? name = null,Object? active = null,}) {
  return _then(CreateSiteRequest(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateSiteRequest].
extension CreateSiteRequestPatterns on CreateSiteRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateSiteRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateSiteRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateSiteRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateSiteRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateSiteRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateSiteRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String partyId,  String code,  String name,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateSiteRequest() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String partyId,  String code,  String name,  bool active)  $default,) {final _that = this;
switch (_that) {
case _CreateSiteRequest():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String partyId,  String code,  String name,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _CreateSiteRequest() when $default != null:
return $default(_that.partyId,_that.code,_that.name,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateSiteRequest implements CreateSiteRequest {
  const _CreateSiteRequest({required this.partyId, required this.code, required this.name, required this.active});
  factory _CreateSiteRequest.fromJson(Map<String, dynamic> json) => _$CreateSiteRequestFromJson(json);

@override final  String partyId;
@override final  String code;
@override final  String name;
@override final  bool active;

/// Create a copy of CreateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateSiteRequestCopyWith<_CreateSiteRequest> get copyWith => __$CreateSiteRequestCopyWithImpl<_CreateSiteRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateSiteRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateSiteRequest&&(identical(other.partyId, partyId) || other.partyId == partyId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,partyId,code,name,active);
}

@override
String toString() {
    return 'CreateSiteRequest(partyId: $partyId, code: $code, name: $name, active: $active)';
}


}

/// @nodoc
abstract mixin class _$CreateSiteRequestCopyWith<$Res> implements $CreateSiteRequestCopyWith<$Res> {
  factory _$CreateSiteRequestCopyWith(_CreateSiteRequest value, $Res Function(_CreateSiteRequest) _then) = __$CreateSiteRequestCopyWithImpl;
@override @useResult
$Res call({
 String partyId, String code, String name, bool active
});




}
/// @nodoc
class __$CreateSiteRequestCopyWithImpl<$Res>
    implements _$CreateSiteRequestCopyWith<$Res> {
  __$CreateSiteRequestCopyWithImpl(this._self, this._then);

  final _CreateSiteRequest _self;
  final $Res Function(_CreateSiteRequest) _then;

/// Create a copy of CreateSiteRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partyId = null,Object? code = null,Object? name = null,Object? active = null,}) {
  return _then(_CreateSiteRequest(
partyId: null == partyId ? _self.partyId : partyId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
