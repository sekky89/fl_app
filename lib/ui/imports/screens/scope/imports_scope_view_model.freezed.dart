// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'imports_scope_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportsScopeViewState {

 bool get busy; String? get error; String? get notice; NavigationIntent? get navigationIntent; LogisticsMasters? get masters; int? get partnerId; int? get officeId;
/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportsScopeViewStateCopyWith<ImportsScopeViewState> get copyWith => _$ImportsScopeViewStateCopyWithImpl<ImportsScopeViewState>(this as ImportsScopeViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportsScopeViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportsScopeViewState&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.officeId, _this.officeId) || other.officeId == _this.officeId));
}


@override
int get hashCode {
  final _this = this as ImportsScopeViewState;
  return Object.hash(runtimeType,_this.busy,_this.error,_this.notice,_this.navigationIntent,_this.masters,_this.partnerId,_this.officeId);
}

@override
String toString() {
  final _this = this as ImportsScopeViewState;
  return 'ImportsScopeViewState(busy: ${_this.busy}, error: ${_this.error}, notice: ${_this.notice}, navigationIntent: ${_this.navigationIntent}, masters: ${_this.masters}, partnerId: ${_this.partnerId}, officeId: ${_this.officeId})';
}


}

/// @nodoc
abstract mixin class $ImportsScopeViewStateCopyWith<$Res>  {
  factory $ImportsScopeViewStateCopyWith(ImportsScopeViewState value, $Res Function(ImportsScopeViewState) _then) = _$ImportsScopeViewStateCopyWithImpl;
@useResult
$Res call({
 bool busy, String? error, String? notice, NavigationIntent? navigationIntent, LogisticsMasters? masters, int? partnerId, int? officeId
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$ImportsScopeViewStateCopyWithImpl<$Res>
    implements $ImportsScopeViewStateCopyWith<$Res> {
  _$ImportsScopeViewStateCopyWithImpl(this._self, this._then);

  final ImportsScopeViewState _self;
  final $Res Function(ImportsScopeViewState) _then;

/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? masters = freezed,Object? partnerId = freezed,Object? officeId = freezed,}) {
  return _then(ImportsScopeViewState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<$Res>? get masters {
    if (_self.masters == null) {
    return null;
  }

  return $LogisticsMastersCopyWith<$Res>(_self.masters!, (value) {
    return _then(_self.copyWith(masters: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportsScopeViewState].
extension ImportsScopeViewStatePatterns on ImportsScopeViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportsScopeViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportsScopeViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportsScopeViewState value)  $default,){
final _that = this;
switch (_that) {
case _ImportsScopeViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportsScopeViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportsScopeViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  String? error,  String? notice,  NavigationIntent? navigationIntent,  LogisticsMasters? masters,  int? partnerId,  int? officeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportsScopeViewState() when $default != null:
return $default(_that.busy,_that.error,_that.notice,_that.navigationIntent,_that.masters,_that.partnerId,_that.officeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  String? error,  String? notice,  NavigationIntent? navigationIntent,  LogisticsMasters? masters,  int? partnerId,  int? officeId)  $default,) {final _that = this;
switch (_that) {
case _ImportsScopeViewState():
return $default(_that.busy,_that.error,_that.notice,_that.navigationIntent,_that.masters,_that.partnerId,_that.officeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  String? error,  String? notice,  NavigationIntent? navigationIntent,  LogisticsMasters? masters,  int? partnerId,  int? officeId)?  $default,) {final _that = this;
switch (_that) {
case _ImportsScopeViewState() when $default != null:
return $default(_that.busy,_that.error,_that.notice,_that.navigationIntent,_that.masters,_that.partnerId,_that.officeId);case _:
  return null;

}
}

}

/// @nodoc


class _ImportsScopeViewState extends ImportsScopeViewState {
  const _ImportsScopeViewState({this.busy = false, this.error, this.notice, this.navigationIntent, this.masters, this.partnerId, this.officeId}): super._();


@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  String? notice;
@override final  NavigationIntent? navigationIntent;
@override final  LogisticsMasters? masters;
@override final  int? partnerId;
@override final  int? officeId;

/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportsScopeViewStateCopyWith<_ImportsScopeViewState> get copyWith => __$ImportsScopeViewStateCopyWithImpl<_ImportsScopeViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportsScopeViewState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.officeId, officeId) || other.officeId == officeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,busy,error,notice,navigationIntent,masters,partnerId,officeId);
}

@override
String toString() {
    return 'ImportsScopeViewState(busy: $busy, error: $error, notice: $notice, navigationIntent: $navigationIntent, masters: $masters, partnerId: $partnerId, officeId: $officeId)';
}


}

/// @nodoc
abstract mixin class _$ImportsScopeViewStateCopyWith<$Res> implements $ImportsScopeViewStateCopyWith<$Res> {
  factory _$ImportsScopeViewStateCopyWith(_ImportsScopeViewState value, $Res Function(_ImportsScopeViewState) _then) = __$ImportsScopeViewStateCopyWithImpl;
@override @useResult
$Res call({
 bool busy, String? error, String? notice, NavigationIntent? navigationIntent, LogisticsMasters? masters, int? partnerId, int? officeId
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$ImportsScopeViewStateCopyWithImpl<$Res>
    implements _$ImportsScopeViewStateCopyWith<$Res> {
  __$ImportsScopeViewStateCopyWithImpl(this._self, this._then);

  final _ImportsScopeViewState _self;
  final $Res Function(_ImportsScopeViewState) _then;

/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? masters = freezed,Object? partnerId = freezed,Object? officeId = freezed,}) {
  return _then(_ImportsScopeViewState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<$Res>? get masters {
    if (_self.masters == null) {
    return null;
  }

  return $LogisticsMastersCopyWith<$Res>(_self.masters!, (value) {
    return _then(_self.copyWith(masters: value));
  });
}
}

// dart format on
