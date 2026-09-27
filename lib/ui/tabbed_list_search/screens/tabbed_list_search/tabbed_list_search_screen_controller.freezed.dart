// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tabbed_list_search_screen_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TabbedListSearchScreenState {

 TabbedListSearchTab get selectedTab; TabbedListSearchFilter get selectedFilter; String get query; TabbedListSearchFilter get appliedFilter; String get appliedQuery;
/// Create a copy of TabbedListSearchScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TabbedListSearchScreenStateCopyWith<TabbedListSearchScreenState> get copyWith => _$TabbedListSearchScreenStateCopyWithImpl<TabbedListSearchScreenState>(this as TabbedListSearchScreenState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TabbedListSearchScreenState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TabbedListSearchScreenState&&(identical(other.selectedTab, _this.selectedTab) || other.selectedTab == _this.selectedTab)&&(identical(other.selectedFilter, _this.selectedFilter) || other.selectedFilter == _this.selectedFilter)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.appliedFilter, _this.appliedFilter) || other.appliedFilter == _this.appliedFilter)&&(identical(other.appliedQuery, _this.appliedQuery) || other.appliedQuery == _this.appliedQuery));
}


@override
int get hashCode {
  final _this = this as TabbedListSearchScreenState;
  return Object.hash(runtimeType,_this.selectedTab,_this.selectedFilter,_this.query,_this.appliedFilter,_this.appliedQuery);
}

@override
String toString() {
  final _this = this as TabbedListSearchScreenState;
  return 'TabbedListSearchScreenState(selectedTab: ${_this.selectedTab}, selectedFilter: ${_this.selectedFilter}, query: ${_this.query}, appliedFilter: ${_this.appliedFilter}, appliedQuery: ${_this.appliedQuery})';
}


}

/// @nodoc
abstract mixin class $TabbedListSearchScreenStateCopyWith<$Res>  {
  factory $TabbedListSearchScreenStateCopyWith(TabbedListSearchScreenState value, $Res Function(TabbedListSearchScreenState) _then) = _$TabbedListSearchScreenStateCopyWithImpl;
@useResult
$Res call({
 TabbedListSearchTab selectedTab, TabbedListSearchFilter selectedFilter, String query, TabbedListSearchFilter appliedFilter, String appliedQuery
});




}
/// @nodoc
class _$TabbedListSearchScreenStateCopyWithImpl<$Res>
    implements $TabbedListSearchScreenStateCopyWith<$Res> {
  _$TabbedListSearchScreenStateCopyWithImpl(this._self, this._then);

  final TabbedListSearchScreenState _self;
  final $Res Function(TabbedListSearchScreenState) _then;

/// Create a copy of TabbedListSearchScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedTab = null,Object? selectedFilter = null,Object? query = null,Object? appliedFilter = null,Object? appliedQuery = null,}) {
  return _then(TabbedListSearchScreenState(
selectedTab: null == selectedTab ? _self.selectedTab : selectedTab // ignore: cast_nullable_to_non_nullable
as TabbedListSearchTab,selectedFilter: null == selectedFilter ? _self.selectedFilter : selectedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,appliedFilter: null == appliedFilter ? _self.appliedFilter : appliedFilter // ignore: cast_nullable_to_non_nullable
as TabbedListSearchFilter,appliedQuery: null == appliedQuery ? _self.appliedQuery : appliedQuery // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TabbedListSearchScreenState].
extension TabbedListSearchScreenStatePatterns on TabbedListSearchScreenState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TabbedListSearchScreenState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TabbedListSearchScreenState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TabbedListSearchScreenState value)  $default,){
final _that = this;
switch (_that) {
case _TabbedListSearchScreenState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TabbedListSearchScreenState value)?  $default,){
final _that = this;
switch (_that) {
case _TabbedListSearchScreenState() when $default != null:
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
case _TabbedListSearchScreenState() when $default != null:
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
case _TabbedListSearchScreenState():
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
case _TabbedListSearchScreenState() when $default != null:
return $default(_that.selectedTab,_that.selectedFilter,_that.query,_that.appliedFilter,_that.appliedQuery);case _:
  return null;

}
}

}

/// @nodoc


class _TabbedListSearchScreenState implements TabbedListSearchScreenState {
  const _TabbedListSearchScreenState({this.selectedTab = TabbedListSearchTab.recent, this.selectedFilter = TabbedListSearchFilter.all, this.query = '', this.appliedFilter = TabbedListSearchFilter.all, this.appliedQuery = ''});
  

@override@JsonKey() final  TabbedListSearchTab selectedTab;
@override@JsonKey() final  TabbedListSearchFilter selectedFilter;
@override@JsonKey() final  String query;
@override@JsonKey() final  TabbedListSearchFilter appliedFilter;
@override@JsonKey() final  String appliedQuery;

/// Create a copy of TabbedListSearchScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabbedListSearchScreenStateCopyWith<_TabbedListSearchScreenState> get copyWith => __$TabbedListSearchScreenStateCopyWithImpl<_TabbedListSearchScreenState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabbedListSearchScreenState&&(identical(other.selectedTab, selectedTab) || other.selectedTab == selectedTab)&&(identical(other.selectedFilter, selectedFilter) || other.selectedFilter == selectedFilter)&&(identical(other.query, query) || other.query == query)&&(identical(other.appliedFilter, appliedFilter) || other.appliedFilter == appliedFilter)&&(identical(other.appliedQuery, appliedQuery) || other.appliedQuery == appliedQuery));
}


@override
int get hashCode {
    return Object.hash(runtimeType,selectedTab,selectedFilter,query,appliedFilter,appliedQuery);
}

@override
String toString() {
    return 'TabbedListSearchScreenState(selectedTab: $selectedTab, selectedFilter: $selectedFilter, query: $query, appliedFilter: $appliedFilter, appliedQuery: $appliedQuery)';
}


}

/// @nodoc
abstract mixin class _$TabbedListSearchScreenStateCopyWith<$Res> implements $TabbedListSearchScreenStateCopyWith<$Res> {
  factory _$TabbedListSearchScreenStateCopyWith(_TabbedListSearchScreenState value, $Res Function(_TabbedListSearchScreenState) _then) = __$TabbedListSearchScreenStateCopyWithImpl;
@override @useResult
$Res call({
 TabbedListSearchTab selectedTab, TabbedListSearchFilter selectedFilter, String query, TabbedListSearchFilter appliedFilter, String appliedQuery
});




}
/// @nodoc
class __$TabbedListSearchScreenStateCopyWithImpl<$Res>
    implements _$TabbedListSearchScreenStateCopyWith<$Res> {
  __$TabbedListSearchScreenStateCopyWithImpl(this._self, this._then);

  final _TabbedListSearchScreenState _self;
  final $Res Function(_TabbedListSearchScreenState) _then;

/// Create a copy of TabbedListSearchScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedTab = null,Object? selectedFilter = null,Object? query = null,Object? appliedFilter = null,Object? appliedQuery = null,}) {
  return _then(_TabbedListSearchScreenState(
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
