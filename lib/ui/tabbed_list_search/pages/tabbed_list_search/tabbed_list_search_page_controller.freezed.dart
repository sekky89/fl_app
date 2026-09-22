// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tabbed_list_search_page_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TabbedListSearchPageState {

 TabbedListSearchTab get selectedTab; TabbedListSearchFilter get selectedFilter; String get query; TabbedListSearchFilter get appliedFilter; String get appliedQuery;
/// Create a copy of TabbedListSearchPageState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabbedListSearchPageStateCopyWith<TabbedListSearchPageState> get copyWith => _$TabbedListSearchPageStateCopyWithImpl<TabbedListSearchPageState>(this as TabbedListSearchPageState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TabbedListSearchPageState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TabbedListSearchPageState&&(identical(other.selectedTab, _this.selectedTab) || other.selectedTab == _this.selectedTab)&&(identical(other.selectedFilter, _this.selectedFilter) || other.selectedFilter == _this.selectedFilter)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.appliedFilter, _this.appliedFilter) || other.appliedFilter == _this.appliedFilter)&&(identical(other.appliedQuery, _this.appliedQuery) || other.appliedQuery == _this.appliedQuery));
}


@override
int get hashCode {
  final _this = this as TabbedListSearchPageState;
  return Object.hash(runtimeType,_this.selectedTab,_this.selectedFilter,_this.query,_this.appliedFilter,_this.appliedQuery);
}

@override
String toString() {
  final _this = this as TabbedListSearchPageState;
  return 'TabbedListSearchPageState(selectedTab: ${_this.selectedTab}, selectedFilter: ${_this.selectedFilter}, query: ${_this.query}, appliedFilter: ${_this.appliedFilter}, appliedQuery: ${_this.appliedQuery})';
}


}

/// @nodoc
abstract mixin class $TabbedListSearchPageStateCopyWith<$Res>  {
  factory $TabbedListSearchPageStateCopyWith(TabbedListSearchPageState value, $Res Function(TabbedListSearchPageState) _then) = _$TabbedListSearchPageStateCopyWithImpl;
@useResult
$Res call({
 TabbedListSearchTab selectedTab, TabbedListSearchFilter selectedFilter, String query, TabbedListSearchFilter appliedFilter, String appliedQuery
});




}
/// @nodoc
class _$TabbedListSearchPageStateCopyWithImpl<$Res>
    implements $TabbedListSearchPageStateCopyWith<$Res> {
  _$TabbedListSearchPageStateCopyWithImpl(this._self, this._then);

  final TabbedListSearchPageState _self;
  final $Res Function(TabbedListSearchPageState) _then;

/// Create a copy of TabbedListSearchPageState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedTab = null,Object? selectedFilter = null,Object? query = null,Object? appliedFilter = null,Object? appliedQuery = null,}) {
  return _then(TabbedListSearchPageState(
selectedTab: null == selectedTab ? _self.selectedTab : selectedTab // ignore: cast_nullable_to_non_nullable
as TabbedListSearchTab,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,appliedFilter: null == appliedFilter ? _self.appliedFilter : appliedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,appliedQuery: null == appliedQuery ? _self.appliedQuery : appliedQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TabbedListSearchPageState].
extension TabbedListSearchPageStatePatterns on TabbedListSearchPageState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TabbedListSearchPageState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TabbedListSearchPageState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TabbedListSearchPageState value)  $default,){
final _that = this;
switch (_that) {
case _TabbedListSearchPageState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TabbedListSearchPageState value)?  $default,){
final _that = this;
switch (_that) {
case _TabbedListSearchPageState() when $default != null:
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
case _TabbedListSearchPageState() when $default != null:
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
case _TabbedListSearchPageState():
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
case _TabbedListSearchPageState() when $default != null:
return $default(_that.selectedTab,_that.selectedFilter,_that.query,_that.appliedFilter,_that.appliedQuery);case _:
  return null;

}
}

}

/// @nodoc


class _TabbedListSearchPageState implements TabbedListSearchPageState {
  const _TabbedListSearchPageState({this.selectedTab = TabbedListSearchTab.recent, this.selectedFilter = TabbedListSearchFilter.all, this.query = '', this.appliedFilter = TabbedListSearchFilter.all, this.appliedQuery = ''});
  

@override@JsonKey() final  TabbedListSearchTab selectedTab;
@override@JsonKey() final  TabbedListSearchFilter selectedFilter;
@override@JsonKey() final  String query;
@override@JsonKey() final  TabbedListSearchFilter appliedFilter;
@override@JsonKey() final  String appliedQuery;

/// Create a copy of TabbedListSearchPageState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabbedListSearchPageStateCopyWith<_TabbedListSearchPageState> get copyWith => __$TabbedListSearchPageStateCopyWithImpl<_TabbedListSearchPageState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabbedListSearchPageState&&(identical(other.selectedTab, selectedTab) || other.selectedTab == selectedTab)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&(identical(other.query, query) || other.query == query)&&(identical(other.appliedFilter, appliedFilter) || other.appliedFilter == appliedFilter)&&(identical(other.appliedQuery, appliedQuery) || other.appliedQuery == appliedQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedTab,selectedFilter,query,appliedFilter,appliedQuery);
}

@override
String toString() {
    return 'TabbedListSearchPageState(selectedTab: $selectedTab, selectedFilter: $selectedFilter, query: $query, appliedFilter: $appliedFilter, appliedQuery: $appliedQuery)';
}


}

/// @nodoc
abstract mixin class _$TabbedListSearchPageStateCopyWith<$Res> implements $TabbedListSearchPageStateCopyWith<$Res> {
  factory _$TabbedListSearchPageStateCopyWith(_TabbedListSearchPageState value, $Res Function(_TabbedListSearchPageState) _then) = __$TabbedListSearchPageStateCopyWithImpl;
@override @useResult
$Res call({
 TabbedListSearchTab selectedTab, TabbedListSearchFilter selectedFilter, String query, TabbedListSearchFilter appliedFilter, String appliedQuery
});




}
/// @nodoc
class __$TabbedListSearchPageStateCopyWithImpl<$Res>
    implements _$TabbedListSearchPageStateCopyWith<$Res> {
  __$TabbedListSearchPageStateCopyWithImpl(this._self, this._then);

  final _TabbedListSearchPageState _self;
  final $Res Function(_TabbedListSearchPageState) _then;

/// Create a copy of TabbedListSearchPageState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedTab = null,Object? selectedFilter = null,Object? query = null,Object? appliedFilter = null,Object? appliedQuery = null,}) {
  return _then(_TabbedListSearchPageState(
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
