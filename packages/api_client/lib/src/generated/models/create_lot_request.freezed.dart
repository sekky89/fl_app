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

 String? get name;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateLotRequest&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateLotRequest;
  return Object.hash(runtimeType,_this.name);
}

@override
String toString() {
  final _this = this as CreateLotRequest;
  return 'CreateLotRequest(name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CreateLotRequestCopyWith<$Res>  {
  factory $CreateLotRequestCopyWith(CreateLotRequest value, $Res Function(CreateLotRequest) _then) = _$CreateLotRequestCopyWithImpl;
@useResult
$Res call({
 String? name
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
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,}) {
  return _then(CreateLotRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateLotRequest() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name)  $default,) {final _that = this;
switch (_that) {
case _CreateLotRequest():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name)?  $default,) {final _that = this;
switch (_that) {
case _CreateLotRequest() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateLotRequest implements CreateLotRequest {
  const _CreateLotRequest({this.name});
  factory _CreateLotRequest.fromJson(Map<String, dynamic> json) => _$CreateLotRequestFromJson(json);

@override final  String? name;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateLotRequest&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name);
}

@override
String toString() {
    return 'CreateLotRequest(name: $name)';
}


}

/// @nodoc
abstract mixin class _$CreateLotRequestCopyWith<$Res> implements $CreateLotRequestCopyWith<$Res> {
  factory _$CreateLotRequestCopyWith(_CreateLotRequest value, $Res Function(_CreateLotRequest) _then) = __$CreateLotRequestCopyWithImpl;
@override @useResult
$Res call({
 String? name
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
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,}) {
  return _then(_CreateLotRequest(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
