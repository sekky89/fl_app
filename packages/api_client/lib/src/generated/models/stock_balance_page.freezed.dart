// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_balance_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockBalancePage {

 List<StockBalance> get items; int? get nextAfterId;
/// Create a copy of StockBalancePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockBalancePageCopyWith<StockBalancePage> get copyWith => _$StockBalancePageCopyWithImpl<StockBalancePage>(this as StockBalancePage, _$identity);

  /// Serializes this StockBalancePage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StockBalancePage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockBalancePage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextAfterId, _this.nextAfterId) || other.nextAfterId == _this.nextAfterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StockBalancePage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextAfterId);
}

@override
String toString() {
  final _this = this as StockBalancePage;
  return 'StockBalancePage(items: ${_this.items}, nextAfterId: ${_this.nextAfterId})';
}


}

/// @nodoc
abstract mixin class $StockBalancePageCopyWith<$Res>  {
  factory $StockBalancePageCopyWith(StockBalancePage value, $Res Function(StockBalancePage) _then) = _$StockBalancePageCopyWithImpl;
@useResult
$Res call({
 List<StockBalance> items, int? nextAfterId
});




}
/// @nodoc
class _$StockBalancePageCopyWithImpl<$Res>
    implements $StockBalancePageCopyWith<$Res> {
  _$StockBalancePageCopyWithImpl(this._self, this._then);

  final StockBalancePage _self;
  final $Res Function(StockBalancePage) _then;

/// Create a copy of StockBalancePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(StockBalancePage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StockBalance>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockBalancePage].
extension StockBalancePagePatterns on StockBalancePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockBalancePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockBalancePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockBalancePage value)  $default,){
final _that = this;
switch (_that) {
case _StockBalancePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockBalancePage value)?  $default,){
final _that = this;
switch (_that) {
case _StockBalancePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<StockBalance> items,  int? nextAfterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockBalancePage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<StockBalance> items,  int? nextAfterId)  $default,) {final _that = this;
switch (_that) {
case _StockBalancePage():
return $default(_that.items,_that.nextAfterId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<StockBalance> items,  int? nextAfterId)?  $default,) {final _that = this;
switch (_that) {
case _StockBalancePage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockBalancePage implements StockBalancePage {
  const _StockBalancePage({required  List<StockBalance> items, required this.nextAfterId}): _items = items;
  factory _StockBalancePage.fromJson(Map<String, dynamic> json) => _$StockBalancePageFromJson(json);

 final  List<StockBalance> _items;
@override List<StockBalance> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int? nextAfterId;

/// Create a copy of StockBalancePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockBalancePageCopyWith<_StockBalancePage> get copyWith => __$StockBalancePageCopyWithImpl<_StockBalancePage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockBalancePageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockBalancePage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextAfterId, nextAfterId) || other.nextAfterId == nextAfterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextAfterId);
}

@override
String toString() {
    return 'StockBalancePage(items: $items, nextAfterId: $nextAfterId)';
}


}

/// @nodoc
abstract mixin class _$StockBalancePageCopyWith<$Res> implements $StockBalancePageCopyWith<$Res> {
  factory _$StockBalancePageCopyWith(_StockBalancePage value, $Res Function(_StockBalancePage) _then) = __$StockBalancePageCopyWithImpl;
@override @useResult
$Res call({
 List<StockBalance> items, int? nextAfterId
});




}
/// @nodoc
class __$StockBalancePageCopyWithImpl<$Res>
    implements _$StockBalancePageCopyWith<$Res> {
  __$StockBalancePageCopyWithImpl(this._self, this._then);

  final _StockBalancePage _self;
  final $Res Function(_StockBalancePage) _then;

/// Create a copy of StockBalancePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(_StockBalancePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StockBalance>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
