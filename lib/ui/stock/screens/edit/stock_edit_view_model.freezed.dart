// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_edit_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockEditViewState {

 String get quantity; NavigationIntent? get navigationIntent;
/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockEditViewStateCopyWith<StockEditViewState> get copyWith => _$StockEditViewStateCopyWithImpl<StockEditViewState>(this as StockEditViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockEditViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockEditViewState&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as StockEditViewState;
  return Object.hash(runtimeType,_this.quantity,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as StockEditViewState;
  return 'StockEditViewState(quantity: ${_this.quantity}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $StockEditViewStateCopyWith<$Res>  {
  factory $StockEditViewStateCopyWith(StockEditViewState value, $Res Function(StockEditViewState) _then) = _$StockEditViewStateCopyWithImpl;
@useResult
$Res call({
 String quantity, NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$StockEditViewStateCopyWithImpl<$Res>
    implements $StockEditViewStateCopyWith<$Res> {
  _$StockEditViewStateCopyWithImpl(this._self, this._then);

  final StockEditViewState _self;
  final $Res Function(StockEditViewState) _then;

/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quantity = null,Object? navigationIntent = freezed,}) {
  return _then(StockEditViewState(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockEditViewState].
extension StockEditViewStatePatterns on StockEditViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockEditViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockEditViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockEditViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockEditViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockEditViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockEditViewState() when $default != null:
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
case _StockEditViewState() when $default != null:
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
case _StockEditViewState():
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
case _StockEditViewState() when $default != null:
return $default(_that.quantity,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _StockEditViewState implements StockEditViewState {
  const _StockEditViewState({this.quantity = '', this.navigationIntent});
  

@override@JsonKey() final  String quantity;
@override final  NavigationIntent? navigationIntent;

/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockEditViewStateCopyWith<_StockEditViewState> get copyWith => __$StockEditViewStateCopyWithImpl<_StockEditViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockEditViewState&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,quantity,navigationIntent);
}

@override
String toString() {
    return 'StockEditViewState(quantity: $quantity, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$StockEditViewStateCopyWith<$Res> implements $StockEditViewStateCopyWith<$Res> {
  factory _$StockEditViewStateCopyWith(_StockEditViewState value, $Res Function(_StockEditViewState) _then) = __$StockEditViewStateCopyWithImpl;
@override @useResult
$Res call({
 String quantity, NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$StockEditViewStateCopyWithImpl<$Res>
    implements _$StockEditViewStateCopyWith<$Res> {
  __$StockEditViewStateCopyWithImpl(this._self, this._then);

  final _StockEditViewState _self;
  final $Res Function(_StockEditViewState) _then;

/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quantity = null,Object? navigationIntent = freezed,}) {
  return _then(_StockEditViewState(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
