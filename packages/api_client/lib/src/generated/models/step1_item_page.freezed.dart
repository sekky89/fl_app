// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step1_item_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Step1ItemPage {

 List<Step1Item> get items; bool get hasMore; String? get nextCursor;
/// Create a copy of Step1ItemPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Step1ItemPageCopyWith<Step1ItemPage> get copyWith => _$Step1ItemPageCopyWithImpl<Step1ItemPage>(this as Step1ItemPage, _$identity);

  /// Serializes this Step1ItemPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Step1ItemPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Step1ItemPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Step1ItemPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.hasMore,_this.nextCursor);
}

@override
String toString() {
  final _this = this as Step1ItemPage;
  return 'Step1ItemPage(items: ${_this.items}, hasMore: ${_this.hasMore}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $Step1ItemPageCopyWith<$Res>  {
  factory $Step1ItemPageCopyWith(Step1ItemPage value, $Res Function(Step1ItemPage) _then) = _$Step1ItemPageCopyWithImpl;
@useResult
$Res call({
 List<Step1Item> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class _$Step1ItemPageCopyWithImpl<$Res>
    implements $Step1ItemPageCopyWith<$Res> {
  _$Step1ItemPageCopyWithImpl(this._self, this._then);

  final Step1ItemPage _self;
  final $Res Function(Step1ItemPage) _then;

/// Create a copy of Step1ItemPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(Step1ItemPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Step1Item>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Step1ItemPage].
extension Step1ItemPagePatterns on Step1ItemPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Step1ItemPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Step1ItemPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Step1ItemPage value)  $default,){
final _that = this;
switch (_that) {
case _Step1ItemPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Step1ItemPage value)?  $default,){
final _that = this;
switch (_that) {
case _Step1ItemPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Step1Item> items,  bool hasMore,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Step1ItemPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Step1Item> items,  bool hasMore,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _Step1ItemPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Step1Item> items,  bool hasMore,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _Step1ItemPage() when $default != null:
return $default(_that.items,_that.hasMore,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Step1ItemPage implements Step1ItemPage {
  const _Step1ItemPage({required  List<Step1Item> items, required this.hasMore, this.nextCursor}): _items = items;
  factory _Step1ItemPage.fromJson(Map<String, dynamic> json) => _$Step1ItemPageFromJson(json);

 final  List<Step1Item> _items;
@override List<Step1Item> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  bool hasMore;
@override final  String? nextCursor;

/// Create a copy of Step1ItemPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Step1ItemPageCopyWith<_Step1ItemPage> get copyWith => __$Step1ItemPageCopyWithImpl<_Step1ItemPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$Step1ItemPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Step1ItemPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),hasMore,nextCursor);
}

@override
String toString() {
    return 'Step1ItemPage(items: $items, hasMore: $hasMore, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$Step1ItemPageCopyWith<$Res> implements $Step1ItemPageCopyWith<$Res> {
  factory _$Step1ItemPageCopyWith(_Step1ItemPage value, $Res Function(_Step1ItemPage) _then) = __$Step1ItemPageCopyWithImpl;
@override @useResult
$Res call({
 List<Step1Item> items, bool hasMore, String? nextCursor
});




}
/// @nodoc
class __$Step1ItemPageCopyWithImpl<$Res>
    implements _$Step1ItemPageCopyWith<$Res> {
  __$Step1ItemPageCopyWithImpl(this._self, this._then);

  final _Step1ItemPage _self;
  final $Res Function(_Step1ItemPage) _then;

/// Create a copy of Step1ItemPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(_Step1ItemPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Step1Item>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
