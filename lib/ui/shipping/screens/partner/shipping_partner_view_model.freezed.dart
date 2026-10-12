// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shipping_partner_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShippingPartnerViewState {

 NavigationIntent? get navigationIntent; String get search;
/// Create a copy of ShippingPartnerViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShippingPartnerViewStateCopyWith<ShippingPartnerViewState> get copyWith => _$ShippingPartnerViewStateCopyWithImpl<ShippingPartnerViewState>(this as ShippingPartnerViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShippingPartnerViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShippingPartnerViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.search, _this.search) || other.search == _this.search));
}


@override
int get hashCode {
  final _this = this as ShippingPartnerViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.search);
}

@override
String toString() {
  final _this = this as ShippingPartnerViewState;
  return 'ShippingPartnerViewState(navigationIntent: ${_this.navigationIntent}, search: ${_this.search})';
}


}

/// @nodoc
abstract mixin class $ShippingPartnerViewStateCopyWith<$Res>  {
  factory $ShippingPartnerViewStateCopyWith(ShippingPartnerViewState value, $Res Function(ShippingPartnerViewState) _then) = _$ShippingPartnerViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String search
});




}
/// @nodoc
class _$ShippingPartnerViewStateCopyWithImpl<$Res>
    implements $ShippingPartnerViewStateCopyWith<$Res> {
  _$ShippingPartnerViewStateCopyWithImpl(this._self, this._then);

  final ShippingPartnerViewState _self;
  final $Res Function(ShippingPartnerViewState) _then;

/// Create a copy of ShippingPartnerViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? search = null,}) {
  return _then(ShippingPartnerViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ShippingPartnerViewState].
extension ShippingPartnerViewStatePatterns on ShippingPartnerViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShippingPartnerViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShippingPartnerViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShippingPartnerViewState value)  $default,){
final _that = this;
switch (_that) {
case _ShippingPartnerViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShippingPartnerViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ShippingPartnerViewState() when $default != null:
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
case _ShippingPartnerViewState() when $default != null:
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
case _ShippingPartnerViewState():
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
case _ShippingPartnerViewState() when $default != null:
return $default(_that.navigationIntent,_that.search);case _:
  return null;

}
}

}

/// @nodoc


class _ShippingPartnerViewState implements ShippingPartnerViewState {
  const _ShippingPartnerViewState({this.navigationIntent, this.search = ''});
  

@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String search;

/// Create a copy of ShippingPartnerViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShippingPartnerViewStateCopyWith<_ShippingPartnerViewState> get copyWith => __$ShippingPartnerViewStateCopyWithImpl<_ShippingPartnerViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShippingPartnerViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.search, search) || other.search == search));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,search);
}

@override
String toString() {
    return 'ShippingPartnerViewState(navigationIntent: $navigationIntent, search: $search)';
}


}

/// @nodoc
abstract mixin class _$ShippingPartnerViewStateCopyWith<$Res> implements $ShippingPartnerViewStateCopyWith<$Res> {
  factory _$ShippingPartnerViewStateCopyWith(_ShippingPartnerViewState value, $Res Function(_ShippingPartnerViewState) _then) = __$ShippingPartnerViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String search
});




}
/// @nodoc
class __$ShippingPartnerViewStateCopyWithImpl<$Res>
    implements _$ShippingPartnerViewStateCopyWith<$Res> {
  __$ShippingPartnerViewStateCopyWithImpl(this._self, this._then);

  final _ShippingPartnerViewState _self;
  final $Res Function(_ShippingPartnerViewState) _then;

/// Create a copy of ShippingPartnerViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? search = null,}) {
  return _then(_ShippingPartnerViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
