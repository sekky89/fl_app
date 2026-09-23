// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_recognition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryRecognitionAccepted {

 InventoryScanResult get scanResult;
/// Create a copy of InventoryRecognitionAccepted
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryRecognitionAcceptedCopyWith<InventoryRecognitionAccepted> get copyWith => _$InventoryRecognitionAcceptedCopyWithImpl<InventoryRecognitionAccepted>(this as InventoryRecognitionAccepted, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryRecognitionAccepted;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryRecognitionAccepted&&(identical(other.scanResult, _this.scanResult) || other.scanResult == _this.scanResult));
}


@override
int get hashCode {
  final _this = this as InventoryRecognitionAccepted;
  return Object.hash(runtimeType,_this.scanResult);
}

@override
String toString() {
  final _this = this as InventoryRecognitionAccepted;
  return 'InventoryRecognitionAccepted(scanResult: ${_this.scanResult})';
}


}

/// @nodoc
abstract mixin class $InventoryRecognitionAcceptedCopyWith<$Res>  {
  factory $InventoryRecognitionAcceptedCopyWith(InventoryRecognitionAccepted value, $Res Function(InventoryRecognitionAccepted) _then) = _$InventoryRecognitionAcceptedCopyWithImpl;
@useResult
$Res call({
 InventoryScanResult scanResult
});


$InventoryScanResultCopyWith<$Res> get scanResult;

}
/// @nodoc
class _$InventoryRecognitionAcceptedCopyWithImpl<$Res>
    implements $InventoryRecognitionAcceptedCopyWith<$Res> {
  _$InventoryRecognitionAcceptedCopyWithImpl(this._self, this._then);

  final InventoryRecognitionAccepted _self;
  final $Res Function(InventoryRecognitionAccepted) _then;

/// Create a copy of InventoryRecognitionAccepted
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scanResult = null,}) {
  return _then(InventoryRecognitionAccepted(
null == scanResult ? _self.scanResult : scanResult // ignore: cast_nullable_to_non_nullable
as InventoryScanResult,
  ));
}
/// Create a copy of InventoryRecognitionAccepted
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryScanResultCopyWith<$Res> get scanResult {
  
  return $InventoryScanResultCopyWith<$Res>(_self.scanResult, (value) {
    return _then(_self.copyWith(scanResult: value));
  });
}
}


/// Adds pattern-matching-related methods to [InventoryRecognitionAccepted].
extension InventoryRecognitionAcceptedPatterns on InventoryRecognitionAccepted {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryRecognitionAccepted value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryRecognitionAccepted() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryRecognitionAccepted value)  $default,){
final _that = this;
switch (_that) {
case _InventoryRecognitionAccepted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryRecognitionAccepted value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryRecognitionAccepted() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryScanResult scanResult)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryRecognitionAccepted() when $default != null:
return $default(_that.scanResult);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryScanResult scanResult)  $default,) {final _that = this;
switch (_that) {
case _InventoryRecognitionAccepted():
return $default(_that.scanResult);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryScanResult scanResult)?  $default,) {final _that = this;
switch (_that) {
case _InventoryRecognitionAccepted() when $default != null:
return $default(_that.scanResult);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryRecognitionAccepted extends InventoryRecognitionAccepted {
  const _InventoryRecognitionAccepted(this.scanResult): super._();
  

@override final  InventoryScanResult scanResult;

/// Create a copy of InventoryRecognitionAccepted
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryRecognitionAcceptedCopyWith<_InventoryRecognitionAccepted> get copyWith => __$InventoryRecognitionAcceptedCopyWithImpl<_InventoryRecognitionAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryRecognitionAccepted&&(identical(other.scanResult, scanResult) || other.scanResult == scanResult));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scanResult);
}

@override
String toString() {
    return 'InventoryRecognitionAccepted(scanResult: $scanResult)';
}


}

/// @nodoc
abstract mixin class _$InventoryRecognitionAcceptedCopyWith<$Res> implements $InventoryRecognitionAcceptedCopyWith<$Res> {
  factory _$InventoryRecognitionAcceptedCopyWith(_InventoryRecognitionAccepted value, $Res Function(_InventoryRecognitionAccepted) _then) = __$InventoryRecognitionAcceptedCopyWithImpl;
@override @useResult
$Res call({
 InventoryScanResult scanResult
});


@override $InventoryScanResultCopyWith<$Res> get scanResult;

}
/// @nodoc
class __$InventoryRecognitionAcceptedCopyWithImpl<$Res>
    implements _$InventoryRecognitionAcceptedCopyWith<$Res> {
  __$InventoryRecognitionAcceptedCopyWithImpl(this._self, this._then);

  final _InventoryRecognitionAccepted _self;
  final $Res Function(_InventoryRecognitionAccepted) _then;

/// Create a copy of InventoryRecognitionAccepted
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scanResult = null,}) {
  return _then(_InventoryRecognitionAccepted(
null == scanResult ? _self.scanResult : scanResult // ignore: cast_nullable_to_non_nullable
as InventoryScanResult,
  ));
}

