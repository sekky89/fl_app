// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_counts_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockCountsViewState {

 String get quantity; NavigationIntent? get navigationIntent;
/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockCountsViewStateCopyWith<StockCountsViewState> get copyWith => _$StockCountsViewStateCopyWithImpl<StockCountsViewState>(this as StockCountsViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockCountsViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockCountsViewState&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as StockCountsViewState;
  return Object.hash(runtimeType,_this.quantity,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as StockCountsViewState;
  return 'StockCountsViewState(quantity: ${_this.quantity}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $StockCountsViewStateCopyWith<$Res>  {
  factory $StockCountsViewStateCopyWith(StockCountsViewState value, $Res Function(StockCountsViewState) _then) = _$StockCountsViewStateCopyWithImpl;
@useResult
$Res call({
 String quantity, NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$StockCountsViewStateCopyWithImpl<$Res>
    implements $StockCountsViewStateCopyWith<$Res> {
  _$StockCountsViewStateCopyWithImpl(this._self, this._then);

  final StockCountsViewState _self;
  final $Res Function(StockCountsViewState) _then;

/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? navigationIntent = freezed,}) {
  return _then(StockCountsViewState(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockCountsViewState].
extension StockCountsViewStatePatterns on StockCountsViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockCountsViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockCountsViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockCountsViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockCountsViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String quantity,  NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
return $default(_that.quantity,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String quantity,  NavigationIntent? navigationIntent)  $default,) {final _that = this;
switch (_that) {
case _StockCountsViewState():
return $default(_that.quantity,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String quantity,  NavigationIntent? navigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
return $default(_that.quantity,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _StockCountsViewState implements StockCountsViewState {
  const _StockCountsViewState({this.quantity = '', this.navigationIntent});
  

@override@JsonKey() final  String quantity;
@override final  NavigationIntent? navigationIntent;

/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockCountsViewStateCopyWith<_StockCountsViewState> get copyWith => __$StockCountsViewStateCopyWithImpl<_StockCountsViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockCountsViewState&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quantity,navigationIntent);
}

@override
String toString() {
    return 'StockCountsViewState(quantity: $quantity, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$StockCountsViewStateCopyWith<$Res> implements $StockCountsViewStateCopyWith<$Res> {
  factory _$StockCountsViewStateCopyWith(_StockCountsViewState value, $Res Function(_StockCountsViewState) _then) = __$StockCountsViewStateCopyWithImpl;
@override @useResult
$Res call({
 String quantity, NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$StockCountsViewStateCopyWithImpl<$Res>
    implements _$StockCountsViewStateCopyWith<$Res> {
  __$StockCountsViewStateCopyWithImpl(this._self, this._then);

  final _StockCountsViewState _self;
  final $Res Function(_StockCountsViewState) _then;

/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? navigationIntent = freezed,}) {
  return _then(_StockCountsViewState(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
