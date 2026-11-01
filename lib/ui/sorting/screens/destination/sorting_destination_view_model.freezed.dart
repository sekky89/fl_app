// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sorting_destination_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SortingDestinationInput {

 int get partnerId; int get candidateId;
/// Create a copy of SortingDestinationInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingDestinationInputCopyWith<SortingDestinationInput> get copyWith => _$SortingDestinationInputCopyWithImpl<SortingDestinationInput>(this as SortingDestinationInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SortingDestinationInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingDestinationInput&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId));
}


@override
int get hashCode {
  final _this = this as SortingDestinationInput;
  return Object.hash(runtimeType,_this.partnerId,_this.candidateId);
}

@override
String toString() {
  final _this = this as SortingDestinationInput;
  return 'SortingDestinationInput(partnerId: ${_this.partnerId}, candidateId: ${_this.candidateId})';
}


}

/// @nodoc
abstract mixin class $SortingDestinationInputCopyWith<$Res>  {
  factory $SortingDestinationInputCopyWith(SortingDestinationInput value, $Res Function(SortingDestinationInput) _then) = _$SortingDestinationInputCopyWithImpl;
@useResult
$Res call({
 int partnerId, int candidateId
});




}
/// @nodoc
class _$SortingDestinationInputCopyWithImpl<$Res>
    implements $SortingDestinationInputCopyWith<$Res> {
  _$SortingDestinationInputCopyWithImpl(this._self, this._then);

  final SortingDestinationInput _self;
  final $Res Function(SortingDestinationInput) _then;

/// Create a copy of SortingDestinationInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? candidateId = null,}) {
  return _then(SortingDestinationInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SortingDestinationInput].
extension SortingDestinationInputPatterns on SortingDestinationInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SortingDestinationInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SortingDestinationInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SortingDestinationInput value)  $default,){
final _that = this;
switch (_that) {
case _SortingDestinationInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SortingDestinationInput value)?  $default,){
final _that = this;
switch (_that) {
case _SortingDestinationInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int partnerId,  int candidateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SortingDestinationInput() when $default != null:
return $default(_that.partnerId,_that.candidateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int partnerId,  int candidateId)  $default,) {final _that = this;
switch (_that) {
case _SortingDestinationInput():
return $default(_that.partnerId,_that.candidateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int partnerId,  int candidateId)?  $default,) {final _that = this;
switch (_that) {
case _SortingDestinationInput() when $default != null:
return $default(_that.partnerId,_that.candidateId);case _:
  return null;

}
}

}

/// @nodoc


class _SortingDestinationInput implements SortingDestinationInput {
  const _SortingDestinationInput({required this.partnerId, required this.candidateId});


@override final  int partnerId;
@override final  int candidateId;

/// Create a copy of SortingDestinationInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortingDestinationInputCopyWith<_SortingDestinationInput> get copyWith => __$SortingDestinationInputCopyWithImpl<_SortingDestinationInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingDestinationInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,candidateId);
}

@override
String toString() {
    return 'SortingDestinationInput(partnerId: $partnerId, candidateId: $candidateId)';
}


}

/// @nodoc
abstract mixin class _$SortingDestinationInputCopyWith<$Res> implements $SortingDestinationInputCopyWith<$Res> {
  factory _$SortingDestinationInputCopyWith(_SortingDestinationInput value, $Res Function(_SortingDestinationInput) _then) = __$SortingDestinationInputCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, int candidateId
});




}
/// @nodoc
class __$SortingDestinationInputCopyWithImpl<$Res>
    implements _$SortingDestinationInputCopyWith<$Res> {
  __$SortingDestinationInputCopyWithImpl(this._self, this._then);

  final _SortingDestinationInput _self;
  final $Res Function(_SortingDestinationInput) _then;

/// Create a copy of SortingDestinationInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? candidateId = null,}) {
  return _then(_SortingDestinationInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SortingDestinationViewState {

 NavigationIntent? get navigationIntent; LogisticsMasters? get masters; bool get busy; String? get error; String get search; int? get destinationOfficeId; bool get containerSorting;
/// Create a copy of SortingDestinationViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingDestinationViewStateCopyWith<SortingDestinationViewState> get copyWith => _$SortingDestinationViewStateCopyWithImpl<SortingDestinationViewState>(this as SortingDestinationViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SortingDestinationViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingDestinationViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting));
}


@override
int get hashCode {
  final _this = this as SortingDestinationViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.masters,_this.busy,_this.error,_this.search,_this.destinationOfficeId,_this.containerSorting);
}

@override
String toString() {
  final _this = this as SortingDestinationViewState;
  return 'SortingDestinationViewState(navigationIntent: ${_this.navigationIntent}, masters: ${_this.masters}, busy: ${_this.busy}, error: ${_this.error}, search: ${_this.search}, destinationOfficeId: ${_this.destinationOfficeId}, containerSorting: ${_this.containerSorting})';
}


}