/// Create a copy of InventoryRecognitionAccepted
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryScanResultCopyWith<$Res> get scanResult {
  
  return $InventoryScanResultCopyWith<$Res>(_self.scanResult, (value) {
    return _then(_self.copyWith(scanResult: value));
  });
}
}

/// @nodoc
mixin _$InventoryRecognitionRejected {

 InventoryRecognitionRejection get reason;
/// Create a copy of InventoryRecognitionRejected
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryRecognitionRejectedCopyWith<InventoryRecognitionRejected> get copyWith => _$InventoryRecognitionRejectedCopyWithImpl<InventoryRecognitionRejected>(this as InventoryRecognitionRejected, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryRecognitionRejected;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryRecognitionRejected&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as InventoryRecognitionRejected;
  return Object.hash(runtimeType,_this.reason);
}

@override
String toString() {
  final _this = this as InventoryRecognitionRejected;
  return 'InventoryRecognitionRejected(reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $InventoryRecognitionRejectedCopyWith<$Res>  {
  factory $InventoryRecognitionRejectedCopyWith(InventoryRecognitionRejected value, $Res Function(InventoryRecognitionRejected) _then) = _$InventoryRecognitionRejectedCopyWithImpl;
@useResult
$Res call({
 InventoryRecognitionRejection reason
});




}
/// @nodoc
class _$InventoryRecognitionRejectedCopyWithImpl<$Res>
    implements $InventoryRecognitionRejectedCopyWith<$Res> {
  _$InventoryRecognitionRejectedCopyWithImpl(this._self, this._then);

  final InventoryRecognitionRejected _self;
  final $Res Function(InventoryRecognitionRejected) _then;

/// Create a copy of InventoryRecognitionRejected
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,}) {
  return _then(InventoryRecognitionRejected(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as InventoryRecognitionRejection,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryRecognitionRejected].
extension InventoryRecognitionRejectedPatterns on InventoryRecognitionRejected {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryRecognitionRejected value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryRecognitionRejected() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryRecognitionRejected value)  $default,){
final _that = this;
switch (_that) {
case _InventoryRecognitionRejected():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryRecognitionRejected value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryRecognitionRejected() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryRecognitionRejection reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryRecognitionRejected() when $default != null:
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryRecognitionRejection reason)  $default,) {final _that = this;
switch (_that) {
case _InventoryRecognitionRejected():
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryRecognitionRejection reason)?  $default,) {final _that = this;
switch (_that) {
case _InventoryRecognitionRejected() when $default != null:
return $default(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryRecognitionRejected extends InventoryRecognitionRejected {
  const _InventoryRecognitionRejected(this.reason): super._();
  

@override final  InventoryRecognitionRejection reason;

/// Create a copy of InventoryRecognitionRejected
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryRecognitionRejectedCopyWith<_InventoryRecognitionRejected> get copyWith => __$InventoryRecognitionRejectedCopyWithImpl<_InventoryRecognitionRejected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryRecognitionRejected&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'InventoryRecognitionRejected(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$InventoryRecognitionRejectedCopyWith<$Res> implements $InventoryRecognitionRejectedCopyWith<$Res> {
  factory _$InventoryRecognitionRejectedCopyWith(_InventoryRecognitionRejected value, $Res Function(_InventoryRecognitionRejected) _then) = __$InventoryRecognitionRejectedCopyWithImpl;
@override @useResult
$Res call({
 InventoryRecognitionRejection reason
});




}
/// @nodoc
class __$InventoryRecognitionRejectedCopyWithImpl<$Res>
    implements _$InventoryRecognitionRejectedCopyWith<$Res> {
  __$InventoryRecognitionRejectedCopyWithImpl(this._self, this._then);

  final _InventoryRecognitionRejected _self;
  final $Res Function(_InventoryRecognitionRejected) _then;

/// Create a copy of InventoryRecognitionRejected
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_InventoryRecognitionRejected(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as InventoryRecognitionRejection,
  ));
}


}

// dart format on
