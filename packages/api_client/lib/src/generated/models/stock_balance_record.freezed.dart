// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_balance_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockBalanceRecord {

 int get id; int get ownerOrgId; int get itemVariantId; int get locationId; int get lotId; int get stockStatusId;
/// Create a copy of StockBalanceRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockBalanceRecordCopyWith<StockBalanceRecord> get copyWith => _$StockBalanceRecordCopyWithImpl<StockBalanceRecord>(this as StockBalanceRecord, _$identity);

  /// Serializes this StockBalanceRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StockBalanceRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockBalanceRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.itemVariantId, _this.itemVariantId) || other.itemVariantId == _this.itemVariantId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StockBalanceRecord;
  return Object.hash(runtimeType,_this.id,_this.ownerOrgId,_this.itemVariantId,_this.locationId,_this.lotId,_this.stockStatusId);
}

@override
String toString() {
  final _this = this as StockBalanceRecord;
  return 'StockBalanceRecord(id: ${_this.id}, ownerOrgId: ${_this.ownerOrgId}, itemVariantId: ${_this.itemVariantId}, locationId: ${_this.locationId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId})';
}


}

/// @nodoc
abstract mixin class $StockBalanceRecordCopyWith<$Res>  {
  factory $StockBalanceRecordCopyWith(StockBalanceRecord value, $Res Function(StockBalanceRecord) _then) = _$StockBalanceRecordCopyWithImpl;
@useResult
$Res call({
 int id, int ownerOrgId, int itemVariantId, int locationId, int lotId, int stockStatusId
});




}
/// @nodoc
class _$StockBalanceRecordCopyWithImpl<$Res>
    implements $StockBalanceRecordCopyWith<$Res> {
  _$StockBalanceRecordCopyWithImpl(this._self, this._then);

  final StockBalanceRecord _self;
  final $Res Function(StockBalanceRecord) _then;

/// Create a copy of StockBalanceRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerOrgId = null,Object? itemVariantId = null,Object? locationId = null,Object? lotId = null,Object? stockStatusId = null,}) {
  return _then(StockBalanceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StockBalanceRecord].
extension StockBalanceRecordPatterns on StockBalanceRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockBalanceRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockBalanceRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockBalanceRecord value)  $default,){
final _that = this;
switch (_that) {
case _StockBalanceRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockBalanceRecord value)?  $default,){
final _that = this;
switch (_that) {
case _StockBalanceRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int ownerOrgId,  int itemVariantId,  int locationId,  int lotId,  int stockStatusId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockBalanceRecord() when $default != null:
return $default(_that.id,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int ownerOrgId,  int itemVariantId,  int locationId,  int lotId,  int stockStatusId)  $default,) {final _that = this;
switch (_that) {
case _StockBalanceRecord():
return $default(_that.id,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int ownerOrgId,  int itemVariantId,  int locationId,  int lotId,  int stockStatusId)?  $default,) {final _that = this;
switch (_that) {
case _StockBalanceRecord() when $default != null:
return $default(_that.id,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockBalanceRecord implements StockBalanceRecord {
  const _StockBalanceRecord({required this.id, required this.ownerOrgId, required this.itemVariantId, required this.locationId, required this.lotId, required this.stockStatusId});
  factory _StockBalanceRecord.fromJson(Map<String, dynamic> json) => _$StockBalanceRecordFromJson(json);

@override final  int id;
@override final  int ownerOrgId;
@override final  int itemVariantId;
@override final  int locationId;
@override final  int lotId;
@override final  int stockStatusId;

/// Create a copy of StockBalanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockBalanceRecordCopyWith<_StockBalanceRecord> get copyWith => __$StockBalanceRecordCopyWithImpl<_StockBalanceRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockBalanceRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockBalanceRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,ownerOrgId,itemVariantId,locationId,lotId,stockStatusId);
}

@override
String toString() {
    return 'StockBalanceRecord(id: $id, ownerOrgId: $ownerOrgId, itemVariantId: $itemVariantId, locationId: $locationId, lotId: $lotId, stockStatusId: $stockStatusId)';
}


}

/// @nodoc
abstract mixin class _$StockBalanceRecordCopyWith<$Res> implements $StockBalanceRecordCopyWith<$Res> {
  factory _$StockBalanceRecordCopyWith(_StockBalanceRecord value, $Res Function(_StockBalanceRecord) _then) = __$StockBalanceRecordCopyWithImpl;
@override @useResult
$Res call({
 int id, int ownerOrgId, int itemVariantId, int locationId, int lotId, int stockStatusId
});




}
/// @nodoc
class __$StockBalanceRecordCopyWithImpl<$Res>
    implements _$StockBalanceRecordCopyWith<$Res> {
  __$StockBalanceRecordCopyWithImpl(this._self, this._then);

  final _StockBalanceRecord _self;
  final $Res Function(_StockBalanceRecord) _then;

/// Create a copy of StockBalanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerOrgId = null,Object? itemVariantId = null,Object? locationId = null,Object? lotId = null,Object? stockStatusId = null,}) {
  return _then(_StockBalanceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
