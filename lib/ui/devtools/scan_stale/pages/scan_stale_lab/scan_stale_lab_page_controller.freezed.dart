// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_stale_lab_page_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanStaleLabPageState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanStaleLabPageState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanStaleLabPageState()';
}


}

/// @nodoc
class $ScanStaleLabPageStateCopyWith<$Res>  {
$ScanStaleLabPageStateCopyWith(ScanStaleLabPageState _, $Res Function(ScanStaleLabPageState) __);
}


/// Adds pattern-matching-related methods to [ScanStaleLabPageState].
extension ScanStaleLabPageStatePatterns on ScanStaleLabPageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ScanStaleLabReady value)?  ready,TResult Function( ScanStaleLabEvaluating value)?  evaluating,TResult Function( ScanStaleLabAccepted value)?  accepted,TResult Function( ScanStaleLabStaleMatch value)?  staleMatch,TResult Function( ScanStaleLabRefreshRequired value)?  refreshRequired,TResult Function( ScanStaleLabRejected value)?  rejected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ScanStaleLabReady() when ready != null:
return ready(_that);case ScanStaleLabEvaluating() when evaluating != null:
return evaluating(_that);case ScanStaleLabAccepted() when accepted != null:
return accepted(_that);case ScanStaleLabStaleMatch() when staleMatch != null:
return staleMatch(_that);case ScanStaleLabRefreshRequired() when refreshRequired != null:
return refreshRequired(_that);case ScanStaleLabRejected() when rejected != null:
return rejected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ScanStaleLabReady value)  ready,required TResult Function( ScanStaleLabEvaluating value)  evaluating,required TResult Function( ScanStaleLabAccepted value)  accepted,required TResult Function( ScanStaleLabStaleMatch value)  staleMatch,required TResult Function( ScanStaleLabRefreshRequired value)  refreshRequired,required TResult Function( ScanStaleLabRejected value)  rejected,}){
final _that = this;
switch (_that) {
case ScanStaleLabReady():
return ready(_that);case ScanStaleLabEvaluating():
return evaluating(_that);case ScanStaleLabAccepted():
return accepted(_that);case ScanStaleLabStaleMatch():
return staleMatch(_that);case ScanStaleLabRefreshRequired():
return refreshRequired(_that);case ScanStaleLabRejected():
return rejected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ScanStaleLabReady value)?  ready,TResult? Function( ScanStaleLabEvaluating value)?  evaluating,TResult? Function( ScanStaleLabAccepted value)?  accepted,TResult? Function( ScanStaleLabStaleMatch value)?  staleMatch,TResult? Function( ScanStaleLabRefreshRequired value)?  refreshRequired,TResult? Function( ScanStaleLabRejected value)?  rejected,}){
final _that = this;
switch (_that) {
case ScanStaleLabReady() when ready != null:
return ready(_that);case ScanStaleLabEvaluating() when evaluating != null:
return evaluating(_that);case ScanStaleLabAccepted() when accepted != null:
return accepted(_that);case ScanStaleLabStaleMatch() when staleMatch != null:
return staleMatch(_that);case ScanStaleLabRefreshRequired() when refreshRequired != null:
return refreshRequired(_that);case ScanStaleLabRejected() when rejected != null:
return rejected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  ready,TResult Function( SerialNumber serial)?  evaluating,TResult Function( SerialReference reference)?  accepted,TResult Function( SerialReference reference,  DateTime cachedAt)?  staleMatch,TResult Function( SerialNumber serial,  DateTime? cachedAt)?  refreshRequired,TResult Function( SerialNumber serial)?  rejected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ScanStaleLabReady() when ready != null:
return ready();case ScanStaleLabEvaluating() when evaluating != null:
return evaluating(_that.serial);case ScanStaleLabAccepted() when accepted != null:
return accepted(_that.reference);case ScanStaleLabStaleMatch() when staleMatch != null:
return staleMatch(_that.reference,_that.cachedAt);case ScanStaleLabRefreshRequired() when refreshRequired != null:
return refreshRequired(_that.serial,_that.cachedAt);case ScanStaleLabRejected() when rejected != null:
return rejected(_that.serial);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  ready,required TResult Function( SerialNumber serial)  evaluating,required TResult Function( SerialReference reference)  accepted,required TResult Function( SerialReference reference,  DateTime cachedAt)  staleMatch,required TResult Function( SerialNumber serial,  DateTime? cachedAt)  refreshRequired,required TResult Function( SerialNumber serial)  rejected,}) {final _that = this;
switch (_that) {
case ScanStaleLabReady():
return ready();case ScanStaleLabEvaluating():
return evaluating(_that.serial);case ScanStaleLabAccepted():
return accepted(_that.reference);case ScanStaleLabStaleMatch():
return staleMatch(_that.reference,_that.cachedAt);case ScanStaleLabRefreshRequired():
return refreshRequired(_that.serial,_that.cachedAt);case ScanStaleLabRejected():
return rejected(_that.serial);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  ready,TResult? Function( SerialNumber serial)?  evaluating,TResult? Function( SerialReference reference)?  accepted,TResult? Function( SerialReference reference,  DateTime cachedAt)?  staleMatch,TResult? Function( SerialNumber serial,  DateTime? cachedAt)?  refreshRequired,TResult? Function( SerialNumber serial)?  rejected,}) {final _that = this;
switch (_that) {
case ScanStaleLabReady() when ready != null:
return ready();case ScanStaleLabEvaluating() when evaluating != null:
return evaluating(_that.serial);case ScanStaleLabAccepted() when accepted != null:
return accepted(_that.reference);case ScanStaleLabStaleMatch() when staleMatch != null:
return staleMatch(_that.reference,_that.cachedAt);case ScanStaleLabRefreshRequired() when refreshRequired != null:
return refreshRequired(_that.serial,_that.cachedAt);case ScanStaleLabRejected() when rejected != null:
return rejected(_that.serial);case _:
  return null;

}
}

}

