// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'imports_upload_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportsUploadViewState {

 NavigationIntent? get navigationIntent;
/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportsUploadViewStateCopyWith<ImportsUploadViewState> get copyWith => _$ImportsUploadViewStateCopyWithImpl<ImportsUploadViewState>(this as ImportsUploadViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportsUploadViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportsUploadViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as ImportsUploadViewState;
  return Object.hash(runtimeType,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as ImportsUploadViewState;
  return 'ImportsUploadViewState(navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $ImportsUploadViewStateCopyWith<$Res>  {
  factory $ImportsUploadViewStateCopyWith(ImportsUploadViewState value, $Res Function(ImportsUploadViewState) _then) = _$ImportsUploadViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$ImportsUploadViewStateCopyWithImpl<$Res>
    implements $ImportsUploadViewStateCopyWith<$Res> {
  _$ImportsUploadViewStateCopyWithImpl(this._self, this._then);

  final ImportsUploadViewState _self;
  final $Res Function(ImportsUploadViewState) _then;

/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,}) {
  return _then(ImportsUploadViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportsUploadViewState].
extension ImportsUploadViewStatePatterns on ImportsUploadViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportsUploadViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportsUploadViewState value)  $default,){
final _that = this;
switch (_that) {
case _ImportsUploadViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportsUploadViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
return $default(_that.navigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent)  $default,) {final _that = this;
switch (_that) {
case _ImportsUploadViewState():
return $default(_that.navigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
return $default(_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _ImportsUploadViewState implements ImportsUploadViewState {
  const _ImportsUploadViewState({this.navigationIntent});
  

@override final  NavigationIntent? navigationIntent;

/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportsUploadViewStateCopyWith<_ImportsUploadViewState> get copyWith => __$ImportsUploadViewStateCopyWithImpl<_ImportsUploadViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportsUploadViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent);
}

@override
String toString() {
    return 'ImportsUploadViewState(navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$ImportsUploadViewStateCopyWith<$Res> implements $ImportsUploadViewStateCopyWith<$Res> {
  factory _$ImportsUploadViewStateCopyWith(_ImportsUploadViewState value, $Res Function(_ImportsUploadViewState) _then) = __$ImportsUploadViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$ImportsUploadViewStateCopyWithImpl<$Res>
    implements _$ImportsUploadViewStateCopyWith<$Res> {
  __$ImportsUploadViewStateCopyWithImpl(this._self, this._then);

  final _ImportsUploadViewState _self;
  final $Res Function(_ImportsUploadViewState) _then;

/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,}) {
  return _then(_ImportsUploadViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
