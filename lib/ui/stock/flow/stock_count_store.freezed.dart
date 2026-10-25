// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_count_store.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockCountState {

 LogisticsCount? get count; bool get busy;
/// Create a copy of StockCountState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockCountStateCopyWith<StockCountState> get copyWith => _$StockCountStateCopyWithImpl<StockCountState>(this as StockCountState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockCountState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockCountState&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.busy, _this.busy) || other.busy == _this.busy));
}


@override
int get hashCode {
  final _this = this as StockCountState;
  return Object.hash(runtimeType,_this.count,_this.busy);
}

@override
String toString() {
  final _this = this as StockCountState;
  return 'StockCountState(count: ${_this.count}, busy: ${_this.busy})';
}


}

/// @nodoc
abstract mixin class $StockCountStateCopyWith<$Res>  {
  factory $StockCountStateCopyWith(StockCountState value, $Res Function(StockCountState) _then) = _$StockCountStateCopyWithImpl;
@useResult
$Res call({
 LogisticsCount? count, bool busy
});


$LogisticsCountCopyWith<$Res>? get count;

}
/// @nodoc
class _$StockCountStateCopyWithImpl<$Res>
    implements $StockCountStateCopyWith<$Res> {
  _$StockCountStateCopyWithImpl(this._self, this._then);

  final StockCountState _self;
  final $Res Function(StockCountState) _then;

/// Create a copy of StockCountState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = freezed,Object? busy = null,}) {
  return _then(StockCountState(
count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as LogisticsCount?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of StockCountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCountCopyWith<$Res>? get count {
    if (_self.count == null) {
    return null;
  }

  return $LogisticsCountCopyWith<$Res>(_self.count!, (value) {
    return _then(_self.copyWith(count: value));
  });
}
}


/// Adds pattern-matching-related methods to [StockCountState].
extension StockCountStatePatterns on StockCountState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockCountState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockCountState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockCountState value)  $default,){
final _that = this;
switch (_that) {
case _StockCountState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockCountState value)?  $default,){
final _that = this;
switch (_that) {
case _StockCountState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsCount? count,  bool busy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockCountState() when $default != null:
return $default(_that.count,_that.busy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsCount? count,  bool busy)  $default,) {final _that = this;
switch (_that) {
case _StockCountState():
return $default(_that.count,_that.busy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsCount? count,  bool busy)?  $default,) {final _that = this;
switch (_that) {
case _StockCountState() when $default != null:
return $default(_that.count,_that.busy);case _:
  return null;

}
}

}

/// @nodoc


class _StockCountState implements StockCountState {
  const _StockCountState({this.count, this.busy = false});


@override final  LogisticsCount? count;
@override@JsonKey() final  bool busy;

/// Create a copy of StockCountState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockCountStateCopyWith<_StockCountState> get copyWith => __$StockCountStateCopyWithImpl<_StockCountState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockCountState&&(identical(other.count, count) || other.count == count)&&(identical(other.busy, busy) || other.busy == busy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,busy);
}

@override
String toString() {
    return 'StockCountState(count: $count, busy: $busy)';
}


}

/// @nodoc
abstract mixin class _$StockCountStateCopyWith<$Res> implements $StockCountStateCopyWith<$Res> {
  factory _$StockCountStateCopyWith(_StockCountState value, $Res Function(_StockCountState) _then) = __$StockCountStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsCount? count, bool busy
});


@override $LogisticsCountCopyWith<$Res>? get count;

}
/// @nodoc
class __$StockCountStateCopyWithImpl<$Res>
    implements _$StockCountStateCopyWith<$Res> {
  __$StockCountStateCopyWithImpl(this._self, this._then);

  final _StockCountState _self;
  final $Res Function(_StockCountState) _then;

/// Create a copy of StockCountState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = freezed,Object? busy = null,}) {
  return _then(_StockCountState(
count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as LogisticsCount?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of StockCountState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCountCopyWith<$Res>? get count {
    if (_self.count == null) {
    return null;
  }

  return $LogisticsCountCopyWith<$Res>(_self.count!, (value) {
    return _then(_self.copyWith(count: value));
  });
}
}

// dart format on
