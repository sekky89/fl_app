// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_selection_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemSelectionViewState {

 String get search; NavigationIntent? get navigationIntent;
/// Create a copy of ItemSelectionViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemSelectionViewStateCopyWith<ItemSelectionViewState> get copyWith => _$ItemSelectionViewStateCopyWithImpl<ItemSelectionViewState>(this as ItemSelectionViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ItemSelectionViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemSelectionViewState&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as ItemSelectionViewState;
  return Object.hash(runtimeType,_this.search,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as ItemSelectionViewState;
  return 'ItemSelectionViewState(search: ${_this.search}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $ItemSelectionViewStateCopyWith<$Res>  {
  factory $ItemSelectionViewStateCopyWith(ItemSelectionViewState value, $Res Function(ItemSelectionViewState) _then) = _$ItemSelectionViewStateCopyWithImpl;
@useResult
$Res call({
 String search, NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$ItemSelectionViewStateCopyWithImpl<$Res>
    implements $ItemSelectionViewStateCopyWith<$Res> {
  _$ItemSelectionViewStateCopyWithImpl(this._self, this._then);

  final ItemSelectionViewState _self;
  final $Res Function(ItemSelectionViewState) _then;

/// Create a copy of ItemSelectionViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? navigationIntent = freezed,}) {
  return _then(ItemSelectionViewState(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemSelectionViewState].
extension ItemSelectionViewStatePatterns on ItemSelectionViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemSelectionViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemSelectionViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemSelectionViewState value)  $default,){
final _that = this;
switch (_that) {
case _ItemSelectionViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemSelectionViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ItemSelectionViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemSelectionViewState() when $default != null:
return $default(_that.search,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  NavigationIntent? navigationIntent)  $default,) {final _that = this;
switch (_that) {
case _ItemSelectionViewState():
return $default(_that.search,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  NavigationIntent? navigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _ItemSelectionViewState() when $default != null:
return $default(_that.search,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _ItemSelectionViewState implements ItemSelectionViewState {
  const _ItemSelectionViewState({this.search = '', this.navigationIntent});


@override@JsonKey() final  String search;
@override final  NavigationIntent? navigationIntent;

/// Create a copy of ItemSelectionViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemSelectionViewStateCopyWith<_ItemSelectionViewState> get copyWith => __$ItemSelectionViewStateCopyWithImpl<_ItemSelectionViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemSelectionViewState&&(identical(other.search, search) || other.search == search)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,search,navigationIntent);
}

@override
String toString() {
    return 'ItemSelectionViewState(search: $search, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$ItemSelectionViewStateCopyWith<$Res> implements $ItemSelectionViewStateCopyWith<$Res> {
  factory _$ItemSelectionViewStateCopyWith(_ItemSelectionViewState value, $Res Function(_ItemSelectionViewState) _then) = __$ItemSelectionViewStateCopyWithImpl;
@override @useResult
$Res call({
 String search, NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$ItemSelectionViewStateCopyWithImpl<$Res>
    implements _$ItemSelectionViewStateCopyWith<$Res> {
  __$ItemSelectionViewStateCopyWithImpl(this._self, this._then);

  final _ItemSelectionViewState _self;
  final $Res Function(_ItemSelectionViewState) _then;

/// Create a copy of ItemSelectionViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? navigationIntent = freezed,}) {
  return _then(_ItemSelectionViewState(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
