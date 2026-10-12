// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_view_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsHubViewState {

 String get search; NavigationIntent? get navigationIntent;
/// Create a copy of LogisticsHubViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsHubViewStateCopyWith<LogisticsHubViewState> get copyWith => _$LogisticsHubViewStateCopyWithImpl<LogisticsHubViewState>(this as LogisticsHubViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsHubViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsHubViewState&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as LogisticsHubViewState;
  return Object.hash(runtimeType,_this.search,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as LogisticsHubViewState;
  return 'LogisticsHubViewState(search: ${_this.search}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $LogisticsHubViewStateCopyWith<$Res>  {
  factory $LogisticsHubViewStateCopyWith(LogisticsHubViewState value, $Res Function(LogisticsHubViewState) _then) = _$LogisticsHubViewStateCopyWithImpl;
@useResult
$Res call({
 String search, NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$LogisticsHubViewStateCopyWithImpl<$Res>
    implements $LogisticsHubViewStateCopyWith<$Res> {
  _$LogisticsHubViewStateCopyWithImpl(this._self, this._then);

  final LogisticsHubViewState _self;
  final $Res Function(LogisticsHubViewState) _then;

/// Create a copy of LogisticsHubViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? navigationIntent = freezed,}) {
  return _then(LogisticsHubViewState(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsHubViewState].
extension LogisticsHubViewStatePatterns on LogisticsHubViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsHubViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsHubViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsHubViewState value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsHubViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsHubViewState value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsHubViewState() when $default != null:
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
case _LogisticsHubViewState() when $default != null:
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
case _LogisticsHubViewState():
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
case _LogisticsHubViewState() when $default != null:
return $default(_that.search,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsHubViewState implements LogisticsHubViewState {
  const _LogisticsHubViewState({this.search = '', this.navigationIntent});


@override@JsonKey() final  String search;
@override final  NavigationIntent? navigationIntent;

/// Create a copy of LogisticsHubViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsHubViewStateCopyWith<_LogisticsHubViewState> get copyWith => __$LogisticsHubViewStateCopyWithImpl<_LogisticsHubViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsHubViewState&&(identical(other.search, search) || other.search == search)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,search,navigationIntent);
}

@override
String toString() {
    return 'LogisticsHubViewState(search: $search, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$LogisticsHubViewStateCopyWith<$Res> implements $LogisticsHubViewStateCopyWith<$Res> {
  factory _$LogisticsHubViewStateCopyWith(_LogisticsHubViewState value, $Res Function(_LogisticsHubViewState) _then) = __$LogisticsHubViewStateCopyWithImpl;
@override @useResult
$Res call({
 String search, NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$LogisticsHubViewStateCopyWithImpl<$Res>
    implements _$LogisticsHubViewStateCopyWith<$Res> {
  __$LogisticsHubViewStateCopyWithImpl(this._self, this._then);

  final _LogisticsHubViewState _self;
  final $Res Function(_LogisticsHubViewState) _then;

/// Create a copy of LogisticsHubViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? navigationIntent = freezed,}) {
  return _then(_LogisticsHubViewState(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

/// @nodoc
mixin _$LogisticsWorkViewState {

 bool get shipmentConfirmed; bool get confirmationRequired;
/// Create a copy of LogisticsWorkViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkViewStateCopyWith<LogisticsWorkViewState> get copyWith => _$LogisticsWorkViewStateCopyWithImpl<LogisticsWorkViewState>(this as LogisticsWorkViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkViewState&&(identical(other.shipmentConfirmed, _this.shipmentConfirmed) || other.shipmentConfirmed == _this.shipmentConfirmed)&&(identical(other.confirmationRequired, _this.confirmationRequired) || other.confirmationRequired == _this.confirmationRequired));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkViewState;
  return Object.hash(runtimeType,_this.shipmentConfirmed,_this.confirmationRequired);
}

@override
String toString() {
  final _this = this as LogisticsWorkViewState;
  return 'LogisticsWorkViewState(shipmentConfirmed: ${_this.shipmentConfirmed}, confirmationRequired: ${_this.confirmationRequired})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkViewStateCopyWith<$Res>  {
  factory $LogisticsWorkViewStateCopyWith(LogisticsWorkViewState value, $Res Function(LogisticsWorkViewState) _then) = _$LogisticsWorkViewStateCopyWithImpl;
@useResult
$Res call({
 bool shipmentConfirmed, bool confirmationRequired
});




}
/// @nodoc
class _$LogisticsWorkViewStateCopyWithImpl<$Res>
    implements $LogisticsWorkViewStateCopyWith<$Res> {
  _$LogisticsWorkViewStateCopyWithImpl(this._self, this._then);

  final LogisticsWorkViewState _self;
  final $Res Function(LogisticsWorkViewState) _then;

/// Create a copy of LogisticsWorkViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shipmentConfirmed = null,Object? confirmationRequired = null,}) {
  return _then(LogisticsWorkViewState(
shipmentConfirmed: null == shipmentConfirmed ? _self.shipmentConfirmed : shipmentConfirmed // ignore: cast_nullable_to_non_nullable
as bool,confirmationRequired: null == confirmationRequired ? _self.confirmationRequired : confirmationRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsWorkViewState].
extension LogisticsWorkViewStatePatterns on LogisticsWorkViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsWorkViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsWorkViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsWorkViewState value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsWorkViewState value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool shipmentConfirmed,  bool confirmationRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkViewState() when $default != null:
return $default(_that.shipmentConfirmed,_that.confirmationRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool shipmentConfirmed,  bool confirmationRequired)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkViewState():
return $default(_that.shipmentConfirmed,_that.confirmationRequired);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool shipmentConfirmed,  bool confirmationRequired)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkViewState() when $default != null:
return $default(_that.shipmentConfirmed,_that.confirmationRequired);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkViewState implements LogisticsWorkViewState {
  const _LogisticsWorkViewState({this.shipmentConfirmed = false, this.confirmationRequired = false});


@override@JsonKey() final  bool shipmentConfirmed;
@override@JsonKey() final  bool confirmationRequired;

/// Create a copy of LogisticsWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsWorkViewStateCopyWith<_LogisticsWorkViewState> get copyWith => __$LogisticsWorkViewStateCopyWithImpl<_LogisticsWorkViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkViewState&&(identical(other.shipmentConfirmed, shipmentConfirmed) || other.shipmentConfirmed == shipmentConfirmed)&&(identical(other.confirmationRequired, confirmationRequired) || other.confirmationRequired == confirmationRequired));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shipmentConfirmed,confirmationRequired);
}

@override
String toString() {
    return 'LogisticsWorkViewState(shipmentConfirmed: $shipmentConfirmed, confirmationRequired: $confirmationRequired)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkViewStateCopyWith<$Res> implements $LogisticsWorkViewStateCopyWith<$Res> {
  factory _$LogisticsWorkViewStateCopyWith(_LogisticsWorkViewState value, $Res Function(_LogisticsWorkViewState) _then) = __$LogisticsWorkViewStateCopyWithImpl;
@override @useResult
$Res call({
 bool shipmentConfirmed, bool confirmationRequired
});




}
/// @nodoc
class __$LogisticsWorkViewStateCopyWithImpl<$Res>
    implements _$LogisticsWorkViewStateCopyWith<$Res> {
  __$LogisticsWorkViewStateCopyWithImpl(this._self, this._then);

  final _LogisticsWorkViewState _self;
  final $Res Function(_LogisticsWorkViewState) _then;

/// Create a copy of LogisticsWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shipmentConfirmed = null,Object? confirmationRequired = null,}) {
  return _then(_LogisticsWorkViewState(
shipmentConfirmed: null == shipmentConfirmed ? _self.shipmentConfirmed : shipmentConfirmed // ignore: cast_nullable_to_non_nullable
as bool,confirmationRequired: null == confirmationRequired ? _self.confirmationRequired : confirmationRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
