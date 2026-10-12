// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'putaway_location_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PutawayLocationViewState {

 NavigationIntent? get navigationIntent; int? get sourceLocationId; int? get destinationLocationId; String? get error;
/// Create a copy of PutawayLocationViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PutawayLocationViewStateCopyWith<PutawayLocationViewState> get copyWith => _$PutawayLocationViewStateCopyWithImpl<PutawayLocationViewState>(this as PutawayLocationViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PutawayLocationViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PutawayLocationViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as PutawayLocationViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.sourceLocationId,_this.destinationLocationId,_this.error);
}

@override
String toString() {
  final _this = this as PutawayLocationViewState;
  return 'PutawayLocationViewState(navigationIntent: ${_this.navigationIntent}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $PutawayLocationViewStateCopyWith<$Res>  {
  factory $PutawayLocationViewStateCopyWith(PutawayLocationViewState value, $Res Function(PutawayLocationViewState) _then) = _$PutawayLocationViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, int? sourceLocationId, int? destinationLocationId, String? error
});




}
/// @nodoc
class _$PutawayLocationViewStateCopyWithImpl<$Res>
    implements $PutawayLocationViewStateCopyWith<$Res> {
  _$PutawayLocationViewStateCopyWithImpl(this._self, this._then);

  final PutawayLocationViewState _self;
  final $Res Function(PutawayLocationViewState) _then;

/// Create a copy of PutawayLocationViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? error = freezed,}) {
  return _then(PutawayLocationViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PutawayLocationViewState].
extension PutawayLocationViewStatePatterns on PutawayLocationViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PutawayLocationViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PutawayLocationViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PutawayLocationViewState value)  $default,){
final _that = this;
switch (_that) {
case _PutawayLocationViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PutawayLocationViewState value)?  $default,){
final _that = this;
switch (_that) {
case _PutawayLocationViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  int? sourceLocationId,  int? destinationLocationId,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PutawayLocationViewState() when $default != null:
return $default(_that.navigationIntent,_that.sourceLocationId,_that.destinationLocationId,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  int? sourceLocationId,  int? destinationLocationId,  String? error)  $default,) {final _that = this;
switch (_that) {
case _PutawayLocationViewState():
return $default(_that.navigationIntent,_that.sourceLocationId,_that.destinationLocationId,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  int? sourceLocationId,  int? destinationLocationId,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _PutawayLocationViewState() when $default != null:
return $default(_that.navigationIntent,_that.sourceLocationId,_that.destinationLocationId,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _PutawayLocationViewState implements PutawayLocationViewState {
  const _PutawayLocationViewState({this.navigationIntent, this.sourceLocationId, this.destinationLocationId, this.error});
  

@override final  NavigationIntent? navigationIntent;
@override final  int? sourceLocationId;
@override final  int? destinationLocationId;
@override final  String? error;

/// Create a copy of PutawayLocationViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PutawayLocationViewStateCopyWith<_PutawayLocationViewState> get copyWith => __$PutawayLocationViewStateCopyWithImpl<_PutawayLocationViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PutawayLocationViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,sourceLocationId,destinationLocationId,error);
}

@override
String toString() {
    return 'PutawayLocationViewState(navigationIntent: $navigationIntent, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, error: $error)';
}


}

/// @nodoc
abstract mixin class _$PutawayLocationViewStateCopyWith<$Res> implements $PutawayLocationViewStateCopyWith<$Res> {
  factory _$PutawayLocationViewStateCopyWith(_PutawayLocationViewState value, $Res Function(_PutawayLocationViewState) _then) = __$PutawayLocationViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, int? sourceLocationId, int? destinationLocationId, String? error
});




}
/// @nodoc
class __$PutawayLocationViewStateCopyWithImpl<$Res>
    implements _$PutawayLocationViewStateCopyWith<$Res> {
  __$PutawayLocationViewStateCopyWithImpl(this._self, this._then);

  final _PutawayLocationViewState _self;
  final $Res Function(_PutawayLocationViewState) _then;

/// Create a copy of PutawayLocationViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? error = freezed,}) {
  return _then(_PutawayLocationViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
