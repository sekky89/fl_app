// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_overview_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockOverviewViewState {

 NavigationIntent? get navigationIntent;
/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockOverviewViewStateCopyWith<StockOverviewViewState> get copyWith => _$StockOverviewViewStateCopyWithImpl<StockOverviewViewState>(this as StockOverviewViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockOverviewViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockOverviewViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as StockOverviewViewState;
  return Object.hash(runtimeType,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as StockOverviewViewState;
  return 'StockOverviewViewState(navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $StockOverviewViewStateCopyWith<$Res>  {
  factory $StockOverviewViewStateCopyWith(StockOverviewViewState value, $Res Function(StockOverviewViewState) _then) = _$StockOverviewViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$StockOverviewViewStateCopyWithImpl<$Res>
    implements $StockOverviewViewStateCopyWith<$Res> {
  _$StockOverviewViewStateCopyWithImpl(this._self, this._then);

  final StockOverviewViewState _self;
  final $Res Function(StockOverviewViewState) _then;

/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,}) {
  return _then(StockOverviewViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockOverviewViewState].
extension StockOverviewViewStatePatterns on StockOverviewViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockOverviewViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockOverviewViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockOverviewViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockOverviewViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
return $default(_that.navigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent)  $default,) {final _that = this;
switch (_that) {
case _StockOverviewViewState():
return $default(_that.navigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
return $default(_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _StockOverviewViewState implements StockOverviewViewState {
  const _StockOverviewViewState({this.navigationIntent});
  

@override final  NavigationIntent? navigationIntent;

/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockOverviewViewStateCopyWith<_StockOverviewViewState> get copyWith => __$StockOverviewViewStateCopyWithImpl<_StockOverviewViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockOverviewViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent);
}

@override
String toString() {
    return 'StockOverviewViewState(navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$StockOverviewViewStateCopyWith<$Res> implements $StockOverviewViewStateCopyWith<$Res> {
  factory _$StockOverviewViewStateCopyWith(_StockOverviewViewState value, $Res Function(_StockOverviewViewState) _then) = __$StockOverviewViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$StockOverviewViewStateCopyWithImpl<$Res>
    implements _$StockOverviewViewStateCopyWith<$Res> {
  __$StockOverviewViewStateCopyWithImpl(this._self, this._then);

  final _StockOverviewViewState _self;
  final $Res Function(_StockOverviewViewState) _then;

/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,}) {
  return _then(_StockOverviewViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
