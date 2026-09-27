// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_screen_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryQuantityFieldState {

 String get productId; String get rawValue; int? get value; InventoryQuantityErrorCode? get errorCode; bool get isDirty;
/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryQuantityFieldStateCopyWith<InventoryQuantityFieldState> get copyWith => _$InventoryQuantityFieldStateCopyWithImpl<InventoryQuantityFieldState>(this as InventoryQuantityFieldState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryQuantityFieldState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryQuantityFieldState&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.rawValue, _this.rawValue) || other.rawValue == _this.rawValue)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode)&&(identical(other.isDirty, _this.isDirty) || other.isDirty == _this.isDirty));
}


@override
int get hashCode {
  final _this = this as InventoryQuantityFieldState;
  return Object.hash(runtimeType,_this.productId,_this.rawValue,_this.value,_this.errorCode,_this.isDirty);
}

@override
String toString() {
  final _this = this as InventoryQuantityFieldState;
  return 'InventoryQuantityFieldState(productId: ${_this.productId}, rawValue: ${_this.rawValue}, value: ${_this.value}, errorCode: ${_this.errorCode}, isDirty: ${_this.isDirty})';
}


}

/// @nodoc
abstract mixin class $InventoryQuantityFieldStateCopyWith<$Res>  {
  factory $InventoryQuantityFieldStateCopyWith(InventoryQuantityFieldState value, $Res Function(InventoryQuantityFieldState) _then) = _$InventoryQuantityFieldStateCopyWithImpl;
@useResult
$Res call({
 String productId, String rawValue, int? value, InventoryQuantityErrorCode? errorCode, bool isDirty
});




}
/// @nodoc
class _$InventoryQuantityFieldStateCopyWithImpl<$Res>
    implements $InventoryQuantityFieldStateCopyWith<$Res> {
  _$InventoryQuantityFieldStateCopyWithImpl(this._self, this._then);

  final InventoryQuantityFieldState _self;
  final $Res Function(InventoryQuantityFieldState) _then;

/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? rawValue = null,Object? value = freezed,Object? errorCode = freezed,Object? isDirty = null,}) {
  return _then(InventoryQuantityFieldState(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,rawValue: null == rawValue ? _self.rawValue : rawValue // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as InventoryQuantityErrorCode?,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryQuantityFieldState].
extension InventoryQuantityFieldStatePatterns on InventoryQuantityFieldState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryQuantityFieldState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryQuantityFieldState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryQuantityFieldState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryQuantityFieldState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String rawValue,  int? value,  InventoryQuantityErrorCode? errorCode,  bool isDirty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
return $default(_that.productId,_that.rawValue,_that.value,_that.errorCode,_that.isDirty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String rawValue,  int? value,  InventoryQuantityErrorCode? errorCode,  bool isDirty)  $default,) {final _that = this;
switch (_that) {
case _InventoryQuantityFieldState():
return $default(_that.productId,_that.rawValue,_that.value,_that.errorCode,_that.isDirty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String rawValue,  int? value,  InventoryQuantityErrorCode? errorCode,  bool isDirty)?  $default,) {final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
return $default(_that.productId,_that.rawValue,_that.value,_that.errorCode,_that.isDirty);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryQuantityFieldState implements InventoryQuantityFieldState {
  const _InventoryQuantityFieldState({required this.productId, required this.rawValue, required this.value, required this.errorCode, required this.isDirty});
  

@override final  String productId;
@override final  String rawValue;
@override final  int? value;
@override final  InventoryQuantityErrorCode? errorCode;
@override final  bool isDirty;

/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryQuantityFieldStateCopyWith<_InventoryQuantityFieldState> get copyWith => __$InventoryQuantityFieldStateCopyWithImpl<_InventoryQuantityFieldState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryQuantityFieldState&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.rawValue, rawValue) || other.rawValue == rawValue)&&(identical(other.value, value) || other.value == value)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty));
}


@override
int get hashCode {
    return Object.hash(runtimeType,productId,rawValue,value,errorCode,isDirty);
}

@override
String toString() {
    return 'InventoryQuantityFieldState(productId: $productId, rawValue: $rawValue, value: $value, errorCode: $errorCode, isDirty: $isDirty)';
}


}

/// @nodoc
abstract mixin class _$InventoryQuantityFieldStateCopyWith<$Res> implements $InventoryQuantityFieldStateCopyWith<$Res> {
  factory _$InventoryQuantityFieldStateCopyWith(_InventoryQuantityFieldState value, $Res Function(_InventoryQuantityFieldState) _then) = __$InventoryQuantityFieldStateCopyWithImpl;
@override @useResult
$Res call({
 String productId, String rawValue, int? value, InventoryQuantityErrorCode? errorCode, bool isDirty
});




}
/// @nodoc
class __$InventoryQuantityFieldStateCopyWithImpl<$Res>
    implements _$InventoryQuantityFieldStateCopyWith<$Res> {
  __$InventoryQuantityFieldStateCopyWithImpl(this._self, this._then);

  final _InventoryQuantityFieldState _self;
  final $Res Function(_InventoryQuantityFieldState) _then;

/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? rawValue = null,Object? value = freezed,Object? errorCode = freezed,Object? isDirty = null,}) {
  return _then(_InventoryQuantityFieldState(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,rawValue: null == rawValue ? _self.rawValue : rawValue // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as InventoryQuantityErrorCode?,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