/// @nodoc


class ScanStaleLabReady implements ScanStaleLabPageState {
  const ScanStaleLabReady();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanStaleLabReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanStaleLabPageState.ready()';
}


}




/// @nodoc


class ScanStaleLabEvaluating implements ScanStaleLabPageState {
  const ScanStaleLabEvaluating(this.serial);
  

 final  SerialNumber serial;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanStaleLabEvaluatingCopyWith<ScanStaleLabEvaluating> get copyWith => _$ScanStaleLabEvaluatingCopyWithImpl<ScanStaleLabEvaluating>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanStaleLabEvaluating&&(identical(other.serial, serial) || other.serial == serial));
}


@override
int get hashCode => Object.hash(runtimeType,serial);

@override
String toString() {
  return 'ScanStaleLabPageState.evaluating(serial: $serial)';
}


}

/// @nodoc
abstract mixin class $ScanStaleLabEvaluatingCopyWith<$Res> implements $ScanStaleLabPageStateCopyWith<$Res> {
  factory $ScanStaleLabEvaluatingCopyWith(ScanStaleLabEvaluating value, $Res Function(ScanStaleLabEvaluating) _then) = _$ScanStaleLabEvaluatingCopyWithImpl;
@useResult
$Res call({
 SerialNumber serial
});




}
/// @nodoc
class _$ScanStaleLabEvaluatingCopyWithImpl<$Res>
    implements $ScanStaleLabEvaluatingCopyWith<$Res> {
  _$ScanStaleLabEvaluatingCopyWithImpl(this._self, this._then);

  final ScanStaleLabEvaluating _self;
  final $Res Function(ScanStaleLabEvaluating) _then;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serial = null,}) {
  return _then(ScanStaleLabEvaluating(
null == serial ? _self.serial : serial // ignore: cast_nullable_to_non_nullable
as SerialNumber,
  ));
}


}

/// @nodoc


class ScanStaleLabAccepted implements ScanStaleLabPageState {
  const ScanStaleLabAccepted(this.reference);
  

 final  SerialReference reference;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanStaleLabAcceptedCopyWith<ScanStaleLabAccepted> get copyWith => _$ScanStaleLabAcceptedCopyWithImpl<ScanStaleLabAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanStaleLabAccepted&&(identical(other.reference, reference) || other.reference == reference));
}


@override
int get hashCode => Object.hash(runtimeType,reference);

@override
String toString() {
  return 'ScanStaleLabPageState.accepted(reference: $reference)';
}


}

/// @nodoc
abstract mixin class $ScanStaleLabAcceptedCopyWith<$Res> implements $ScanStaleLabPageStateCopyWith<$Res> {
  factory $ScanStaleLabAcceptedCopyWith(ScanStaleLabAccepted value, $Res Function(ScanStaleLabAccepted) _then) = _$ScanStaleLabAcceptedCopyWithImpl;
@useResult
$Res call({
 SerialReference reference
});


$SerialReferenceCopyWith<$Res> get reference;

}
/// @nodoc
class _$ScanStaleLabAcceptedCopyWithImpl<$Res>
    implements $ScanStaleLabAcceptedCopyWith<$Res> {
  _$ScanStaleLabAcceptedCopyWithImpl(this._self, this._then);

  final ScanStaleLabAccepted _self;
  final $Res Function(ScanStaleLabAccepted) _then;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reference = null,}) {
  return _then(ScanStaleLabAccepted(
null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as SerialReference,
  ));
}

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SerialReferenceCopyWith<$Res> get reference {
  
  return $SerialReferenceCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}
}

/// @nodoc


class ScanStaleLabStaleMatch implements ScanStaleLabPageState {
  const ScanStaleLabStaleMatch({required this.reference, required this.cachedAt});
  

 final  SerialReference reference;
 final  DateTime cachedAt;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanStaleLabStaleMatchCopyWith<ScanStaleLabStaleMatch> get copyWith => _$ScanStaleLabStaleMatchCopyWithImpl<ScanStaleLabStaleMatch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanStaleLabStaleMatch&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.cachedAt, cachedAt) || other.cachedAt == cachedAt));
}


@override
int get hashCode => Object.hash(runtimeType,reference,cachedAt);

