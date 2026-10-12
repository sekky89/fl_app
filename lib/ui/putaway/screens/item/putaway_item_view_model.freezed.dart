// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'putaway_item_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PutawayItemViewState {

 NavigationIntent? get navigationIntent; String get search;
/// Create a copy of PutawayItemViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PutawayItemViewStateCopyWith<PutawayItemViewState> get copyWith => _$PutawayItemViewStateCopyWithImpl<PutawayItemViewState>(this as PutawayItemViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PutawayItemViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PutawayItemViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.search, _this.search) || other.search == _this.search));
}


@override
int get hashCode {
  final _this = this as PutawayItemViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.search);
}

@override
String toString() {
  final _this = this as PutawayItemViewState;
  return 'PutawayItemViewState(navigationIntent: ${_this.navigationIntent}, search: ${_this.search})';
}


}

/// @nodoc
abstract mixin class $PutawayItemViewStateCopyWith<$Res>  {
  factory $PutawayItemViewStateCopyWith(PutawayItemViewState value, $Res Function(PutawayItemViewState) _then) = _$PutawayItemViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String search
});




}
/// @nodoc
class _$PutawayItemViewStateCopyWithImpl<$Res>
    implements $PutawayItemViewStateCopyWith<$Res> {
  _$PutawayItemViewStateCopyWithImpl(this._self, this._then);

  final PutawayItemViewState _self;
  final $Res Function(PutawayItemViewState) _then;

/// Create a copy of PutawayItemViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? search = null,}) {
  return _then(PutawayItemViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PutawayItemViewState].
extension PutawayItemViewStatePatterns on PutawayItemViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PutawayItemViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PutawayItemViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PutawayItemViewState value)  $default,){
final _that = this;
switch (_that) {
case _PutawayItemViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PutawayItemViewState value)?  $default,){
final _that = this;
switch (_that) {
case _PutawayItemViewState() when $default != null:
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
case _PutawayItemViewState() when $default != null:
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
case _PutawayItemViewState():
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
case _PutawayItemViewState() when $default != null:
return $default(_that.navigationIntent,_that.search);case _:
  return null;

}
}

}

/// @nodoc


class _PutawayItemViewState implements PutawayItemViewState {
  const _PutawayItemViewState({this.navigationIntent, this.search = ''});
  

@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String search;

/// Create a copy of PutawayItemViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PutawayItemViewStateCopyWith<_PutawayItemViewState> get copyWith => __$PutawayItemViewStateCopyWithImpl<_PutawayItemViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PutawayItemViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.search, search) || other.search == search));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,search);
}

@override
String toString() {
    return 'PutawayItemViewState(navigationIntent: $navigationIntent, search: $search)';
}


}

/// @nodoc
abstract mixin class _$PutawayItemViewStateCopyWith<$Res> implements $PutawayItemViewStateCopyWith<$Res> {
  factory _$PutawayItemViewStateCopyWith(_PutawayItemViewState value, $Res Function(_PutawayItemViewState) _then) = __$PutawayItemViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String search
});




}
/// @nodoc
class __$PutawayItemViewStateCopyWithImpl<$Res>
    implements _$PutawayItemViewStateCopyWith<$Res> {
  __$PutawayItemViewStateCopyWithImpl(this._self, this._then);

  final _PutawayItemViewState _self;
  final $Res Function(_PutawayItemViewState) _then;

/// Create a copy of PutawayItemViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? search = null,}) {
  return _then(_PutawayItemViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
