// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_item_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionItemResult {

 String get itemId; ActionItemResultState get state; String? get newVersion; String? get errorCode;
/// Create a copy of ActionItemResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionItemResultCopyWith<ActionItemResult> get copyWith => _$ActionItemResultCopyWithImpl<ActionItemResult>(this as ActionItemResult, _$identity);

  /// Serializes this ActionItemResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionItemResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionItemResult&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.newVersion, _this.newVersion) || other.newVersion == _this.newVersion)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionItemResult;
  return Object.hash(runtimeType,_this.itemId,_this.state,_this.newVersion,_this.errorCode);
}

@override
String toString() {
  final _this = this as ActionItemResult;
  return 'ActionItemResult(itemId: ${_this.itemId}, state: ${_this.state}, newVersion: ${_this.newVersion}, errorCode: ${_this.errorCode})';
}


}

/// @nodoc
abstract mixin class $ActionItemResultCopyWith<$Res>  {
  factory $ActionItemResultCopyWith(ActionItemResult value, $Res Function(ActionItemResult) _then) = _$ActionItemResultCopyWithImpl;
@useResult
$Res call({
 String itemId, ActionItemResultState state, String? newVersion, String? errorCode
});




}
/// @nodoc
class _$ActionItemResultCopyWithImpl<$Res>
    implements $ActionItemResultCopyWith<$Res> {
  _$ActionItemResultCopyWithImpl(this._self, this._then);

  final ActionItemResult _self;
  final $Res Function(ActionItemResult) _then;

/// Create a copy of ActionItemResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? state = null,Object? newVersion = freezed,Object? errorCode = freezed,}) {
  return _then(ActionItemResult(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as ActionItemResultState,newVersion: freezed == newVersion ? _self.newVersion : newVersion // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionItemResult].
extension ActionItemResultPatterns on ActionItemResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionItemResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionItemResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionItemResult value)  $default,){
final _that = this;
switch (_that) {
case _ActionItemResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionItemResult value)?  $default,){
final _that = this;
switch (_that) {
case _ActionItemResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  ActionItemResultState state,  String? newVersion,  String? errorCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionItemResult() when $default != null:
return $default(_that.itemId,_that.state,_that.newVersion,_that.errorCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  ActionItemResultState state,  String? newVersion,  String? errorCode)  $default,) {final _that = this;
switch (_that) {
case _ActionItemResult():
return $default(_that.itemId,_that.state,_that.newVersion,_that.errorCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  ActionItemResultState state,  String? newVersion,  String? errorCode)?  $default,) {final _that = this;
switch (_that) {
case _ActionItemResult() when $default != null:
return $default(_that.itemId,_that.state,_that.newVersion,_that.errorCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionItemResult implements ActionItemResult {
  const _ActionItemResult({required this.itemId, required this.state, this.newVersion, this.errorCode});
  factory _ActionItemResult.fromJson(Map<String, dynamic> json) => _$ActionItemResultFromJson(json);

@override final  String itemId;
@override final  ActionItemResultState state;
@override final  String? newVersion;
@override final  String? errorCode;

/// Create a copy of ActionItemResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionItemResultCopyWith<_ActionItemResult> get copyWith => __$ActionItemResultCopyWithImpl<_ActionItemResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionItemResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionItemResult&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.state, state) || other.state == state)&&(identical(other.newVersion, newVersion) || other.newVersion == newVersion)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,state,newVersion,errorCode);
}

@override
String toString() {
    return 'ActionItemResult(itemId: $itemId, state: $state, newVersion: $newVersion, errorCode: $errorCode)';
}


}

/// @nodoc
abstract mixin class _$ActionItemResultCopyWith<$Res> implements $ActionItemResultCopyWith<$Res> {
  factory _$ActionItemResultCopyWith(_ActionItemResult value, $Res Function(_ActionItemResult) _then) = __$ActionItemResultCopyWithImpl;
@override @useResult
$Res call({
 String itemId, ActionItemResultState state, String? newVersion, String? errorCode
});




}
/// @nodoc
class __$ActionItemResultCopyWithImpl<$Res>
    implements _$ActionItemResultCopyWith<$Res> {
  __$ActionItemResultCopyWithImpl(this._self, this._then);

  final _ActionItemResult _self;
  final $Res Function(_ActionItemResult) _then;

/// Create a copy of ActionItemResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? state = null,Object? newVersion = freezed,Object? errorCode = freezed,}) {
  return _then(_ActionItemResult(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as ActionItemResultState,newVersion: freezed == newVersion ? _self.newVersion : newVersion // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