@override
String toString() {
  return 'ScanStaleLabPageState.staleMatch(reference: $reference, cachedAt: $cachedAt)';
}


}

/// @nodoc
abstract mixin class $ScanStaleLabStaleMatchCopyWith<$Res> implements $ScanStaleLabPageStateCopyWith<$Res> {
  factory $ScanStaleLabStaleMatchCopyWith(ScanStaleLabStaleMatch value, $Res Function(ScanStaleLabStaleMatch) _then) = _$ScanStaleLabStaleMatchCopyWithImpl;
@useResult
$Res call({
 SerialReference reference, DateTime cachedAt
});


$SerialReferenceCopyWith<$Res> get reference;

}
/// @nodoc
class _$ScanStaleLabStaleMatchCopyWithImpl<$Res>
    implements $ScanStaleLabStaleMatchCopyWith<$Res> {
  _$ScanStaleLabStaleMatchCopyWithImpl(this._self, this._then);

  final ScanStaleLabStaleMatch _self;
  final $Res Function(ScanStaleLabStaleMatch) _then;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reference = null,Object? cachedAt = null,}) {
  return _then(ScanStaleLabStaleMatch(
reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as SerialReference,cachedAt: null == cachedAt ? _self.cachedAt : cachedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SerialReferenceCopyWith<$Res> get reference {
  
  return $SerialReferenceCopyWith<$Res>(_self.reference, (value) {
    return _then(_self.copyWith(reference: value));
  });
}
}

/// @nodoc


class ScanStaleLabRefreshRequired implements ScanStaleLabPageState {
  const ScanStaleLabRefreshRequired({required this.serial, this.cachedAt});
  

 final  SerialNumber serial;
 final  DateTime? cachedAt;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanStaleLabRefreshRequiredCopyWith<ScanStaleLabRefreshRequired> get copyWith => _$ScanStaleLabRefreshRequiredCopyWithImpl<ScanStaleLabRefreshRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanStaleLabRefreshRequired&&(identical(other.serial, serial) || other.serial == serial)&&(identical(other.cachedAt, cachedAt) || other.cachedAt == cachedAt));
}


@override
int get hashCode => Object.hash(runtimeType,serial,cachedAt);

@override
String toString() {
  return 'ScanStaleLabPageState.refreshRequired(serial: $serial, cachedAt: $cachedAt)';
}


}

/// @nodoc
abstract mixin class $ScanStaleLabRefreshRequiredCopyWith<$Res> implements $ScanStaleLabPageStateCopyWith<$Res> {
  factory $ScanStaleLabRefreshRequiredCopyWith(ScanStaleLabRefreshRequired value, $Res Function(ScanStaleLabRefreshRequired) _then) = _$ScanStaleLabRefreshRequiredCopyWithImpl;
@useResult
$Res call({
 SerialNumber serial, DateTime? cachedAt
});




}
/// @nodoc
class _$ScanStaleLabRefreshRequiredCopyWithImpl<$Res>
    implements $ScanStaleLabRefreshRequiredCopyWith<$Res> {
  _$ScanStaleLabRefreshRequiredCopyWithImpl(this._self, this._then);

  final ScanStaleLabRefreshRequired _self;
  final $Res Function(ScanStaleLabRefreshRequired) _then;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serial = null,Object? cachedAt = freezed,}) {
  return _then(ScanStaleLabRefreshRequired(
serial: null == serial ? _self.serial : serial // ignore: cast_nullable_to_non_nullable
as SerialNumber,cachedAt: freezed == cachedAt ? _self.cachedAt : cachedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class ScanStaleLabRejected implements ScanStaleLabPageState {
  const ScanStaleLabRejected(this.serial);
  

 final  SerialNumber serial;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanStaleLabRejectedCopyWith<ScanStaleLabRejected> get copyWith => _$ScanStaleLabRejectedCopyWithImpl<ScanStaleLabRejected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanStaleLabRejected&&(identical(other.serial, serial) || other.serial == serial));
}


@override
int get hashCode => Object.hash(runtimeType,serial);

@override
String toString() {
  return 'ScanStaleLabPageState.rejected(serial: $serial)';
}


}

/// @nodoc
abstract mixin class $ScanStaleLabRejectedCopyWith<$Res> implements $ScanStaleLabPageStateCopyWith<$Res> {
  factory $ScanStaleLabRejectedCopyWith(ScanStaleLabRejected value, $Res Function(ScanStaleLabRejected) _then) = _$ScanStaleLabRejectedCopyWithImpl;
@useResult
$Res call({
 SerialNumber serial
});




}
/// @nodoc
class _$ScanStaleLabRejectedCopyWithImpl<$Res>
    implements $ScanStaleLabRejectedCopyWith<$Res> {
  _$ScanStaleLabRejectedCopyWithImpl(this._self, this._then);

  final ScanStaleLabRejected _self;
  final $Res Function(ScanStaleLabRejected) _then;

/// Create a copy of ScanStaleLabPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? serial = null,}) {
  return _then(ScanStaleLabRejected(
null == serial ? _self.serial : serial // ignore: cast_nullable_to_non_nullable
as SerialNumber,
  ));
}


}

// dart format on
