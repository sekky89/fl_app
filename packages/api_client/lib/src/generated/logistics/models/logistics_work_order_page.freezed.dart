// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_work_order_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsWorkOrderPage {


/// Create a copy of LogisticsWorkOrderPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkOrderPageCopyWith<LogisticsWorkOrderPage> get copyWith => _$LogisticsWorkOrderPageCopyWithImpl<LogisticsWorkOrderPage>(this as LogisticsWorkOrderPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkOrderPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkOrderPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextAfterId, _this.nextAfterId) || other.nextAfterId == _this.nextAfterId));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkOrderPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextAfterId);
}

@override
String toString() {
  final _this = this as LogisticsWorkOrderPage;
  return 'LogisticsWorkOrderPage(items: ${_this.items}, nextAfterId: ${_this.nextAfterId})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkOrderPageCopyWith<$Res>  {
  factory $LogisticsWorkOrderPageCopyWith(LogisticsWorkOrderPage value, $Res Function(LogisticsWorkOrderPage) _then) = _$LogisticsWorkOrderPageCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<LogisticsWorkOrder> items,@JsonKey(required: true, fromJson: LogisticsWorkOrderPage._read_nextAfterId, toJson: LogisticsWorkOrderPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class _$LogisticsWorkOrderPageCopyWithImpl<$Res>
    implements $LogisticsWorkOrderPageCopyWith<$Res> {
  _$LogisticsWorkOrderPageCopyWithImpl(this._self, this._then);

  final LogisticsWorkOrderPage _self;
  final $Res Function(LogisticsWorkOrderPage) _then;

/// Create a copy of LogisticsWorkOrderPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(LogisticsWorkOrderPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkOrder>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsWorkOrderPage].
extension LogisticsWorkOrderPagePatterns on LogisticsWorkOrderPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsWorkOrderPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsWorkOrderPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsWorkOrderPage value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkOrderPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsWorkOrderPage value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkOrderPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsWorkOrder> items, @JsonKey(required: true, fromJson: LogisticsWorkOrderPage._read_nextAfterId, toJson: LogisticsWorkOrderPage._write_nextAfterId)  int? nextAfterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkOrderPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsWorkOrder> items, @JsonKey(required: true, fromJson: LogisticsWorkOrderPage._read_nextAfterId, toJson: LogisticsWorkOrderPage._write_nextAfterId)  int? nextAfterId)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkOrderPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsWorkOrder> items, @JsonKey(required: true, fromJson: LogisticsWorkOrderPage._read_nextAfterId, toJson: LogisticsWorkOrderPage._write_nextAfterId)  int? nextAfterId)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkOrderPage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkOrderPage extends LogisticsWorkOrderPage {
  const _LogisticsWorkOrderPage({@JsonKey(required: true, disallowNullValue: true) required  List<LogisticsWorkOrder> items, @JsonKey(required: true, fromJson: LogisticsWorkOrderPage._read_nextAfterId, toJson: LogisticsWorkOrderPage._write_nextAfterId) required this.nextAfterId}): _items = items,super(items: items, nextAfterId: nextAfterId);
  

 final  List<LogisticsWorkOrder> _items;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsWorkOrder> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(required: true, fromJson: LogisticsWorkOrderPage._read_nextAfterId, toJson: LogisticsWorkOrderPage._write_nextAfterId) final  int? nextAfterId;

/// Create a copy of LogisticsWorkOrderPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsWorkOrderPageCopyWith<_LogisticsWorkOrderPage> get copyWith => __$LogisticsWorkOrderPageCopyWithImpl<_LogisticsWorkOrderPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkOrderPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextAfterId, nextAfterId) || other.nextAfterId == nextAfterId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextAfterId);
}

@override
String toString() {
    return 'LogisticsWorkOrderPage(items: $items, nextAfterId: $nextAfterId)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkOrderPageCopyWith<$Res> implements $LogisticsWorkOrderPageCopyWith<$Res> {
  factory _$LogisticsWorkOrderPageCopyWith(_LogisticsWorkOrderPage value, $Res Function(_LogisticsWorkOrderPage) _then) = __$LogisticsWorkOrderPageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<LogisticsWorkOrder> items,@JsonKey(required: true, fromJson: LogisticsWorkOrderPage._read_nextAfterId, toJson: LogisticsWorkOrderPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class __$LogisticsWorkOrderPageCopyWithImpl<$Res>
    implements _$LogisticsWorkOrderPageCopyWith<$Res> {
  __$LogisticsWorkOrderPageCopyWithImpl(this._self, this._then);

  final _LogisticsWorkOrderPage _self;
  final $Res Function(_LogisticsWorkOrderPage) _then;

/// Create a copy of LogisticsWorkOrderPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(_LogisticsWorkOrderPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkOrder>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
