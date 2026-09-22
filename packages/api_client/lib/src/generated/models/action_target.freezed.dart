// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_target.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionTarget {

 String get itemId; String get expectedVersion; List<ActionInput> get inputs;
/// Create a copy of ActionTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActionTargetCopyWith<ActionTarget> get copyWith => _$ActionTargetCopyWithImpl<ActionTarget>(this as ActionTarget, _$identity);

  /// Serializes this ActionTarget to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActionTarget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActionTarget&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.expectedVersion, _this.expectedVersion) || other.expectedVersion == _this.expectedVersion)&&const DeepCollectionEquality().equals(other.inputs, _this.inputs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActionTarget;
  return Object.hash(runtimeType,_this.itemId,_this.expectedVersion,const DeepCollectionEquality().hash(_this.inputs));
}

@override
String toString() {
  final _this = this as ActionTarget;
  return 'ActionTarget(itemId: ${_this.itemId}, expectedVersion: ${_this.expectedVersion}, inputs: ${_this.inputs})';
}


}

/// @nodoc
abstract mixin class $ActionTargetCopyWith<$Res>  {
  factory $ActionTargetCopyWith(ActionTarget value, $Res Function(ActionTarget) _then) = _$ActionTargetCopyWithImpl;
@useResult
$Res call({
 String itemId, String expectedVersion, List<ActionInput> inputs
});




}
/// @nodoc
class _$ActionTargetCopyWithImpl<$Res>
    implements $ActionTargetCopyWith<$Res> {
  _$ActionTargetCopyWithImpl(this._self, this._then);

  final ActionTarget _self;
  final $Res Function(ActionTarget) _then;

/// Create a copy of ActionTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? expectedVersion = null,Object? inputs = null,}) {
  return _then(ActionTarget(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as String,inputs: null == inputs ? _self.inputs : inputs // ignore: cast_nullable_to_non_nullable
as List<ActionInput>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActionTarget].
extension ActionTargetPatterns on ActionTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActionTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActionTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActionTarget value)  $default,){
final _that = this;
switch (_that) {
case _ActionTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActionTarget value)?  $default,){
final _that = this;
switch (_that) {
case _ActionTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String expectedVersion,  List<ActionInput> inputs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActionTarget() when $default != null:
return $default(_that.itemId,_that.expectedVersion,_that.inputs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String expectedVersion,  List<ActionInput> inputs)  $default,) {final _that = this;
switch (_that) {
case _ActionTarget():
return $default(_that.itemId,_that.expectedVersion,_that.inputs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String expectedVersion,  List<ActionInput> inputs)?  $default,) {final _that = this;
switch (_that) {
case _ActionTarget() when $default != null:
return $default(_that.itemId,_that.expectedVersion,_that.inputs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActionTarget implements ActionTarget {
  const _ActionTarget({required this.itemId, required this.expectedVersion, required  List<ActionInput> inputs}): _inputs = inputs;
  factory _ActionTarget.fromJson(Map<String, dynamic> json) => _$ActionTargetFromJson(json);

@override final  String itemId;
@override final  String expectedVersion;
 final  List<ActionInput> _inputs;
@override List<ActionInput> get inputs {
  if (_inputs is EqualUnmodifiableListView) return _inputs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_inputs);
}


/// Create a copy of ActionTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActionTargetCopyWith<_ActionTarget> get copyWith => __$ActionTargetCopyWithImpl<_ActionTarget>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActionTargetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActionTarget&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion)&&const DeepCollectionEquality().equals(other.inputs, _inputs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,expectedVersion,const DeepCollectionEquality().hash(_inputs));
}

@override
String toString() {
    return 'ActionTarget(itemId: $itemId, expectedVersion: $expectedVersion, inputs: $inputs)';
}


}

/// @nodoc
abstract mixin class _$ActionTargetCopyWith<$Res> implements $ActionTargetCopyWith<$Res> {
  factory _$ActionTargetCopyWith(_ActionTarget value, $Res Function(_ActionTarget) _then) = __$ActionTargetCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String expectedVersion, List<ActionInput> inputs
});




}
/// @nodoc
class __$ActionTargetCopyWithImpl<$Res>
    implements _$ActionTargetCopyWith<$Res> {
  __$ActionTargetCopyWithImpl(this._self, this._then);

  final _ActionTarget _self;
  final $Res Function(_ActionTarget) _then;

/// Create a copy of ActionTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? expectedVersion = null,Object? inputs = null,}) {
  return _then(_ActionTarget(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as String,inputs: null == inputs ? _self._inputs : inputs // ignore: cast_nullable_to_non_nullable
as List<ActionInput>,
  ));
}


}

// dart format on
