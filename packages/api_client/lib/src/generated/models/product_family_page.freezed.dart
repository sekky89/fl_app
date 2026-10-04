// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_family_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductFamilyPage {

 List<ProductFamily> get items; bool get hasMore; String? get nextCursor;
/// Create a copy of ProductFamilyPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductFamilyPageCopyWith<ProductFamilyPage> get copyWith => _$ProductFamilyPageCopyWithImpl<ProductFamilyPage>(this as ProductFamilyPage, _$identity);

  /// Serializes this ProductFamilyPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProductFamilyPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductFamilyPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProductFamilyPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.hasMore,_this.nextCursor);
}

@override
String toString() {
  final _this = this as ProductFamilyPage;
  return 'ProductFamilyPage(items: ${_this.items}, hasMore: ${_this.hasMore}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $ProductFamilyPageCopyWith<$Res>  {
  factory $ProductFamilyPageCopyWith(ProductFamilyPage value, $Res Function(ProductFamilyPage) _then) = _$ProductFamilyPageCopyWithImpl;
@useResult
$Res call({
 List<ProductFamily> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class _$ProductFamilyPageCopyWithImpl<$Res>
    implements $ProductFamilyPageCopyWith<$Res> {
  _$ProductFamilyPageCopyWithImpl(this._self, this._then);

  final ProductFamilyPage _self;
  final $Res Function(ProductFamilyPage) _then;

/// Create a copy of ProductFamilyPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(ProductFamilyPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ProductFamily>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductFamilyPage].
extension ProductFamilyPagePatterns on ProductFamilyPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductFamilyPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductFamilyPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductFamilyPage value)  $default,){
final _that = this;
switch (_that) {
case _ProductFamilyPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductFamilyPage value)?  $default,){
final _that = this;
switch (_that) {
case _ProductFamilyPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductFamily> items,  bool hasMore,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductFamilyPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductFamily> items,  bool hasMore,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _ProductFamilyPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductFamily> items,  bool hasMore,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _ProductFamilyPage() when $default != null:
return $default(_that.items,_that.hasMore,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductFamilyPage implements ProductFamilyPage {
  const _ProductFamilyPage({required  List<ProductFamily> items, required this.hasMore, this.nextCursor}): _items = items;
  factory _ProductFamilyPage.fromJson(Map<String, dynamic> json) => _$ProductFamilyPageFromJson(json);

 final  List<ProductFamily> _items;
@override List<ProductFamily> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  bool hasMore;
@override final  String? nextCursor;

/// Create a copy of ProductFamilyPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductFamilyPageCopyWith<_ProductFamilyPage> get copyWith => __$ProductFamilyPageCopyWithImpl<_ProductFamilyPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductFamilyPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductFamilyPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),hasMore,nextCursor);
}

@override
String toString() {
    return 'ProductFamilyPage(items: $items, hasMore: $hasMore, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$ProductFamilyPageCopyWith<$Res> implements $ProductFamilyPageCopyWith<$Res> {
  factory _$ProductFamilyPageCopyWith(_ProductFamilyPage value, $Res Function(_ProductFamilyPage) _then) = __$ProductFamilyPageCopyWithImpl;
@override @useResult
$Res call({
 List<ProductFamily> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class __$ProductFamilyPageCopyWithImpl<$Res>
    implements _$ProductFamilyPageCopyWith<$Res> {
  __$ProductFamilyPageCopyWithImpl(this._self, this._then);

  final _ProductFamilyPage _self;
  final $Res Function(_ProductFamilyPage) _then;

/// Create a copy of ProductFamilyPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(_ProductFamilyPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ProductFamily>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