/// @nodoc
abstract mixin class $SortingDestinationViewStateCopyWith<$Res>  {
  factory $SortingDestinationViewStateCopyWith(SortingDestinationViewState value, $Res Function(SortingDestinationViewState) _then) = _$SortingDestinationViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, LogisticsMasters? masters, bool busy, String? error, String search, int? destinationOfficeId, bool containerSorting
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$SortingDestinationViewStateCopyWithImpl<$Res>
    implements $SortingDestinationViewStateCopyWith<$Res> {
  _$SortingDestinationViewStateCopyWithImpl(this._self, this._then);

  final SortingDestinationViewState _self;
  final $Res Function(SortingDestinationViewState) _then;

/// Create a copy of SortingDestinationViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? search = null,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(SortingDestinationViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SortingDestinationViewState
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


/// Adds pattern-matching-related methods to [SortingDestinationViewState].
extension SortingDestinationViewStatePatterns on SortingDestinationViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SortingDestinationViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SortingDestinationViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SortingDestinationViewState value)  $default,){
final _that = this;
switch (_that) {
case _SortingDestinationViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SortingDestinationViewState value)?  $default,){
final _that = this;
switch (_that) {
case _SortingDestinationViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  LogisticsMasters? masters,  bool busy,  String? error,  String search,  int? destinationOfficeId,  bool containerSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SortingDestinationViewState() when $default != null:
return $default(_that.navigationIntent,_that.masters,_that.busy,_that.error,_that.search,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  LogisticsMasters? masters,  bool busy,  String? error,  String search,  int? destinationOfficeId,  bool containerSorting)  $default,) {final _that = this;
switch (_that) {
case _SortingDestinationViewState():
return $default(_that.navigationIntent,_that.masters,_that.busy,_that.error,_that.search,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  LogisticsMasters? masters,  bool busy,  String? error,  String search,  int? destinationOfficeId,  bool containerSorting)?  $default,) {final _that = this;
switch (_that) {
case _SortingDestinationViewState() when $default != null:
return $default(_that.navigationIntent,_that.masters,_that.busy,_that.error,_that.search,_that.destinationOfficeId,_that.containerSorting);case _:
  return null;

}
}

}

/// @nodoc


class _SortingDestinationViewState extends SortingDestinationViewState {
  const _SortingDestinationViewState({this.navigationIntent, this.masters, this.busy = false, this.error, this.search = '', this.destinationOfficeId, this.containerSorting = false}): super._();


@override final  NavigationIntent? navigationIntent;
@override final  LogisticsMasters? masters;
@override@JsonKey() final  bool busy;
@override final  String? error;
@override@JsonKey() final  String search;
@override final  int? destinationOfficeId;
@override@JsonKey() final  bool containerSorting;

/// Create a copy of SortingDestinationViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortingDestinationViewStateCopyWith<_SortingDestinationViewState> get copyWith => __$SortingDestinationViewStateCopyWithImpl<_SortingDestinationViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingDestinationViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.search, search) || other.search == search)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,masters,busy,error,search,destinationOfficeId,containerSorting);
}

@override
String toString() {
    return 'SortingDestinationViewState(navigationIntent: $navigationIntent, masters: $masters, busy: $busy, error: $error, search: $search, destinationOfficeId: $destinationOfficeId, containerSorting: $containerSorting)';
}


}

/// @nodoc
abstract mixin class _$SortingDestinationViewStateCopyWith<$Res> implements $SortingDestinationViewStateCopyWith<$Res> {
  factory _$SortingDestinationViewStateCopyWith(_SortingDestinationViewState value, $Res Function(_SortingDestinationViewState) _then) = __$SortingDestinationViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, LogisticsMasters? masters, bool busy, String? error, String search, int? destinationOfficeId, bool containerSorting
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$SortingDestinationViewStateCopyWithImpl<$Res>
    implements _$SortingDestinationViewStateCopyWith<$Res> {
  __$SortingDestinationViewStateCopyWithImpl(this._self, this._then);

  final _SortingDestinationViewState _self;
  final $Res Function(_SortingDestinationViewState) _then;

/// Create a copy of SortingDestinationViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? search = null,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(_SortingDestinationViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SortingDestinationViewState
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
