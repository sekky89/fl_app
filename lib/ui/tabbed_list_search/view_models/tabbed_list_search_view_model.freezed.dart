// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tabbed_list_search_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TabbedListSearchState {

 TabbedListSearchTab get selectedTab; TabbedListSearchFilter get selectedFilter; String get query; TabbedListSearchFilter get appliedFilter; String get appliedQuery;
/// Create a copy of TabbedListSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabbedListSearchStateCopyWith<TabbedListSearchState> get copyWith => _$TabbedListSearchStateCopyWithImpl<TabbedListSearchState>(this as TabbedListSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TabbedListSearchState&&(identical(other.selectedTab, selectedTab) || other.selectedTab == selectedTab)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&(identical(other.query, query) || other.query == query)&&(identical(other.appliedFilter, appliedFilter) || other.appliedFilter == appliedFilter)&&(identical(other.appliedQuery, appliedQuery) || other.appliedQuery == appliedQuery));
}


@override
int get hashCode => Object.hash(runtimeType,selectedTab,selectedFilter,query,appliedFilter,appliedQuery);

@override
String toString() {
  return 'TabbedListSearchState(selectedTab: $selectedTab, selectedFilter: $selectedFilter, query: $query, appliedFilter: $appliedFilter, appliedQuery: $appliedQuery)';
}


}

/// @nodoc
abstract mixin class $TabbedListSearchStateCopyWith<$Res>  {
  factory $TabbedListSearchStateCopyWith(TabbedListSearchState value, $Res Function(TabbedListSearchState) _then) = _$TabbedListSearchStateCopyWithImpl;
@useResult
$Res call({
 TabbedListSearchTab selectedTab, TabbedListSearchFilter selectedFilter, String query, TabbedListSearchFilter appliedFilter, String appliedQuery
});




}
/// @nodoc
class _$TabbedListSearchStateCopyWithImpl<$Res>
    implements $TabbedListSearchStateCopyWith<$Res> {
  _$TabbedListSearchStateCopyWithImpl(this._self, this._then);

  final TabbedListSearchState _self;
  final $Res Function(TabbedListSearchState) _then;

/// Create a copy of TabbedListSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedTab = null,Object? selectedFilter = null,Object? query = null,Object? appliedFilter = null,Object? appliedQuery = null,}) {
  return _then(TabbedListSearchState(
selectedTab: null == selectedTab ? _self.selectedTab : selectedTab // ignore: cast_nullable_to_non_nullable
as TabbedListSearchTab,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,appliedFilter: null == appliedFilter ? _self.appliedFilter : appliedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,appliedQuery: null == appliedQuery ? _self.appliedQuery : appliedQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TabbedListSearchState].
extension TabbedListSearchStatePatterns on TabbedListSearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TabbedListSearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TabbedListSearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TabbedListSearchState value)  $default,){
final _that = this;
switch (_that) {
case _TabbedListSearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TabbedListSearchState value)?  $default,){
final _that = this;
switch (_that) {
case _TabbedListSearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TabbedListSearchTab selectedTab,  TabbedListSearchFilter selectedFilter,  String query,  TabbedListSearchFilter appliedFilter,  String appliedQuery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TabbedListSearchState() when $default != null:
return $default(_that.selectedTab,_that.selectedFilter,_that.query,_that.appliedFilter,_that.appliedQuery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TabbedListSearchTab selectedTab,  TabbedListSearchFilter selectedFilter,  String query,  TabbedListSearchFilter appliedFilter,  String appliedQuery)  $default,) {final _that = this;
switch (_that) {
case _TabbedListSearchState():
return $default(_that.selectedTab,_that.selectedFilter,_that.query,_that.appliedFilter,_that.appliedQuery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TabbedListSearchTab selectedTab,  TabbedListSearchFilter selectedFilter,  String query,  TabbedListSearchFilter appliedFilter,  String appliedQuery)?  $default,) {final _that = this;
switch (_that) {
case _TabbedListSearchState() when $default != null:
return $default(_that.selectedTab,_that.selectedFilter,_that.query,_that.appliedFilter,_that.appliedQuery);case _:
  return null;

}
}

}

/// @nodoc


class _TabbedListSearchState implements TabbedListSearchState {
  const _TabbedListSearchState({this.selectedTab = TabbedListSearchTab.recent, this.selectedFilter = TabbedListSearchFilter.all, this.query = '', this.appliedFilter = TabbedListSearchFilter.all, this.appliedQuery = ''});
  

@override@JsonKey() final  TabbedListSearchTab selectedTab;
@override@JsonKey() final  TabbedListSearchFilter selectedFilter;
@override@JsonKey() final  String query;
@override@JsonKey() final  TabbedListSearchFilter appliedFilter;
@override@JsonKey() final  String appliedQuery;

/// Create a copy of TabbedListSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabbedListSearchStateCopyWith<_TabbedListSearchState> get copyWith => __$TabbedListSearchStateCopyWithImpl<_TabbedListSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabbedListSearchState&&(identical(other.selectedTab, selectedTab) || other.selectedTab == selectedTab)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&(identical(other.query, query) || other.query == query)&&(identical(other.appliedFilter, appliedFilter) || other.appliedFilter == appliedFilter)&&(identical(other.appliedQuery, appliedQuery) || other.appliedQuery == appliedQuery));
}


@override
int get hashCode => Object.hash(runtimeType,selectedTab,selectedFilter,query,appliedFilter,appliedQuery);

@override
String toString() {
  return 'TabbedListSearchState(selectedTab: $selectedTab, selectedFilter: $selectedFilter, query: $query, appliedFilter: $appliedFilter, appliedQuery: $appliedQuery)';
}


}

/// @nodoc
abstract mixin class _$TabbedListSearchStateCopyWith<$Res> implements $TabbedListSearchStateCopyWith<$Res> {
  factory _$TabbedListSearchStateCopyWith(_TabbedListSearchState value, $Res Function(_TabbedListSearchState) _then) = __$TabbedListSearchStateCopyWithImpl;
@override @useResult
$Res call({
 TabbedListSearchTab selectedTab, TabbedListSearchFilter selectedFilter, String query, TabbedListSearchFilter appliedFilter, String appliedQuery
});




}
/// @nodoc
class __$TabbedListSearchStateCopyWithImpl<$Res>
    implements _$TabbedListSearchStateCopyWith<$Res> {
  __$TabbedListSearchStateCopyWithImpl(this._self, this._then);

  final _TabbedListSearchState _self;
  final $Res Function(_TabbedListSearchState) _then;

/// Create a copy of TabbedListSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedTab = null,Object? selectedFilter = null,Object? query = null,Object? appliedFilter = null,Object? appliedQuery = null,}) {
  return _then(_TabbedListSearchState(
selectedTab: null == selectedTab ? _self.selectedTab : selectedTab // ignore: cast_nullable_to_non_nullable
as TabbedListSearchTab,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,appliedFilter: null == appliedFilter ? _self.appliedFilter : appliedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,appliedQuery: null == appliedQuery ? _self.appliedQuery : appliedQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
