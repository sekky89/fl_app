// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step2_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Step2Item {

 String get itemId; String get version; String get title; TechnicalId get status; List<DisplayValue> get displayValues; List<TechnicalId> get availableActionIds; String? get subtitle;
/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Step2ItemCopyWith<Step2Item> get copyWith => _$Step2ItemCopyWithImpl<Step2Item>(this as Step2Item, _$identity);

  /// Serializes this Step2Item to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Step2Item;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Step2Item&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.displayValues, _this.displayValues)&&const DeepCollectionEquality().equals(other.availableActionIds, _this.availableActionIds)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Step2Item;
  return Object.hash(runtimeType,_this.itemId,_this.version,_this.title,_this.status,const DeepCollectionEquality().hash(_this.displayValues),const DeepCollectionEquality().hash(_this.availableActionIds),_this.subtitle);
}

@override
String toString() {
  final _this = this as Step2Item;
  return 'Step2Item(itemId: ${_this.itemId}, version: ${_this.version}, title: ${_this.title}, status: ${_this.status}, displayValues: ${_this.displayValues}, availableActionIds: ${_this.availableActionIds}, subtitle: ${_this.subtitle})';
}


}

/// @nodoc
abstract mixin class $Step2ItemCopyWith<$Res>  {
  factory $Step2ItemCopyWith(Step2Item value, $Res Function(Step2Item) _then) = _$Step2ItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String version, String title, TechnicalId status, List<DisplayValue> displayValues, List<TechnicalId> availableActionIds, String? subtitle
});




}
/// @nodoc
class _$Step2ItemCopyWithImpl<$Res>
    implements $Step2ItemCopyWith<$Res> {
  _$Step2ItemCopyWithImpl(this._self, this._then);

  final Step2Item _self;
  final $Res Function(Step2Item) _then;

/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? version = null,Object? title = null,Object? status = null,Object? displayValues = null,Object? availableActionIds = null,Object? subtitle = freezed,}) {
  return _then(Step2Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TechnicalId,displayValues: null == displayValues ? _self.displayValues : displayValues // ignore: cast_nullable_to_non_nullable
as List<DisplayValue>,availableActionIds: null == availableActionIds ? _self.availableActionIds : availableActionIds // ignore: cast_nullable_to_non_nullable
as List<TechnicalId>,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Step2Item].
extension Step2ItemPatterns on Step2Item {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Step2Item value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Step2Item value)  $default,){
final _that = this;
switch (_that) {
case _Step2Item():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Step2Item value)?  $default,){
final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String version,  String title,  TechnicalId status,  List<DisplayValue> displayValues,  List<TechnicalId> availableActionIds,  String? subtitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
return $default(_that.itemId,_that.version,_that.title,_that.status,_that.displayValues,_that.availableActionIds,_that.subtitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String version,  String title,  TechnicalId status,  List<DisplayValue> displayValues,  List<TechnicalId> availableActionIds,  String? subtitle)  $default,) {final _that = this;
switch (_that) {
case _Step2Item():
return $default(_that.itemId,_that.version,_that.title,_that.status,_that.displayValues,_that.availableActionIds,_that.subtitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String version,  String title,  TechnicalId status,  List<DisplayValue> displayValues,  List<TechnicalId> availableActionIds,  String? subtitle)?  $default,) {final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
return $default(_that.itemId,_that.version,_that.title,_that.status,_that.displayValues,_that.availableActionIds,_that.subtitle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Step2Item implements Step2Item {
  const _Step2Item({required this.itemId, required this.version, required this.title, required this.status, required  List<DisplayValue> displayValues, required  List<TechnicalId> availableActionIds, this.subtitle}): _displayValues = displayValues,_availableActionIds = availableActionIds;
  factory _Step2Item.fromJson(Map<String, dynamic> json) => _$Step2ItemFromJson(json);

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

 final  List<TechnicalId> _availableActionIds;
@override List<TechnicalId> get availableActionIds {
  if (_availableActionIds is EqualUnmodifiableListView) return _availableActionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableActionIds);
}

@override final  String? subtitle;

/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Step2ItemCopyWith<_Step2Item> get copyWith => __$Step2ItemCopyWithImpl<_Step2Item>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$Step2ItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Step2Item&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.version, version) || other.version == version)&&(identical(other.title, title) || other.title == title)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.displayValues, _displayValues)&&const DeepCollectionEquality().equals(other.availableActionIds, _availableActionIds)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,itemId,version,title,status,const DeepCollectionEquality().hash(_displayValues),const DeepCollectionEquality().hash(_availableActionIds),subtitle);
}

@override
String toString() {
    return 'Step2Item(itemId: $itemId, version: $version, title: $title, status: $status, displayValues: $displayValues, availableActionIds: $availableActionIds, subtitle: $subtitle)';
}


}

/// @nodoc
abstract mixin class _$Step2ItemCopyWith<$Res> implements $Step2ItemCopyWith<$Res> {
  factory _$Step2ItemCopyWith(_Step2Item value, $Res Function(_Step2Item) _then) = __$Step2ItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String version, String title, TechnicalId status, List<DisplayValue> displayValues, List<TechnicalId> availableActionIds, String? subtitle
});




}
/// @nodoc
class __$Step2ItemCopyWithImpl<$Res>
    implements _$Step2ItemCopyWith<$Res> {
  __$Step2ItemCopyWithImpl(this._self, this._then);

  final _Step2Item _self;
  final $Res Function(_Step2Item) _then;

/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? version = null,Object? title = null,Object? status = null,Object? displayValues = null,Object? availableActionIds = null,Object? subtitle = freezed,}) {
  return _then(_Step2Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TechnicalId,displayValues: null == displayValues ? _self._displayValues : displayValues // ignore: cast_nullable_to_non_nullable
as List<DisplayValue>,availableActionIds: null == availableActionIds ? _self._availableActionIds : availableActionIds // ignore: cast_nullable_to_non_nullable
as List<TechnicalId>,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
