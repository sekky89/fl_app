// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_count.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InventoryCount {

 String get countId; String get warehouseId; String? get scopeLocationId; InventoryCountState get state; DateTime get openedAt; List<InventoryCountLine> get lines; DateTime? get approvedAt;
/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryCountCopyWith<InventoryCount> get copyWith => _$InventoryCountCopyWithImpl<InventoryCount>(this as InventoryCount, _$identity);

  /// Serializes this InventoryCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InventoryCount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryCount&&(identical(other.countId, _this.countId) || other.countId == _this.countId)&&(identical(other.warehouseId, _this.warehouseId) || other.warehouseId == _this.warehouseId)&&(identical(other.scopeLocationId, _this.scopeLocationId) || other.scopeLocationId == _this.scopeLocationId)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.openedAt, _this.openedAt) || other.openedAt == _this.openedAt)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.approvedAt, _this.approvedAt) || other.approvedAt == _this.approvedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InventoryCount;
  return Object.hash(runtimeType,_this.countId,_this.warehouseId,_this.scopeLocationId,_this.state,_this.openedAt,const DeepCollectionEquality().hash(_this.lines),_this.approvedAt);
}

@override
String toString() {
  final _this = this as InventoryCount;
  return 'InventoryCount(countId: ${_this.countId}, warehouseId: ${_this.warehouseId}, scopeLocationId: ${_this.scopeLocationId}, state: ${_this.state}, openedAt: ${_this.openedAt}, lines: ${_this.lines}, approvedAt: ${_this.approvedAt})';
}


}

/// @nodoc
abstract mixin class $InventoryCountCopyWith<$Res>  {
  factory $InventoryCountCopyWith(InventoryCount value, $Res Function(InventoryCount) _then) = _$InventoryCountCopyWithImpl;
@useResult
$Res call({
 String countId, String warehouseId, String? scopeLocationId, InventoryCountState state, DateTime openedAt, List<InventoryCountLine> lines, DateTime? approvedAt
});




}
/// @nodoc
class _$InventoryCountCopyWithImpl<$Res>
    implements $InventoryCountCopyWith<$Res> {
  _$InventoryCountCopyWithImpl(this._self, this._then);

  final InventoryCount _self;
  final $Res Function(InventoryCount) _then;

/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? countId = null,Object? warehouseId = null,Object? scopeLocationId = freezed,Object? state = null,Object? openedAt = null,Object? lines = null,Object? approvedAt = freezed,}) {
  return _then(InventoryCount(
countId: null == countId ? _self.countId : countId // ignore: cast_nullable_to_non_nullable
as String,warehouseId: null == warehouseId ? _self.warehouseId : warehouseId // ignore: cast_nullable_to_non_nullable
as String,scopeLocationId: freezed == scopeLocationId ? _self.scopeLocationId : scopeLocationId // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as InventoryCountState,openedAt: null == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryCount].
extension InventoryCountPatterns on InventoryCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryCount value)  $default,){
final _that = this;
switch (_that) {
case _InventoryCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryCount value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String countId,  String warehouseId,  String? scopeLocationId,  InventoryCountState state,  DateTime openedAt,  List<InventoryCountLine> lines,  DateTime? approvedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
return $default(_that.countId,_that.warehouseId,_that.scopeLocationId,_that.state,_that.openedAt,_that.lines,_that.approvedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String countId,  String warehouseId,  String? scopeLocationId,  InventoryCountState state,  DateTime openedAt,  List<InventoryCountLine> lines,  DateTime? approvedAt)  $default,) {final _that = this;
switch (_that) {
case _InventoryCount():
return $default(_that.countId,_that.warehouseId,_that.scopeLocationId,_that.state,_that.openedAt,_that.lines,_that.approvedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String countId,  String warehouseId,  String? scopeLocationId,  InventoryCountState state,  DateTime openedAt,  List<InventoryCountLine> lines,  DateTime? approvedAt)?  $default,) {final _that = this;
switch (_that) {
case _InventoryCount() when $default != null:
return $default(_that.countId,_that.warehouseId,_that.scopeLocationId,_that.state,_that.openedAt,_that.lines,_that.approvedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InventoryCount implements InventoryCount {
  const _InventoryCount({required this.countId, required this.warehouseId, required this.scopeLocationId, required this.state, required this.openedAt, required  List<InventoryCountLine> lines, this.approvedAt}): _lines = lines;
  factory _InventoryCount.fromJson(Map<String, dynamic> json) => _$InventoryCountFromJson(json);

@override final  String countId;
@override final  String warehouseId;
@override final  String? scopeLocationId;
@override final  InventoryCountState state;
@override final  DateTime openedAt;
 final  List<InventoryCountLine> _lines;
@override List<InventoryCountLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  DateTime? approvedAt;

/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryCountCopyWith<_InventoryCount> get copyWith => __$InventoryCountCopyWithImpl<_InventoryCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InventoryCountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryCount&&(identical(other.countId, countId) || other.countId == countId)&&(identical(other.warehouseId, warehouseId) || other.warehouseId == warehouseId)&&(identical(other.scopeLocationId, scopeLocationId) || other.scopeLocationId == scopeLocationId)&&(identical(other.state, state) || other.state == state)&&(identical(other.openedAt, openedAt) || other.openedAt == openedAt)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,countId,warehouseId,scopeLocationId,state,openedAt,const DeepCollectionEquality().hash(_lines),approvedAt);
}

@override
String toString() {
    return 'InventoryCount(countId: $countId, warehouseId: $warehouseId, scopeLocationId: $scopeLocationId, state: $state, openedAt: $openedAt, lines: $lines, approvedAt: $approvedAt)';
}


}

/// @nodoc
abstract mixin class _$InventoryCountCopyWith<$Res> implements $InventoryCountCopyWith<$Res> {
  factory _$InventoryCountCopyWith(_InventoryCount value, $Res Function(_InventoryCount) _then) = __$InventoryCountCopyWithImpl;
@override @useResult
$Res call({
 String countId, String warehouseId, String? scopeLocationId, InventoryCountState state, DateTime openedAt, List<InventoryCountLine> lines, DateTime? approvedAt
});




}
/// @nodoc
class __$InventoryCountCopyWithImpl<$Res>
    implements _$InventoryCountCopyWith<$Res> {
  __$InventoryCountCopyWithImpl(this._self, this._then);

  final _InventoryCount _self;
  final $Res Function(_InventoryCount) _then;

/// Create a copy of InventoryCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? countId = null,Object? warehouseId = null,Object? scopeLocationId = freezed,Object? state = null,Object? openedAt = null,Object? lines = null,Object? approvedAt = freezed,}) {
  return _then(_InventoryCount(
countId: null == countId ? _self.countId : countId // ignore: cast_nullable_to_non_nullable
as String,warehouseId: null == warehouseId ? _self.warehouseId : warehouseId // ignore: cast_nullable_to_non_nullable
as String,scopeLocationId: freezed == scopeLocationId ? _self.scopeLocationId : scopeLocationId // ignore: cast_nullable_to_non_nullable
as String?,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as InventoryCountState,openedAt: null == openedAt ? _self.openedAt : openedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
