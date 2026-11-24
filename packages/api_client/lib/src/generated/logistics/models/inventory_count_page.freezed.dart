// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_count_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryCountPage {


/// Create a copy of InventoryCountPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryCountPageCopyWith<InventoryCountPage> get copyWith => _$InventoryCountPageCopyWithImpl<InventoryCountPage>(this as InventoryCountPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryCountPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryCountPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextAfterId, _this.nextAfterId) || other.nextAfterId == _this.nextAfterId));
}


@override
int get hashCode {
  final _this = this as InventoryCountPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextAfterId);
}

@override
String toString() {
  final _this = this as InventoryCountPage;
  return 'InventoryCountPage(items: ${_this.items}, nextAfterId: ${_this.nextAfterId})';
}


}

/// @nodoc
abstract mixin class $InventoryCountPageCopyWith<$Res>  {
  factory $InventoryCountPageCopyWith(InventoryCountPage value, $Res Function(InventoryCountPage) _then) = _$InventoryCountPageCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<InventoryCount> items,@JsonKey(required: true, fromJson: InventoryCountPage._read_nextAfterId, toJson: InventoryCountPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class _$InventoryCountPageCopyWithImpl<$Res>
    implements $InventoryCountPageCopyWith<$Res> {
  _$InventoryCountPageCopyWithImpl(this._self, this._then);

  final InventoryCountPage _self;
  final $Res Function(InventoryCountPage) _then;

/// Create a copy of InventoryCountPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(InventoryCountPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<InventoryCount>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryCountPage].
extension InventoryCountPagePatterns on InventoryCountPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryCountPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryCountPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryCountPage value)  $default,){
final _that = this;
switch (_that) {
case _InventoryCountPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryCountPage value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryCountPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<InventoryCount> items, @JsonKey(required: true, fromJson: InventoryCountPage._read_nextAfterId, toJson: InventoryCountPage._write_nextAfterId)  int? nextAfterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryCountPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<InventoryCount> items, @JsonKey(required: true, fromJson: InventoryCountPage._read_nextAfterId, toJson: InventoryCountPage._write_nextAfterId)  int? nextAfterId)  $default,) {final _that = this;
switch (_that) {
case _InventoryCountPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  List<InventoryCount> items, @JsonKey(required: true, fromJson: InventoryCountPage._read_nextAfterId, toJson: InventoryCountPage._write_nextAfterId)  int? nextAfterId)?  $default,) {final _that = this;
switch (_that) {
case _InventoryCountPage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryCountPage extends InventoryCountPage {
  const _InventoryCountPage({@JsonKey(required: true, disallowNullValue: true) required  List<InventoryCount> items, @JsonKey(required: true, fromJson: InventoryCountPage._read_nextAfterId, toJson: InventoryCountPage._write_nextAfterId) required this.nextAfterId}): _items = items,super(items: items, nextAfterId: nextAfterId);
  

 final  List<InventoryCount> _items;
@override@JsonKey(required: true, disallowNullValue: true) List<InventoryCount> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(required: true, fromJson: InventoryCountPage._read_nextAfterId, toJson: InventoryCountPage._write_nextAfterId) final  int? nextAfterId;

/// Create a copy of InventoryCountPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryCountPageCopyWith<_InventoryCountPage> get copyWith => __$InventoryCountPageCopyWithImpl<_InventoryCountPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryCountPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextAfterId, nextAfterId) || other.nextAfterId == nextAfterId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextAfterId);
}

@override
String toString() {
    return 'InventoryCountPage(items: $items, nextAfterId: $nextAfterId)';
}


}

/// @nodoc
abstract mixin class _$InventoryCountPageCopyWith<$Res> implements $InventoryCountPageCopyWith<$Res> {
  factory _$InventoryCountPageCopyWith(_InventoryCountPage value, $Res Function(_InventoryCountPage) _then) = __$InventoryCountPageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<InventoryCount> items,@JsonKey(required: true, fromJson: InventoryCountPage._read_nextAfterId, toJson: InventoryCountPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class __$InventoryCountPageCopyWithImpl<$Res>
    implements _$InventoryCountPageCopyWith<$Res> {
  __$InventoryCountPageCopyWithImpl(this._self, this._then);

  final _InventoryCountPage _self;
  final $Res Function(_InventoryCountPage) _then;

/// Create a copy of InventoryCountPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(_InventoryCountPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<InventoryCount>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
