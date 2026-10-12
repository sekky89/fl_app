// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picking_item_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickingItemViewState {

 NavigationIntent? get navigationIntent; String get search;
/// Create a copy of PickingItemViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickingItemViewStateCopyWith<PickingItemViewState> get copyWith => _$PickingItemViewStateCopyWithImpl<PickingItemViewState>(this as PickingItemViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PickingItemViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingItemViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.search, _this.search) || other.search == _this.search));
}


@override
int get hashCode {
  final _this = this as PickingItemViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.search);
}

@override
String toString() {
  final _this = this as PickingItemViewState;
  return 'PickingItemViewState(navigationIntent: ${_this.navigationIntent}, search: ${_this.search})';
}


}

/// @nodoc
abstract mixin class $PickingItemViewStateCopyWith<$Res>  {
  factory $PickingItemViewStateCopyWith(PickingItemViewState value, $Res Function(PickingItemViewState) _then) = _$PickingItemViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String search
});




}
/// @nodoc
class _$PickingItemViewStateCopyWithImpl<$Res>
    implements $PickingItemViewStateCopyWith<$Res> {
  _$PickingItemViewStateCopyWithImpl(this._self, this._then);

  final PickingItemViewState _self;
  final $Res Function(PickingItemViewState) _then;

/// Create a copy of PickingItemViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? search = null,}) {
  return _then(PickingItemViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PickingItemViewState].
extension PickingItemViewStatePatterns on PickingItemViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickingItemViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickingItemViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickingItemViewState value)  $default,){
final _that = this;
switch (_that) {
case _PickingItemViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickingItemViewState value)?  $default,){
final _that = this;
switch (_that) {
case _PickingItemViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String search)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickingItemViewState() when $default != null:
return $default(_that.navigationIntent,_that.search);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String search)  $default,) {final _that = this;
switch (_that) {
case _PickingItemViewState():
return $default(_that.navigationIntent,_that.search);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String search)?  $default,) {final _that = this;
switch (_that) {
case _PickingItemViewState() when $default != null:
return $default(_that.navigationIntent,_that.search);case _:
  return null;

}
}

}

/// @nodoc


class _PickingItemViewState implements PickingItemViewState {
  const _PickingItemViewState({this.navigationIntent, this.search = ''});
  

@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String search;

/// Create a copy of PickingItemViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickingItemViewStateCopyWith<_PickingItemViewState> get copyWith => __$PickingItemViewStateCopyWithImpl<_PickingItemViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickingItemViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.search, search) || other.search == search));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,search);
}

@override
String toString() {
    return 'PickingItemViewState(navigationIntent: $navigationIntent, search: $search)';
}


}

/// @nodoc
abstract mixin class _$PickingItemViewStateCopyWith<$Res> implements $PickingItemViewStateCopyWith<$Res> {
  factory _$PickingItemViewStateCopyWith(_PickingItemViewState value, $Res Function(_PickingItemViewState) _then) = __$PickingItemViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String search
});




}
/// @nodoc
class __$PickingItemViewStateCopyWithImpl<$Res>
    implements _$PickingItemViewStateCopyWith<$Res> {
  __$PickingItemViewStateCopyWithImpl(this._self, this._then);

  final _PickingItemViewState _self;
  final $Res Function(_PickingItemViewState) _then;

/// Create a copy of PickingItemViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? search = null,}) {
  return _then(_PickingItemViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
