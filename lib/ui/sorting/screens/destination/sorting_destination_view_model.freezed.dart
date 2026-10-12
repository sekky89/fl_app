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
mixin _$SortingDestinationViewState {

 NavigationIntent? get navigationIntent; String get search; int? get destinationOfficeId; bool get containerSorting;
/// Create a copy of SortingDestinationViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingDestinationViewStateCopyWith<SortingDestinationViewState> get copyWith => _$SortingDestinationViewStateCopyWithImpl<SortingDestinationViewState>(this as SortingDestinationViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SortingDestinationViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingDestinationViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting));
}


@override
int get hashCode {
  final _this = this as SortingDestinationViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.search,_this.destinationOfficeId,_this.containerSorting);
}

@override
String toString() {
  final _this = this as SortingDestinationViewState;
  return 'SortingDestinationViewState(navigationIntent: ${_this.navigationIntent}, search: ${_this.search}, destinationOfficeId: ${_this.destinationOfficeId}, containerSorting: ${_this.containerSorting})';
}


}

/// @nodoc
abstract mixin class $SortingDestinationViewStateCopyWith<$Res>  {
  factory $SortingDestinationViewStateCopyWith(SortingDestinationViewState value, $Res Function(SortingDestinationViewState) _then) = _$SortingDestinationViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String search, int? destinationOfficeId, bool containerSorting
});




}
/// @nodoc
class _$SortingDestinationViewStateCopyWithImpl<$Res>
    implements $SortingDestinationViewStateCopyWith<$Res> {
  _$SortingDestinationViewStateCopyWithImpl(this._self, this._then);

  final SortingDestinationViewState _self;
  final $Res Function(SortingDestinationViewState) _then;

/// Create a copy of SortingDestinationViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? search = null,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(SortingDestinationViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String search,  int? destinationOfficeId,  bool containerSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SortingDestinationViewState() when $default != null:
return $default(_that.navigationIntent,_that.search,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String search,  int? destinationOfficeId,  bool containerSorting)  $default,) {final _that = this;
switch (_that) {
case _SortingDestinationViewState():
return $default(_that.navigationIntent,_that.search,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String search,  int? destinationOfficeId,  bool containerSorting)?  $default,) {final _that = this;
switch (_that) {
case _SortingDestinationViewState() when $default != null:
return $default(_that.navigationIntent,_that.search,_that.destinationOfficeId,_that.containerSorting);case _:
  return null;

}
}

}

/// @nodoc


class _SortingDestinationViewState implements SortingDestinationViewState {
  const _SortingDestinationViewState({this.navigationIntent, this.search = '', this.destinationOfficeId, this.containerSorting = false});
  

@override final  NavigationIntent? navigationIntent;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingDestinationViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.search, search) || other.search == search)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,search,destinationOfficeId,containerSorting);
}

@override
String toString() {
    return 'SortingDestinationViewState(navigationIntent: $navigationIntent, search: $search, destinationOfficeId: $destinationOfficeId, containerSorting: $containerSorting)';
}


}

/// @nodoc
abstract mixin class _$SortingDestinationViewStateCopyWith<$Res> implements $SortingDestinationViewStateCopyWith<$Res> {
  factory _$SortingDestinationViewStateCopyWith(_SortingDestinationViewState value, $Res Function(_SortingDestinationViewState) _then) = __$SortingDestinationViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String search, int? destinationOfficeId, bool containerSorting
});




}
/// @nodoc
class __$SortingDestinationViewStateCopyWithImpl<$Res>
    implements _$SortingDestinationViewStateCopyWith<$Res> {
  __$SortingDestinationViewStateCopyWithImpl(this._self, this._then);

  final _SortingDestinationViewState _self;
  final $Res Function(_SortingDestinationViewState) _then;

/// Create a copy of SortingDestinationViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? search = null,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(_SortingDestinationViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
