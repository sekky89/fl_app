// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'imports_upload_store.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportsUploadState {

 LogisticsImportJob? get job; bool get busy;
/// Create a copy of ImportsUploadState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportsUploadStateCopyWith<ImportsUploadState> get copyWith => _$ImportsUploadStateCopyWithImpl<ImportsUploadState>(this as ImportsUploadState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportsUploadState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportsUploadState&&(identical(other.job, _this.job) || other.job == _this.job)&&(identical(other.busy, _this.busy) || other.busy == _this.busy));
}


@override
int get hashCode {
  final _this = this as ImportsUploadState;
  return Object.hash(runtimeType,_this.job,_this.busy);
}

@override
String toString() {
  final _this = this as ImportsUploadState;
  return 'ImportsUploadState(job: ${_this.job}, busy: ${_this.busy})';
}


}

/// @nodoc
abstract mixin class $ImportsUploadStateCopyWith<$Res>  {
  factory $ImportsUploadStateCopyWith(ImportsUploadState value, $Res Function(ImportsUploadState) _then) = _$ImportsUploadStateCopyWithImpl;
@useResult
$Res call({
 LogisticsImportJob? job, bool busy
});


$LogisticsImportJobCopyWith<$Res>? get job;

}
/// @nodoc
class _$ImportsUploadStateCopyWithImpl<$Res>
    implements $ImportsUploadStateCopyWith<$Res> {
  _$ImportsUploadStateCopyWithImpl(this._self, this._then);

  final ImportsUploadState _self;
  final $Res Function(ImportsUploadState) _then;

/// Create a copy of ImportsUploadState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? job = freezed,Object? busy = null,}) {
  return _then(ImportsUploadState(
job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as LogisticsImportJob?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ImportsUploadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsImportJobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $LogisticsImportJobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportsUploadState].
extension ImportsUploadStatePatterns on ImportsUploadState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportsUploadState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportsUploadState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportsUploadState value)  $default,){
final _that = this;
switch (_that) {
case _ImportsUploadState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportsUploadState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportsUploadState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsImportJob? job,  bool busy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportsUploadState() when $default != null:
return $default(_that.job,_that.busy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsImportJob? job,  bool busy)  $default,) {final _that = this;
switch (_that) {
case _ImportsUploadState():
return $default(_that.job,_that.busy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsImportJob? job,  bool busy)?  $default,) {final _that = this;
switch (_that) {
case _ImportsUploadState() when $default != null:
return $default(_that.job,_that.busy);case _:
  return null;

}
}

}

/// @nodoc


class _ImportsUploadState implements ImportsUploadState {
  const _ImportsUploadState({this.job, this.busy = false});


@override final  LogisticsImportJob? job;
@override@JsonKey() final  bool busy;

/// Create a copy of ImportsUploadState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportsUploadStateCopyWith<_ImportsUploadState> get copyWith => __$ImportsUploadStateCopyWithImpl<_ImportsUploadState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportsUploadState&&(identical(other.job, job) || other.job == job)&&(identical(other.busy, busy) || other.busy == busy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,job,busy);
}

@override
String toString() {
    return 'ImportsUploadState(job: $job, busy: $busy)';
}


}

/// @nodoc
abstract mixin class _$ImportsUploadStateCopyWith<$Res> implements $ImportsUploadStateCopyWith<$Res> {
  factory _$ImportsUploadStateCopyWith(_ImportsUploadState value, $Res Function(_ImportsUploadState) _then) = __$ImportsUploadStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsImportJob? job, bool busy
});


@override $LogisticsImportJobCopyWith<$Res>? get job;

}
/// @nodoc
class __$ImportsUploadStateCopyWithImpl<$Res>
    implements _$ImportsUploadStateCopyWith<$Res> {
  __$ImportsUploadStateCopyWithImpl(this._self, this._then);

  final _ImportsUploadState _self;
  final $Res Function(_ImportsUploadState) _then;

/// Create a copy of ImportsUploadState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? job = freezed,Object? busy = null,}) {
  return _then(_ImportsUploadState(
job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as LogisticsImportJob?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ImportsUploadState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsImportJobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $LogisticsImportJobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}
}

// dart format on
