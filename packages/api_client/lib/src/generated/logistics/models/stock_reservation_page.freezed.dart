// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_reservation_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockReservationPage {


/// Create a copy of StockReservationPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockReservationPageCopyWith<StockReservationPage> get copyWith => _$StockReservationPageCopyWithImpl<StockReservationPage>(this as StockReservationPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockReservationPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockReservationPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextAfterId, _this.nextAfterId) || other.nextAfterId == _this.nextAfterId));
}


@override
int get hashCode {
  final _this = this as StockReservationPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextAfterId);
}

@override
String toString() {
  final _this = this as StockReservationPage;
  return 'StockReservationPage(items: ${_this.items}, nextAfterId: ${_this.nextAfterId})';
}


}

/// @nodoc
abstract mixin class $StockReservationPageCopyWith<$Res>  {
  factory $StockReservationPageCopyWith(StockReservationPage value, $Res Function(StockReservationPage) _then) = _$StockReservationPageCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<StockReservation> items,@JsonKey(required: true, fromJson: StockReservationPage._read_nextAfterId, toJson: StockReservationPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class _$StockReservationPageCopyWithImpl<$Res>
    implements $StockReservationPageCopyWith<$Res> {
  _$StockReservationPageCopyWithImpl(this._self, this._then);

  final StockReservationPage _self;
  final $Res Function(StockReservationPage) _then;

/// Create a copy of StockReservationPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(StockReservationPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StockReservation>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockReservationPage].
extension StockReservationPagePatterns on StockReservationPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockReservationPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockReservationPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockReservationPage value)  $default,){
final _that = this;
switch (_that) {
case _StockReservationPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockReservationPage value)?  $default,){
final _that = this;
switch (_that) {
case _StockReservationPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<StockReservation> items, @JsonKey(required: true, fromJson: StockReservationPage._read_nextAfterId, toJson: StockReservationPage._write_nextAfterId)  int? nextAfterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockReservationPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<StockReservation> items, @JsonKey(required: true, fromJson: StockReservationPage._read_nextAfterId, toJson: StockReservationPage._write_nextAfterId)  int? nextAfterId)  $default,) {final _that = this;
switch (_that) {
case _StockReservationPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  List<StockReservation> items, @JsonKey(required: true, fromJson: StockReservationPage._read_nextAfterId, toJson: StockReservationPage._write_nextAfterId)  int? nextAfterId)?  $default,) {final _that = this;
switch (_that) {
case _StockReservationPage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
  return null;

}
}

}

/// @nodoc


class _StockReservationPage extends StockReservationPage {
  const _StockReservationPage({@JsonKey(required: true, disallowNullValue: true) required  List<StockReservation> items, @JsonKey(required: true, fromJson: StockReservationPage._read_nextAfterId, toJson: StockReservationPage._write_nextAfterId) required this.nextAfterId}): _items = items,super(items: items, nextAfterId: nextAfterId);
  

 final  List<StockReservation> _items;
@override@JsonKey(required: true, disallowNullValue: true) List<StockReservation> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(required: true, fromJson: StockReservationPage._read_nextAfterId, toJson: StockReservationPage._write_nextAfterId) final  int? nextAfterId;

/// Create a copy of StockReservationPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockReservationPageCopyWith<_StockReservationPage> get copyWith => __$StockReservationPageCopyWithImpl<_StockReservationPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockReservationPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextAfterId, nextAfterId) || other.nextAfterId == nextAfterId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextAfterId);
}

@override
String toString() {
    return 'StockReservationPage(items: $items, nextAfterId: $nextAfterId)';
}


}

/// @nodoc
abstract mixin class _$StockReservationPageCopyWith<$Res> implements $StockReservationPageCopyWith<$Res> {
  factory _$StockReservationPageCopyWith(_StockReservationPage value, $Res Function(_StockReservationPage) _then) = __$StockReservationPageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<StockReservation> items,@JsonKey(required: true, fromJson: StockReservationPage._read_nextAfterId, toJson: StockReservationPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class __$StockReservationPageCopyWithImpl<$Res>
    implements _$StockReservationPageCopyWith<$Res> {
  __$StockReservationPageCopyWithImpl(this._self, this._then);

  final _StockReservationPage _self;
  final $Res Function(_StockReservationPage) _then;

/// Create a copy of StockReservationPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(_StockReservationPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StockReservation>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
