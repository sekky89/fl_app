// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step1_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Step1Item {

 String get itemId; String get version; String get title; TechnicalId get status; List<DisplayValue> get displayValues; String? get subtitle;
/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Step1ItemCopyWith<Step1Item> get copyWith => _$Step1ItemCopyWithImpl<Step1Item>(this as Step1Item, _$identity);

  /// Serializes this Step1Item to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Step1Item;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Step1Item&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.displayValues, _this.displayValues)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Step1Item;
  return Object.hash(runtimeType,_this.itemId,_this.version,_this.title,_this.status,const DeepCollectionEquality().hash(_this.displayValues),_this.subtitle);
}

@override
String toString() {
  final _this = this as Step1Item;
  return 'Step1Item(itemId: ${_this.itemId}, version: ${_this.version}, title: ${_this.title}, status: ${_this.status}, displayValues: ${_this.displayValues}, subtitle: ${_this.subtitle})';
}


}

/// @nodoc
abstract mixin class $Step1ItemCopyWith<$Res>  {
  factory $Step1ItemCopyWith(Step1Item value, $Res Function(Step1Item) _then) = _$Step1ItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String version, String title, TechnicalId status, List<DisplayValue> displayValues, String? subtitle
});




}
/// @nodoc
class _$Step1ItemCopyWithImpl<$Res>
    implements $Step1ItemCopyWith<$Res> {
  _$Step1ItemCopyWithImpl(this._self, this._then);

  final Step1Item _self;
  final $Res Function(Step1Item) _then;

/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? version = null,Object? title = null,Object? status = null,Object? displayValues = null,Object? subtitle = freezed,}) {
  return _then(Step1Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TechnicalId,displayValues: null == displayValues ? _self.displayValues : displayValues // ignore: cast_nullable_to_non_nullable
as List<DisplayValue>,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Step1Item].
extension Step1ItemPatterns on Step1Item {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Step1Item value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Step1Item value)  $default,){
final _that = this;
switch (_that) {
case _Step1Item():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Step1Item value)?  $default,){
final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String version,  String title,  TechnicalId status,  List<DisplayValue> displayValues,  String? subtitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
return $default(_that.itemId,_that.version,_that.title,_that.status,_that.displayValues,_that.subtitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String version,  String title,  TechnicalId status,  List<DisplayValue> displayValues,  String? subtitle)  $default,) {final _that = this;
switch (_that) {
case _Step1Item():
return $default(_that.itemId,_that.version,_that.title,_that.status,_that.displayValues,_that.subtitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String version,  String title,  TechnicalId status,  List<DisplayValue> displayValues,  String? subtitle)?  $default,) {final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
return $default(_that.itemId,_that.version,_that.title,_that.status,_that.displayValues,_that.subtitle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Step1Item implements Step1Item {
  const _Step1Item({required this.itemId, required this.version, required this.title, required this.status, required  List<DisplayValue> displayValues, this.subtitle}): _displayValues = displayValues;
  factory _Step1Item.fromJson(Map<String, dynamic> json) => _$Step1ItemFromJson(json);

@override final  String itemId;
@override final  String version;
@override final  String title;
@override final  TechnicalId status;
 final  List<DisplayValue> _displayValues;
@override List<DisplayValue> get displayValues {
  if (_displayValues is EqualUnmodifiableListView) return _displayValues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_displayValues);
}

@override final  String? subtitle;

/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Step1ItemCopyWith<_Step1Item> get copyWith => __$Step1ItemCopyWithImpl<_Step1Item>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$Step1ItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Step1Item&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.version, version) || other.version == version)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.displayValues, _displayValues)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,version,title,status,const DeepCollectionEquality().hash(_displayValues),subtitle);
}

@override
String toString() {
    return 'Step1Item(itemId: $itemId, version: $version, title: $title, status: $status, displayValues: $displayValues, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class _$Step1ItemCopyWith<$Res> implements $Step1ItemCopyWith<$Res> {
  factory _$Step1ItemCopyWith(_Step1Item value, $Res Function(_Step1Item) _then) = __$Step1ItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String version, String title, TechnicalId status, List<DisplayValue> displayValues, String? subtitle
});




}
/// @nodoc
class __$Step1ItemCopyWithImpl<$Res>
    implements _$Step1ItemCopyWith<$Res> {
  __$Step1ItemCopyWithImpl(this._self, this._then);

  final _Step1Item _self;
  final $Res Function(_Step1Item) _then;

/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? version = null,Object? title = null,Object? status = null,Object? displayValues = null,Object? subtitle = freezed,}) {
  return _then(_Step1Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TechnicalId,displayValues: null == displayValues ? _self._displayValues : displayValues // ignore: cast_nullable_to_non_nullable
as List<DisplayValue>,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
