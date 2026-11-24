// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_import_setting_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvImportSettingPage {


/// Create a copy of CsvImportSettingPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportSettingPageCopyWith<CsvImportSettingPage> get copyWith => _$CsvImportSettingPageCopyWithImpl<CsvImportSettingPage>(this as CsvImportSettingPage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvImportSettingPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportSettingPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextAfterId, _this.nextAfterId) || other.nextAfterId == _this.nextAfterId));
}


@override
int get hashCode {
  final _this = this as CsvImportSettingPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextAfterId);
}

@override
String toString() {
  final _this = this as CsvImportSettingPage;
  return 'CsvImportSettingPage(items: ${_this.items}, nextAfterId: ${_this.nextAfterId})';
}


}

/// @nodoc
abstract mixin class $CsvImportSettingPageCopyWith<$Res>  {
  factory $CsvImportSettingPageCopyWith(CsvImportSettingPage value, $Res Function(CsvImportSettingPage) _then) = _$CsvImportSettingPageCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<CsvImportSettingSummary> items,@JsonKey(required: true, fromJson: CsvImportSettingPage._read_nextAfterId, toJson: CsvImportSettingPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class _$CsvImportSettingPageCopyWithImpl<$Res>
    implements $CsvImportSettingPageCopyWith<$Res> {
  _$CsvImportSettingPageCopyWithImpl(this._self, this._then);

  final CsvImportSettingPage _self;
  final $Res Function(CsvImportSettingPage) _then;

/// Create a copy of CsvImportSettingPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(CsvImportSettingPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CsvImportSettingSummary>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvImportSettingPage].
extension CsvImportSettingPagePatterns on CsvImportSettingPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvImportSettingPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvImportSettingPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvImportSettingPage value)  $default,){
final _that = this;
switch (_that) {
case _CsvImportSettingPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvImportSettingPage value)?  $default,){
final _that = this;
switch (_that) {
case _CsvImportSettingPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<CsvImportSettingSummary> items, @JsonKey(required: true, fromJson: CsvImportSettingPage._read_nextAfterId, toJson: CsvImportSettingPage._write_nextAfterId)  int? nextAfterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvImportSettingPage() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<CsvImportSettingSummary> items, @JsonKey(required: true, fromJson: CsvImportSettingPage._read_nextAfterId, toJson: CsvImportSettingPage._write_nextAfterId)  int? nextAfterId)  $default,) {final _that = this;
switch (_that) {
case _CsvImportSettingPage():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  List<CsvImportSettingSummary> items, @JsonKey(required: true, fromJson: CsvImportSettingPage._read_nextAfterId, toJson: CsvImportSettingPage._write_nextAfterId)  int? nextAfterId)?  $default,) {final _that = this;
switch (_that) {
case _CsvImportSettingPage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
  return null;

}
}

}

/// @nodoc


class _CsvImportSettingPage extends CsvImportSettingPage {
  const _CsvImportSettingPage({@JsonKey(required: true, disallowNullValue: true) required  List<CsvImportSettingSummary> items, @JsonKey(required: true, fromJson: CsvImportSettingPage._read_nextAfterId, toJson: CsvImportSettingPage._write_nextAfterId) required this.nextAfterId}): _items = items,super(items: items, nextAfterId: nextAfterId);
  

 final  List<CsvImportSettingSummary> _items;
@override@JsonKey(required: true, disallowNullValue: true) List<CsvImportSettingSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(required: true, fromJson: CsvImportSettingPage._read_nextAfterId, toJson: CsvImportSettingPage._write_nextAfterId) final  int? nextAfterId;

/// Create a copy of CsvImportSettingPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvImportSettingPageCopyWith<_CsvImportSettingPage> get copyWith => __$CsvImportSettingPageCopyWithImpl<_CsvImportSettingPage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvImportSettingPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextAfterId, nextAfterId) || other.nextAfterId == nextAfterId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextAfterId);
}

@override
String toString() {
    return 'CsvImportSettingPage(items: $items, nextAfterId: $nextAfterId)';
}


}

/// @nodoc
abstract mixin class _$CsvImportSettingPageCopyWith<$Res> implements $CsvImportSettingPageCopyWith<$Res> {
  factory _$CsvImportSettingPageCopyWith(_CsvImportSettingPage value, $Res Function(_CsvImportSettingPage) _then) = __$CsvImportSettingPageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<CsvImportSettingSummary> items,@JsonKey(required: true, fromJson: CsvImportSettingPage._read_nextAfterId, toJson: CsvImportSettingPage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class __$CsvImportSettingPageCopyWithImpl<$Res>
    implements _$CsvImportSettingPageCopyWith<$Res> {
  __$CsvImportSettingPageCopyWithImpl(this._self, this._then);

  final _CsvImportSettingPage _self;
  final $Res Function(_CsvImportSettingPage) _then;

/// Create a copy of CsvImportSettingPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(_CsvImportSettingPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CsvImportSettingSummary>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
