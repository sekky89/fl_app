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

 NavigationIntent? get navigationIntent;
/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportsScopeViewStateCopyWith<ImportsScopeViewState> get copyWith => _$ImportsScopeViewStateCopyWithImpl<ImportsScopeViewState>(this as ImportsScopeViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportsScopeViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportsScopeViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as ImportsScopeViewState;
  return Object.hash(runtimeType,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as ImportsScopeViewState;
  return 'ImportsScopeViewState(navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $ImportsScopeViewStateCopyWith<$Res>  {
  factory $ImportsScopeViewStateCopyWith(ImportsScopeViewState value, $Res Function(ImportsScopeViewState) _then) = _$ImportsScopeViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$ImportsScopeViewStateCopyWithImpl<$Res>
    implements $ImportsScopeViewStateCopyWith<$Res> {
  _$ImportsScopeViewStateCopyWithImpl(this._self, this._then);

  final ImportsScopeViewState _self;
  final $Res Function(ImportsScopeViewState) _then;

/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,}) {
  return _then(ImportsScopeViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportsScopeViewState() when $default != null:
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
case _ImportsScopeViewState():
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
case _ImportsScopeViewState() when $default != null:
return $default(_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _ImportsScopeViewState implements ImportsScopeViewState {
  const _ImportsScopeViewState({this.navigationIntent});
  

@override final  NavigationIntent? navigationIntent;

/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportsScopeViewStateCopyWith<_ImportsScopeViewState> get copyWith => __$ImportsScopeViewStateCopyWithImpl<_ImportsScopeViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportsScopeViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent);
}

@override
String toString() {
    return 'ImportsScopeViewState(navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$ImportsScopeViewStateCopyWith<$Res> implements $ImportsScopeViewStateCopyWith<$Res> {
  factory _$ImportsScopeViewStateCopyWith(_ImportsScopeViewState value, $Res Function(_ImportsScopeViewState) _then) = __$ImportsScopeViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$ImportsScopeViewStateCopyWithImpl<$Res>
    implements _$ImportsScopeViewStateCopyWith<$Res> {
  __$ImportsScopeViewStateCopyWithImpl(this._self, this._then);

  final _ImportsScopeViewState _self;
  final $Res Function(_ImportsScopeViewState) _then;

/// Create a copy of ImportsScopeViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,}) {
  return _then(_ImportsScopeViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
