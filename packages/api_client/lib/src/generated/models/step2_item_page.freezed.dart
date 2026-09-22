// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step2_item_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Step2ItemPage {

 ItemReference get step1Item; List<Step2Item> get items; bool get hasMore; String? get nextCursor;
/// Create a copy of Step2ItemPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Step2ItemPageCopyWith<Step2ItemPage> get copyWith => _$Step2ItemPageCopyWithImpl<Step2ItemPage>(this as Step2ItemPage, _$identity);

  /// Serializes this Step2ItemPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Step2ItemPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Step2ItemPage&&(identical(other.step1Item, _this.step1Item) || other.step1Item == _this.step1Item)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.nextCursor, _this.nextCursor) || other.nextCursor == _this.nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Step2ItemPage;
  return Object.hash(runtimeType,_this.step1Item,const DeepCollectionEquality().hash(_this.items),_this.hasMore,_this.nextCursor);
}

@override
String toString() {
  final _this = this as Step2ItemPage;
  return 'Step2ItemPage(step1Item: ${_this.step1Item}, items: ${_this.items}, hasMore: ${_this.hasMore}, nextCursor: ${_this.nextCursor})';
}


}

/// @nodoc
abstract mixin class $Step2ItemPageCopyWith<$Res>  {
  factory $Step2ItemPageCopyWith(Step2ItemPage value, $Res Function(Step2ItemPage) _then) = _$Step2ItemPageCopyWithImpl;
@useResult
$Res call({
 ItemReference step1Item, List<Step2Item> items, bool hasMore, String? nextCursor
});


$ItemReferenceCopyWith<$Res> get step1Item;

}
/// @nodoc
class _$Step2ItemPageCopyWithImpl<$Res>
    implements $Step2ItemPageCopyWith<$Res> {
  _$Step2ItemPageCopyWithImpl(this._self, this._then);

  final Step2ItemPage _self;
  final $Res Function(Step2ItemPage) _then;

/// Create a copy of Step2ItemPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step1Item = null,Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(Step2ItemPage(
step1Item: null == step1Item ? _self.step1Item : step1Item // ignore: cast_nullable_to_non_nullable
as ItemReference,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Step2Item>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Step2ItemPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemReferenceCopyWith<$Res> get step1Item {
  
  return $ItemReferenceCopyWith<$Res>(_self.step1Item, (value) {
    return _then(_self.copyWith(step1Item: value));
  });
}
}


/// Adds pattern-matching-related methods to [Step2ItemPage].
extension Step2ItemPagePatterns on Step2ItemPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Step2ItemPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Step2ItemPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Step2ItemPage value)  $default,){
final _that = this;
switch (_that) {
case _Step2ItemPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Step2ItemPage value)?  $default,){
final _that = this;
switch (_that) {
case _Step2ItemPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ItemReference step1Item,  List<Step2Item> items,  bool hasMore,  String? nextCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Step2ItemPage() when $default != null:
return $default(_that.step1Item,_that.items,_that.hasMore,_that.nextCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ItemReference step1Item,  List<Step2Item> items,  bool hasMore,  String? nextCursor)  $default,) {final _that = this;
switch (_that) {
case _Step2ItemPage():
return $default(_that.step1Item,_that.items,_that.hasMore,_that.nextCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ItemReference step1Item,  List<Step2Item> items,  bool hasMore,  String? nextCursor)?  $default,) {final _that = this;
switch (_that) {
case _Step2ItemPage() when $default != null:
return $default(_that.step1Item,_that.items,_that.hasMore,_that.nextCursor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Step2ItemPage implements Step2ItemPage {
  const _Step2ItemPage({required this.step1Item, required  List<Step2Item> items, required this.hasMore, this.nextCursor}): _items = items;
  factory _Step2ItemPage.fromJson(Map<String, dynamic> json) => _$Step2ItemPageFromJson(json);

@override final  ItemReference step1Item;
 final  List<Step2Item> _items;
@override List<Step2Item> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  bool hasMore;
@override final  String? nextCursor;

/// Create a copy of Step2ItemPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Step2ItemPageCopyWith<_Step2ItemPage> get copyWith => __$Step2ItemPageCopyWithImpl<_Step2ItemPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$Step2ItemPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Step2ItemPage&&(identical(other.step1Item, step1Item) || other.step1Item == step1Item)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,step1Item,const DeepCollectionEquality().hash(_items),hasMore,nextCursor);
}

@override
String toString() {
    return 'Step2ItemPage(step1Item: $step1Item, items: $items, hasMore: $hasMore, nextCursor: $nextCursor)';
}


}

/// @nodoc
abstract mixin class _$Step2ItemPageCopyWith<$Res> implements $Step2ItemPageCopyWith<$Res> {
  factory _$Step2ItemPageCopyWith(_Step2ItemPage value, $Res Function(_Step2ItemPage) _then) = __$Step2ItemPageCopyWithImpl;
@override @useResult
$Res call({
 ItemReference step1Item, List<Step2Item> items, bool hasMore, String? nextCursor
});


@override $ItemReferenceCopyWith<$Res> get step1Item;

}
/// @nodoc
class __$Step2ItemPageCopyWithImpl<$Res>
    implements _$Step2ItemPageCopyWith<$Res> {
  __$Step2ItemPageCopyWithImpl(this._self, this._then);

  final _Step2ItemPage _self;
  final $Res Function(_Step2ItemPage) _then;

/// Create a copy of Step2ItemPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step1Item = null,Object? items = null,Object? hasMore = null,Object? nextCursor = freezed,}) {
  return _then(_Step2ItemPage(
step1Item: null == step1Item ? _self.step1Item : step1Item // ignore: cast_nullable_to_non_nullable
as ItemReference,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Step2Item>,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,nextCursor: freezed == nextCursor ? _self.nextCursor : nextCursor // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Step2ItemPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemReferenceCopyWith<$Res> get step1Item {
  
  return $ItemReferenceCopyWith<$Res>(_self.step1Item, (value) {
    return _then(_self.copyWith(step1Item: value));
  });
}
}

// dart format on
