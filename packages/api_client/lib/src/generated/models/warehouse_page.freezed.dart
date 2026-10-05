// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'warehouse_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WarehousePage {

 List<Warehouse> get items; bool get hasMore; String? get nextCursor;
/// Create a copy of WarehousePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WarehousePageCopyWith<WarehousePage> get copyWith => _$WarehousePageCopyWithImpl<WarehousePage>(this as WarehousePage, _$identity);

  /// Serializes this WarehousePage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WarehousePage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WarehousePage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WarehousePage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.hasMore,_this.nextCursor);
}

@override
String toString() {
  final _this = this as WarehousePage;
  return 'WarehousePage(items: ${_this.items}, hasMore: ${_this.hasMore}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $WarehousePageCopyWith<$Res>  {
  factory $WarehousePageCopyWith(WarehousePage value, $Res Function(WarehousePage) _then) = _$WarehousePageCopyWithImpl;
@useResult
$Res call({
 List<Warehouse> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class _$WarehousePageCopyWithImpl<$Res>
    implements $WarehousePageCopyWith<$Res> {
  _$WarehousePageCopyWithImpl(this._self, this._then);

  final WarehousePage _self;
  final $Res Function(WarehousePage) _then;

/// Create a copy of WarehousePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(WarehousePage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Warehouse>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WarehousePage].
extension WarehousePagePatterns on WarehousePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WarehousePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WarehousePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WarehousePage value)  $default,){
final _that = this;
switch (_that) {
case _WarehousePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WarehousePage value)?  $default,){
final _that = this;
switch (_that) {
case _WarehousePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Warehouse> items,  bool hasMore,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WarehousePage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Warehouse> items,  bool hasMore,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _WarehousePage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Warehouse> items,  bool hasMore,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _WarehousePage() when $default != null:
return $default(_that.items,_that.hasMore,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WarehousePage implements WarehousePage {
  const _WarehousePage({required  List<Warehouse> items, required this.hasMore, this.nextCursor}): _items = items;
  factory _WarehousePage.fromJson(Map<String, dynamic> json) => _$WarehousePageFromJson(json);

 final  List<Warehouse> _items;
@override List<Warehouse> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  bool hasMore;
@override final  String? nextCursor;

/// Create a copy of WarehousePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WarehousePageCopyWith<_WarehousePage> get copyWith => __$WarehousePageCopyWithImpl<_WarehousePage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WarehousePageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WarehousePage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),hasMore,nextCursor);
}

@override
String toString() {
    return 'WarehousePage(items: $items, hasMore: $hasMore, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$WarehousePageCopyWith<$Res> implements $WarehousePageCopyWith<$Res> {
  factory _$WarehousePageCopyWith(_WarehousePage value, $Res Function(_WarehousePage) _then) = __$WarehousePageCopyWithImpl;
@override @useResult
$Res call({
 List<Warehouse> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class __$WarehousePageCopyWithImpl<$Res>
    implements _$WarehousePageCopyWith<$Res> {
  __$WarehousePageCopyWithImpl(this._self, this._then);

  final _WarehousePage _self;
  final $Res Function(_WarehousePage) _then;

/// Create a copy of WarehousePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(_WarehousePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Warehouse>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
