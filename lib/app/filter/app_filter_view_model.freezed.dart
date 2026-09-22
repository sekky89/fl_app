// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_filter_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppFilterState {

 String get query; Set<String> get selectedValues;
/// Create a copy of AppFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppFilterStateCopyWith<AppFilterState> get copyWith => _$AppFilterStateCopyWithImpl<AppFilterState>(this as AppFilterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppFilterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppFilterState&&(identical(other.query, _this.query) || other.query == _this.query)&&const DeepCollectionEquality().equals(other.selectedValues, _this.selectedValues));
}


@override
int get hashCode {
  final _this = this as AppFilterState;
  return Object.hash(runtimeType,_this.query,const DeepCollectionEquality().hash(_this.selectedValues));
}

@override
String toString() {
  final _this = this as AppFilterState;
  return 'AppFilterState(query: ${_this.query}, selectedValues: ${_this.selectedValues})';
}


}

/// @nodoc
abstract mixin class $AppFilterStateCopyWith<$Res>  {
  factory $AppFilterStateCopyWith(AppFilterState value, $Res Function(AppFilterState) _then) = _$AppFilterStateCopyWithImpl;
@useResult
$Res call({
 String query, Set<String> selectedValues
});




}
/// @nodoc
class _$AppFilterStateCopyWithImpl<$Res>
    implements $AppFilterStateCopyWith<$Res> {
  _$AppFilterStateCopyWithImpl(this._self, this._then);

  final AppFilterState _self;
  final $Res Function(AppFilterState) _then;

/// Create a copy of AppFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? selectedValues = null,}) {
  return _then(AppFilterState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,selectedValues: null == selectedValues ? _self.selectedValues : selectedValues // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AppFilterState].
extension AppFilterStatePatterns on AppFilterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppFilterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppFilterState value)  $default,){
final _that = this;
switch (_that) {
case _AppFilterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _AppFilterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  Set<String> selectedValues)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppFilterState() when $default != null:
return $default(_that.query,_that.selectedValues);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  Set<String> selectedValues)  $default,) {final _that = this;
switch (_that) {
case _AppFilterState():
return $default(_that.query,_that.selectedValues);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  Set<String> selectedValues)?  $default,) {final _that = this;
switch (_that) {
case _AppFilterState() when $default != null:
return $default(_that.query,_that.selectedValues);case _:
  return null;

}
}

}

/// @nodoc


class _AppFilterState implements AppFilterState {
  const _AppFilterState({this.query = '',  Set<String> selectedValues = const <String>{}}): _selectedValues = selectedValues;
  

@override@JsonKey() final  String query;
 final  Set<String> _selectedValues;
@override@JsonKey() Set<String> get selectedValues {
  if (_selectedValues is EqualUnmodifiableSetView) return _selectedValues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedValues);
}


/// Create a copy of AppFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppFilterStateCopyWith<_AppFilterState> get copyWith => __$AppFilterStateCopyWithImpl<_AppFilterState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppFilterState&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.selectedValues, _selectedValues));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_selectedValues));
}

@override
String toString() {
    return 'AppFilterState(query: $query, selectedValues: $selectedValues)';
}


}

/// @nodoc
abstract mixin class _$AppFilterStateCopyWith<$Res> implements $AppFilterStateCopyWith<$Res> {
  factory _$AppFilterStateCopyWith(_AppFilterState value, $Res Function(_AppFilterState) _then) = __$AppFilterStateCopyWithImpl;
@override @useResult
$Res call({
 String query, Set<String> selectedValues
});




}
/// @nodoc
class __$AppFilterStateCopyWithImpl<$Res>
    implements _$AppFilterStateCopyWith<$Res> {
  __$AppFilterStateCopyWithImpl(this._self, this._then);

  final _AppFilterState _self;
  final $Res Function(_AppFilterState) _then;

/// Create a copy of AppFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? selectedValues = null,}) {
  return _then(_AppFilterState(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,selectedValues: null == selectedValues ? _self._selectedValues : selectedValues // ignore: cast_nullable_to_non_nullable
as Set<String>,
  ));
}


}

// dart format on
