// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workflow_page_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkflowPageState {

 String get searchQuery; Set<String> get selectedItemIds; NavigationIntent? get navigationIntent;
/// Create a copy of WorkflowPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowPageStateCopyWith<WorkflowPageState> get copyWith => _$WorkflowPageStateCopyWithImpl<WorkflowPageState>(this as WorkflowPageState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowPageState&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other.selectedItemIds, selectedItemIds)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode => Object.hash(runtimeType,searchQuery,const DeepCollectionEquality().hash(selectedItemIds),navigationIntent);

@override
String toString() {
  return 'WorkflowPageState(searchQuery: $searchQuery, selectedItemIds: $selectedItemIds, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class $WorkflowPageStateCopyWith<$Res>  {
  factory $WorkflowPageStateCopyWith(WorkflowPageState value, $Res Function(WorkflowPageState) _then) = _$WorkflowPageStateCopyWithImpl;
@useResult
$Res call({
 String searchQuery, Set<String> selectedItemIds, NavigationIntent? navigationIntent
});




}
/// @nodoc
class _$WorkflowPageStateCopyWithImpl<$Res>
    implements $WorkflowPageStateCopyWith<$Res> {
  _$WorkflowPageStateCopyWithImpl(this._self, this._then);

  final WorkflowPageState _self;
  final $Res Function(WorkflowPageState) _then;

/// Create a copy of WorkflowPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? searchQuery = null,Object? selectedItemIds = null,Object? navigationIntent = freezed,}) {
  return _then(_self.copyWith(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedItemIds: null == selectedItemIds ? _self.selectedItemIds : selectedItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkflowPageState].
extension WorkflowPageStatePatterns on WorkflowPageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowPageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowPageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowPageState value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowPageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowPageState value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowPageState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String searchQuery,  Set<String> selectedItemIds,  NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowPageState() when $default != null:
return $default(_that.searchQuery,_that.selectedItemIds,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String searchQuery,  Set<String> selectedItemIds,  NavigationIntent? navigationIntent)  $default,) {final _that = this;
switch (_that) {
case _WorkflowPageState():
return $default(_that.searchQuery,_that.selectedItemIds,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String searchQuery,  Set<String> selectedItemIds,  NavigationIntent? navigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowPageState() when $default != null:
return $default(_that.searchQuery,_that.selectedItemIds,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _WorkflowPageState implements WorkflowPageState {
  const _WorkflowPageState({this.searchQuery = '', final  Set<String> selectedItemIds = const {}, this.navigationIntent}): _selectedItemIds = selectedItemIds;
  

@override@JsonKey() final  String searchQuery;
 final  Set<String> _selectedItemIds;
@override@JsonKey() Set<String> get selectedItemIds {
  if (_selectedItemIds is EqualUnmodifiableSetView) return _selectedItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_selectedItemIds);
}

@override final  NavigationIntent? navigationIntent;

/// Create a copy of WorkflowPageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowPageStateCopyWith<_WorkflowPageState> get copyWith => __$WorkflowPageStateCopyWithImpl<_WorkflowPageState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowPageState&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&const DeepCollectionEquality().equals(other._selectedItemIds, _selectedItemIds)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode => Object.hash(runtimeType,searchQuery,const DeepCollectionEquality().hash(_selectedItemIds),navigationIntent);

@override
String toString() {
  return 'WorkflowPageState(searchQuery: $searchQuery, selectedItemIds: $selectedItemIds, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$WorkflowPageStateCopyWith<$Res> implements $WorkflowPageStateCopyWith<$Res> {
  factory _$WorkflowPageStateCopyWith(_WorkflowPageState value, $Res Function(_WorkflowPageState) _then) = __$WorkflowPageStateCopyWithImpl;
@override @useResult
$Res call({
 String searchQuery, Set<String> selectedItemIds, NavigationIntent? navigationIntent
});




}
/// @nodoc
class __$WorkflowPageStateCopyWithImpl<$Res>
    implements _$WorkflowPageStateCopyWith<$Res> {
  __$WorkflowPageStateCopyWithImpl(this._self, this._then);

  final _WorkflowPageState _self;
  final $Res Function(_WorkflowPageState) _then;

/// Create a copy of WorkflowPageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? searchQuery = null,Object? selectedItemIds = null,Object? navigationIntent = freezed,}) {
  return _then(_WorkflowPageState(
searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedItemIds: null == selectedItemIds ? _self._selectedItemIds : selectedItemIds // ignore: cast_nullable_to_non_nullable
as Set<String>,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
