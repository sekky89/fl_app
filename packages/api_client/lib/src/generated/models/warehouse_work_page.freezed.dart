// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'warehouse_work_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WarehouseWorkPage {

 List<WarehouseWork> get items; bool get hasMore; String? get nextCursor;
/// Create a copy of WarehouseWorkPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WarehouseWorkPageCopyWith<WarehouseWorkPage> get copyWith => _$WarehouseWorkPageCopyWithImpl<WarehouseWorkPage>(this as WarehouseWorkPage, _$identity);

  /// Serializes this WarehouseWorkPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WarehouseWorkPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WarehouseWorkPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WarehouseWorkPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.hasMore,_this.nextCursor);
}

@override
String toString() {
  final _this = this as WarehouseWorkPage;
  return 'WarehouseWorkPage(items: ${_this.items}, hasMore: ${_this.hasMore}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $WarehouseWorkPageCopyWith<$Res>  {
  factory $WarehouseWorkPageCopyWith(WarehouseWorkPage value, $Res Function(WarehouseWorkPage) _then) = _$WarehouseWorkPageCopyWithImpl;
@useResult
$Res call({
 List<WarehouseWork> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class _$WarehouseWorkPageCopyWithImpl<$Res>
    implements $WarehouseWorkPageCopyWith<$Res> {
  _$WarehouseWorkPageCopyWithImpl(this._self, this._then);

  final WarehouseWorkPage _self;
  final $Res Function(WarehouseWorkPage) _then;

/// Create a copy of WarehouseWorkPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(WarehouseWorkPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WarehouseWork>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WarehouseWorkPage].
extension WarehouseWorkPagePatterns on WarehouseWorkPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WarehouseWorkPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WarehouseWorkPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WarehouseWorkPage value)  $default,){
final _that = this;
switch (_that) {
case _WarehouseWorkPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WarehouseWorkPage value)?  $default,){
final _that = this;
switch (_that) {
case _WarehouseWorkPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WarehouseWork> items,  bool hasMore,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WarehouseWorkPage() when $default != null:
return $default(_that.items,_that.hasMore,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WarehouseWork> items,  bool hasMore,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _WarehouseWorkPage():
return $default(_that.items,_that.hasMore,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WarehouseWork> items,  bool hasMore,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _WarehouseWorkPage() when $default != null:
return $default(_that.items,_that.hasMore,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WarehouseWorkPage implements WarehouseWorkPage {
  const _WarehouseWorkPage({required  List<WarehouseWork> items, required this.hasMore, this.nextCursor}): _items = items;
  factory _WarehouseWorkPage.fromJson(Map<String, dynamic> json) => _$WarehouseWorkPageFromJson(json);

 final  List<WarehouseWork> _items;
@override List<WarehouseWork> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  bool hasMore;
@override final  String? nextCursor;

/// Create a copy of WarehouseWorkPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WarehouseWorkPageCopyWith<_WarehouseWorkPage> get copyWith => __$WarehouseWorkPageCopyWithImpl<_WarehouseWorkPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WarehouseWorkPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WarehouseWorkPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),hasMore,nextCursor);
}

@override
String toString() {
    return 'WarehouseWorkPage(items: $items, hasMore: $hasMore, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$WarehouseWorkPageCopyWith<$Res> implements $WarehouseWorkPageCopyWith<$Res> {
  factory _$WarehouseWorkPageCopyWith(_WarehouseWorkPage value, $Res Function(_WarehouseWorkPage) _then) = __$WarehouseWorkPageCopyWithImpl;
@override @useResult
$Res call({
 List<WarehouseWork> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class __$WarehouseWorkPageCopyWithImpl<$Res>
    implements _$WarehouseWorkPageCopyWith<$Res> {
  __$WarehouseWorkPageCopyWithImpl(this._self, this._then);

  final _WarehouseWorkPage _self;
  final $Res Function(_WarehouseWorkPage) _then;

/// Create a copy of WarehouseWorkPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(_WarehouseWorkPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WarehouseWork>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
