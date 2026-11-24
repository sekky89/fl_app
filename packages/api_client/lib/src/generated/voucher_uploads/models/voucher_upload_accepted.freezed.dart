// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher_upload_accepted.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VoucherUploadAccepted {


/// Create a copy of VoucherUploadAccepted
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoucherUploadAcceptedCopyWith<VoucherUploadAccepted> get copyWith => _$VoucherUploadAcceptedCopyWithImpl<VoucherUploadAccepted>(this as VoucherUploadAccepted, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VoucherUploadAccepted;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoucherUploadAccepted&&(identical(other.jobId, _this.jobId) || other.jobId == _this.jobId)&&(identical(other.state, _this.state) || other.state == _this.state));
}


@override
int get hashCode {
  final _this = this as VoucherUploadAccepted;
  return Object.hash(runtimeType,_this.jobId,_this.state);
}

@override
String toString() {
  final _this = this as VoucherUploadAccepted;
  return 'VoucherUploadAccepted(jobId: ${_this.jobId}, state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $VoucherUploadAcceptedCopyWith<$Res>  {
  factory $VoucherUploadAcceptedCopyWith(VoucherUploadAccepted value, $Res Function(VoucherUploadAccepted) _then) = _$VoucherUploadAcceptedCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_jobId, toJson: VoucherUploadAccepted._write_jobId) int jobId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_state, toJson: VoucherUploadAccepted._write_state) VoucherUploadAcceptedState state
});




}
/// @nodoc
class _$VoucherUploadAcceptedCopyWithImpl<$Res>
    implements $VoucherUploadAcceptedCopyWith<$Res> {
  _$VoucherUploadAcceptedCopyWithImpl(this._self, this._then);

  final VoucherUploadAccepted _self;
  final $Res Function(VoucherUploadAccepted) _then;

/// Create a copy of VoucherUploadAccepted
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jobId = null,Object? state = null,}) {
  return _then(VoucherUploadAccepted(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as VoucherUploadAcceptedState,
  ));
}

}


/// Adds pattern-matching-related methods to [VoucherUploadAccepted].
extension VoucherUploadAcceptedPatterns on VoucherUploadAccepted {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoucherUploadAccepted value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoucherUploadAccepted() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoucherUploadAccepted value)  $default,){
final _that = this;
switch (_that) {
case _VoucherUploadAccepted():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoucherUploadAccepted value)?  $default,){
final _that = this;
switch (_that) {
case _VoucherUploadAccepted() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_jobId, toJson: VoucherUploadAccepted._write_jobId)  int jobId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_state, toJson: VoucherUploadAccepted._write_state)  VoucherUploadAcceptedState state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoucherUploadAccepted() when $default != null:
return $default(_that.jobId,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_jobId, toJson: VoucherUploadAccepted._write_jobId)  int jobId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_state, toJson: VoucherUploadAccepted._write_state)  VoucherUploadAcceptedState state)  $default,) {final _that = this;
switch (_that) {
case _VoucherUploadAccepted():
return $default(_that.jobId,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_jobId, toJson: VoucherUploadAccepted._write_jobId)  int jobId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_state, toJson: VoucherUploadAccepted._write_state)  VoucherUploadAcceptedState state)?  $default,) {final _that = this;
switch (_that) {
case _VoucherUploadAccepted() when $default != null:
return $default(_that.jobId,_that.state);case _:
  return null;

}
}

}

/// @nodoc


class _VoucherUploadAccepted extends VoucherUploadAccepted {
  const _VoucherUploadAccepted({@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_jobId, toJson: VoucherUploadAccepted._write_jobId) required this.jobId, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_state, toJson: VoucherUploadAccepted._write_state) required this.state}): super(jobId: jobId, state: state);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_jobId, toJson: VoucherUploadAccepted._write_jobId) final  int jobId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_state, toJson: VoucherUploadAccepted._write_state) final  VoucherUploadAcceptedState state;

/// Create a copy of VoucherUploadAccepted
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoucherUploadAcceptedCopyWith<_VoucherUploadAccepted> get copyWith => __$VoucherUploadAcceptedCopyWithImpl<_VoucherUploadAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoucherUploadAccepted&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.state, state) || other.state == state));
}


@override
int get hashCode {
    return Object.hash(runtimeType,jobId,state);
}

@override
String toString() {
    return 'VoucherUploadAccepted(jobId: $jobId, state: $state)';
}


}

/// @nodoc
abstract mixin class _$VoucherUploadAcceptedCopyWith<$Res> implements $VoucherUploadAcceptedCopyWith<$Res> {
  factory _$VoucherUploadAcceptedCopyWith(_VoucherUploadAccepted value, $Res Function(_VoucherUploadAccepted) _then) = __$VoucherUploadAcceptedCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_jobId, toJson: VoucherUploadAccepted._write_jobId) int jobId,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherUploadAccepted._read_state, toJson: VoucherUploadAccepted._write_state) VoucherUploadAcceptedState state
});




}
/// @nodoc
class __$VoucherUploadAcceptedCopyWithImpl<$Res>
    implements _$VoucherUploadAcceptedCopyWith<$Res> {
  __$VoucherUploadAcceptedCopyWithImpl(this._self, this._then);

  final _VoucherUploadAccepted _self;
  final $Res Function(_VoucherUploadAccepted) _then;

/// Create a copy of VoucherUploadAccepted
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jobId = null,Object? state = null,}) {
  return _then(_VoucherUploadAccepted(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as VoucherUploadAcceptedState,
  ));
}


}

// dart format on
