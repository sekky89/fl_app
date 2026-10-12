// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_reservations_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockReservationsViewState {

 String get quantity; NavigationIntent? get navigationIntent;
/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockReservationsViewStateCopyWith<StockReservationsViewState> get copyWith => _$StockReservationsViewStateCopyWithImpl<StockReservationsViewState>(this as StockReservationsViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockReservationsViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockReservationsViewState&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as StockReservationsViewState;
  return Object.hash(runtimeType,_this.quantity,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as StockReservationsViewState;
  return 'StockReservationsViewState(quantity: ${_this.quantity}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $StockReservationsViewStateCopyWith<$Res>  {
  factory $StockReservationsViewStateCopyWith(StockReservationsViewState value, $Res Function(StockReservationsViewState) _then) = _$StockReservationsViewStateCopyWithImpl;
@useResult
$Res call({
 String quantity, NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$StockReservationsViewStateCopyWithImpl<$Res>
    implements $StockReservationsViewStateCopyWith<$Res> {
  _$StockReservationsViewStateCopyWithImpl(this._self, this._then);

  final StockReservationsViewState _self;
  final $Res Function(StockReservationsViewState) _then;

/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? navigationIntent = freezed,}) {
  return _then(StockReservationsViewState(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockReservationsViewState].
extension StockReservationsViewStatePatterns on StockReservationsViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockReservationsViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockReservationsViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockReservationsViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockReservationsViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockReservationsViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockReservationsViewState() when $default != null:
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
case _StockReservationsViewState() when $default != null:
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
case _StockReservationsViewState():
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
case _StockReservationsViewState() when $default != null:
return $default(_that.quantity,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _StockReservationsViewState implements StockReservationsViewState {
  const _StockReservationsViewState({this.quantity = '', this.navigationIntent});
  

@override@JsonKey() final  String quantity;
@override final  NavigationIntent? navigationIntent;

/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockReservationsViewStateCopyWith<_StockReservationsViewState> get copyWith => __$StockReservationsViewStateCopyWithImpl<_StockReservationsViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockReservationsViewState&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quantity,navigationIntent);
}

@override
String toString() {
    return 'StockReservationsViewState(quantity: $quantity, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$StockReservationsViewStateCopyWith<$Res> implements $StockReservationsViewStateCopyWith<$Res> {
  factory _$StockReservationsViewStateCopyWith(_StockReservationsViewState value, $Res Function(_StockReservationsViewState) _then) = __$StockReservationsViewStateCopyWithImpl;
@override @useResult
$Res call({
 String quantity, NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$StockReservationsViewStateCopyWithImpl<$Res>
    implements _$StockReservationsViewStateCopyWith<$Res> {
  __$StockReservationsViewStateCopyWithImpl(this._self, this._then);

  final _StockReservationsViewState _self;
  final $Res Function(_StockReservationsViewState) _then;

/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? navigationIntent = freezed,}) {
  return _then(_StockReservationsViewState(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
