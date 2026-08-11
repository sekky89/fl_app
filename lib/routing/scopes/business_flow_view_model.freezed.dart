// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_flow_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BusinessFlowState {

 String? get selectedItemId; bool get isProcessing;
/// Create a copy of BusinessFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessFlowStateCopyWith<BusinessFlowState> get copyWith => _$BusinessFlowStateCopyWithImpl<BusinessFlowState>(this as BusinessFlowState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessFlowState&&(identical(other.selectedItemId, selectedItemId) || other.selectedItemId == selectedItemId)&&(identical(other.isProcessing, isProcessing) || other.isProcessing == isProcessing));
}


@override
int get hashCode => Object.hash(runtimeType,selectedItemId,isProcessing);

@override
String toString() {
  return 'BusinessFlowState(selectedItemId: $selectedItemId, isProcessing: $isProcessing)';
}


}

/// @nodoc
abstract mixin class $BusinessFlowStateCopyWith<$Res>  {
  factory $BusinessFlowStateCopyWith(BusinessFlowState value, $Res Function(BusinessFlowState) _then) = _$BusinessFlowStateCopyWithImpl;
@useResult
$Res call({
 String? selectedItemId, bool isProcessing
});




}
/// @nodoc
class _$BusinessFlowStateCopyWithImpl<$Res>
    implements $BusinessFlowStateCopyWith<$Res> {
  _$BusinessFlowStateCopyWithImpl(this._self, this._then);

  final BusinessFlowState _self;
  final $Res Function(BusinessFlowState) _then;

/// Create a copy of BusinessFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedItemId = freezed,Object? isProcessing = null,}) {
  return _then(_self.copyWith(
selectedItemId: freezed == selectedItemId ? _self.selectedItemId : selectedItemId // ignore: cast_nullable_to_non_nullable
as String?,isProcessing: null == isProcessing ? _self.isProcessing : isProcessing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessFlowState].
extension BusinessFlowStatePatterns on BusinessFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessFlowState value)  $default,){
final _that = this;
switch (_that) {
case _BusinessFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? selectedItemId,  bool isProcessing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessFlowState() when $default != null:
return $default(_that.selectedItemId,_that.isProcessing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? selectedItemId,  bool isProcessing)  $default,) {final _that = this;
switch (_that) {
case _BusinessFlowState():
return $default(_that.selectedItemId,_that.isProcessing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? selectedItemId,  bool isProcessing)?  $default,) {final _that = this;
switch (_that) {
case _BusinessFlowState() when $default != null:
return $default(_that.selectedItemId,_that.isProcessing);case _:
  return null;

}
}

}

/// @nodoc


class _BusinessFlowState implements BusinessFlowState {
  const _BusinessFlowState({this.selectedItemId, this.isProcessing = false});
  

@override final  String? selectedItemId;
@override@JsonKey() final  bool isProcessing;

/// Create a copy of BusinessFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessFlowStateCopyWith<_BusinessFlowState> get copyWith => __$BusinessFlowStateCopyWithImpl<_BusinessFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessFlowState&&(identical(other.selectedItemId, selectedItemId) || other.selectedItemId == selectedItemId)&&(identical(other.isProcessing, isProcessing) || other.isProcessing == isProcessing));
}


@override
int get hashCode => Object.hash(runtimeType,selectedItemId,isProcessing);

@override
String toString() {
  return 'BusinessFlowState(selectedItemId: $selectedItemId, isProcessing: $isProcessing)';
}


}

/// @nodoc
abstract mixin class _$BusinessFlowStateCopyWith<$Res> implements $BusinessFlowStateCopyWith<$Res> {
  factory _$BusinessFlowStateCopyWith(_BusinessFlowState value, $Res Function(_BusinessFlowState) _then) = __$BusinessFlowStateCopyWithImpl;
@override @useResult
$Res call({
 String? selectedItemId, bool isProcessing
});




}
/// @nodoc
class __$BusinessFlowStateCopyWithImpl<$Res>
    implements _$BusinessFlowStateCopyWith<$Res> {
  __$BusinessFlowStateCopyWithImpl(this._self, this._then);

  final _BusinessFlowState _self;
  final $Res Function(_BusinessFlowState) _then;

/// Create a copy of BusinessFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedItemId = freezed,Object? isProcessing = null,}) {
  return _then(_BusinessFlowState(
selectedItemId: freezed == selectedItemId ? _self.selectedItemId : selectedItemId // ignore: cast_nullable_to_non_nullable
as String?,isProcessing: null == isProcessing ? _self.isProcessing : isProcessing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
