// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Voucher {


/// Create a copy of Voucher
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoucherCopyWith<Voucher> get copyWith => _$VoucherCopyWithImpl<Voucher>(this as Voucher, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Voucher;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Voucher&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.transactionId, _this.transactionId) || other.transactionId == _this.transactionId)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&(identical(other.plannedShipmentDate, _this.plannedShipmentDate) || other.plannedShipmentDate == _this.plannedShipmentDate)&&(identical(other.plannedReceiptDate, _this.plannedReceiptDate) || other.plannedReceiptDate == _this.plannedReceiptDate)&&(identical(other.plannedWorkDate, _this.plannedWorkDate) || other.plannedWorkDate == _this.plannedWorkDate)&&(identical(other.deliveryFromOfficeId, _this.deliveryFromOfficeId) || other.deliveryFromOfficeId == _this.deliveryFromOfficeId)&&(identical(other.deliveryToOfficeId, _this.deliveryToOfficeId) || other.deliveryToOfficeId == _this.deliveryToOfficeId)&&(identical(other.finalDeliveryToOfficeId, _this.finalDeliveryToOfficeId) || other.finalDeliveryToOfficeId == _this.finalDeliveryToOfficeId)&&(identical(other.remarks, _this.remarks) || other.remarks == _this.remarks));
}


@override
int get hashCode {
  final _this = this as Voucher;
  return Object.hash(runtimeType,_this.id,_this.transactionId,_this.voucherType,_this.plannedShipmentDate,_this.plannedReceiptDate,_this.plannedWorkDate,_this.deliveryFromOfficeId,_this.deliveryToOfficeId,_this.finalDeliveryToOfficeId,_this.remarks);
}

@override
String toString() {
  final _this = this as Voucher;
  return 'Voucher(id: ${_this.id}, transactionId: ${_this.transactionId}, voucherType: ${_this.voucherType}, plannedShipmentDate: ${_this.plannedShipmentDate}, plannedReceiptDate: ${_this.plannedReceiptDate}, plannedWorkDate: ${_this.plannedWorkDate}, deliveryFromOfficeId: ${_this.deliveryFromOfficeId}, deliveryToOfficeId: ${_this.deliveryToOfficeId}, finalDeliveryToOfficeId: ${_this.finalDeliveryToOfficeId}, remarks: ${_this.remarks})';
}


}

/// @nodoc
abstract mixin class $VoucherCopyWith<$Res>  {
  factory $VoucherCopyWith(Voucher value, $Res Function(Voucher) _then) = _$VoucherCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_id, toJson: Voucher._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_transactionId, toJson: Voucher._write_transactionId) int transactionId,@JsonKey(required: true, disallowNullValue: true) String voucherType,@JsonKey(required: true) String? plannedShipmentDate,@JsonKey(required: true) String? plannedReceiptDate,@JsonKey(required: true) String? plannedWorkDate,@JsonKey(required: true, fromJson: Voucher._read_deliveryFromOfficeId, toJson: Voucher._write_deliveryFromOfficeId) int? deliveryFromOfficeId,@JsonKey(required: true, fromJson: Voucher._read_deliveryToOfficeId, toJson: Voucher._write_deliveryToOfficeId) int? deliveryToOfficeId,@JsonKey(required: true, fromJson: Voucher._read_finalDeliveryToOfficeId, toJson: Voucher._write_finalDeliveryToOfficeId) int? finalDeliveryToOfficeId,@JsonKey(required: true) String? remarks
});




}
/// @nodoc
class _$VoucherCopyWithImpl<$Res>
    implements $VoucherCopyWith<$Res> {
  _$VoucherCopyWithImpl(this._self, this._then);

  final Voucher _self;
  final $Res Function(Voucher) _then;

/// Create a copy of Voucher
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? transactionId = null,Object? voucherType = null,Object? plannedShipmentDate = freezed,Object? plannedReceiptDate = freezed,Object? plannedWorkDate = freezed,Object? deliveryFromOfficeId = freezed,Object? deliveryToOfficeId = freezed,Object? finalDeliveryToOfficeId = freezed,Object? remarks = freezed,}) {
  return _then(Voucher(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as int,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,plannedShipmentDate: freezed == plannedShipmentDate ? _self.plannedShipmentDate : plannedShipmentDate // ignore: cast_nullable_to_non_nullable
as String?,plannedReceiptDate: freezed == plannedReceiptDate ? _self.plannedReceiptDate : plannedReceiptDate // ignore: cast_nullable_to_non_nullable
as String?,plannedWorkDate: freezed == plannedWorkDate ? _self.plannedWorkDate : plannedWorkDate // ignore: cast_nullable_to_non_nullable
as String?,deliveryFromOfficeId: freezed == deliveryFromOfficeId ? _self.deliveryFromOfficeId : deliveryFromOfficeId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,finalDeliveryToOfficeId: freezed == finalDeliveryToOfficeId ? _self.finalDeliveryToOfficeId : finalDeliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Voucher].
extension VoucherPatterns on Voucher {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Voucher value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Voucher() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Voucher value)  $default,){
final _that = this;
switch (_that) {
case _Voucher():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Voucher value)?  $default,){
final _that = this;
switch (_that) {
case _Voucher() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_id, toJson: Voucher._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_transactionId, toJson: Voucher._write_transactionId)  int transactionId, @JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true)  String? plannedShipmentDate, @JsonKey(required: true)  String? plannedReceiptDate, @JsonKey(required: true)  String? plannedWorkDate, @JsonKey(required: true, fromJson: Voucher._read_deliveryFromOfficeId, toJson: Voucher._write_deliveryFromOfficeId)  int? deliveryFromOfficeId, @JsonKey(required: true, fromJson: Voucher._read_deliveryToOfficeId, toJson: Voucher._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(required: true, fromJson: Voucher._read_finalDeliveryToOfficeId, toJson: Voucher._write_finalDeliveryToOfficeId)  int? finalDeliveryToOfficeId, @JsonKey(required: true)  String? remarks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Voucher() when $default != null:
return $default(_that.id,_that.transactionId,_that.voucherType,_that.plannedShipmentDate,_that.plannedReceiptDate,_that.plannedWorkDate,_that.deliveryFromOfficeId,_that.deliveryToOfficeId,_that.finalDeliveryToOfficeId,_that.remarks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_id, toJson: Voucher._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_transactionId, toJson: Voucher._write_transactionId)  int transactionId, @JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true)  String? plannedShipmentDate, @JsonKey(required: true)  String? plannedReceiptDate, @JsonKey(required: true)  String? plannedWorkDate, @JsonKey(required: true, fromJson: Voucher._read_deliveryFromOfficeId, toJson: Voucher._write_deliveryFromOfficeId)  int? deliveryFromOfficeId, @JsonKey(required: true, fromJson: Voucher._read_deliveryToOfficeId, toJson: Voucher._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(required: true, fromJson: Voucher._read_finalDeliveryToOfficeId, toJson: Voucher._write_finalDeliveryToOfficeId)  int? finalDeliveryToOfficeId, @JsonKey(required: true)  String? remarks)  $default,) {final _that = this;
switch (_that) {
case _Voucher():
return $default(_that.id,_that.transactionId,_that.voucherType,_that.plannedShipmentDate,_that.plannedReceiptDate,_that.plannedWorkDate,_that.deliveryFromOfficeId,_that.deliveryToOfficeId,_that.finalDeliveryToOfficeId,_that.remarks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_id, toJson: Voucher._write_id)  int id, @JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_transactionId, toJson: Voucher._write_transactionId)  int transactionId, @JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true)  String? plannedShipmentDate, @JsonKey(required: true)  String? plannedReceiptDate, @JsonKey(required: true)  String? plannedWorkDate, @JsonKey(required: true, fromJson: Voucher._read_deliveryFromOfficeId, toJson: Voucher._write_deliveryFromOfficeId)  int? deliveryFromOfficeId, @JsonKey(required: true, fromJson: Voucher._read_deliveryToOfficeId, toJson: Voucher._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(required: true, fromJson: Voucher._read_finalDeliveryToOfficeId, toJson: Voucher._write_finalDeliveryToOfficeId)  int? finalDeliveryToOfficeId, @JsonKey(required: true)  String? remarks)?  $default,) {final _that = this;
switch (_that) {
case _Voucher() when $default != null:
return $default(_that.id,_that.transactionId,_that.voucherType,_that.plannedShipmentDate,_that.plannedReceiptDate,_that.plannedWorkDate,_that.deliveryFromOfficeId,_that.deliveryToOfficeId,_that.finalDeliveryToOfficeId,_that.remarks);case _:
  return null;

}
}

}

/// @nodoc


class _Voucher extends Voucher {
  const _Voucher({@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_id, toJson: Voucher._write_id) required this.id, @JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_transactionId, toJson: Voucher._write_transactionId) required this.transactionId, @JsonKey(required: true, disallowNullValue: true) required this.voucherType, @JsonKey(required: true) required this.plannedShipmentDate, @JsonKey(required: true) required this.plannedReceiptDate, @JsonKey(required: true) required this.plannedWorkDate, @JsonKey(required: true, fromJson: Voucher._read_deliveryFromOfficeId, toJson: Voucher._write_deliveryFromOfficeId) required this.deliveryFromOfficeId, @JsonKey(required: true, fromJson: Voucher._read_deliveryToOfficeId, toJson: Voucher._write_deliveryToOfficeId) required this.deliveryToOfficeId, @JsonKey(required: true, fromJson: Voucher._read_finalDeliveryToOfficeId, toJson: Voucher._write_finalDeliveryToOfficeId) required this.finalDeliveryToOfficeId, @JsonKey(required: true) required this.remarks}): super(id: id, transactionId: transactionId, voucherType: voucherType, plannedShipmentDate: plannedShipmentDate, plannedReceiptDate: plannedReceiptDate, plannedWorkDate: plannedWorkDate, deliveryFromOfficeId: deliveryFromOfficeId, deliveryToOfficeId: deliveryToOfficeId, finalDeliveryToOfficeId: finalDeliveryToOfficeId, remarks: remarks);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_id, toJson: Voucher._write_id) final  int id;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_transactionId, toJson: Voucher._write_transactionId) final  int transactionId;
@override@JsonKey(required: true, disallowNullValue: true) final  String voucherType;
/// Calendar date in YYYY-MM-DD format without a time or time zone.
@override@JsonKey(required: true) final  String? plannedShipmentDate;
/// Calendar date in YYYY-MM-DD format without a time or time zone.
@override@JsonKey(required: true) final  String? plannedReceiptDate;
/// Calendar date in YYYY-MM-DD format without a time or time zone.
@override@JsonKey(required: true) final  String? plannedWorkDate;
@override@JsonKey(required: true, fromJson: Voucher._read_deliveryFromOfficeId, toJson: Voucher._write_deliveryFromOfficeId) final  int? deliveryFromOfficeId;
@override@JsonKey(required: true, fromJson: Voucher._read_deliveryToOfficeId, toJson: Voucher._write_deliveryToOfficeId) final  int? deliveryToOfficeId;
@override@JsonKey(required: true, fromJson: Voucher._read_finalDeliveryToOfficeId, toJson: Voucher._write_finalDeliveryToOfficeId) final  int? finalDeliveryToOfficeId;
@override@JsonKey(required: true) final  String? remarks;

/// Create a copy of Voucher
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoucherCopyWith<_Voucher> get copyWith => __$VoucherCopyWithImpl<_Voucher>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Voucher&&(identical(other.id, id) || other.id == id)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.plannedShipmentDate, plannedShipmentDate) || other.plannedShipmentDate == plannedShipmentDate)&&(identical(other.plannedReceiptDate, plannedReceiptDate) || other.plannedReceiptDate == plannedReceiptDate)&&(identical(other.plannedWorkDate, plannedWorkDate) || other.plannedWorkDate == plannedWorkDate)&&(identical(other.deliveryFromOfficeId, deliveryFromOfficeId) || other.deliveryFromOfficeId == deliveryFromOfficeId)&&(identical(other.deliveryToOfficeId, deliveryToOfficeId) || other.deliveryToOfficeId == deliveryToOfficeId)&&(identical(other.finalDeliveryToOfficeId, finalDeliveryToOfficeId) || other.finalDeliveryToOfficeId == finalDeliveryToOfficeId)&&(identical(other.remarks, remarks) || other.remarks == remarks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,transactionId,voucherType,plannedShipmentDate,plannedReceiptDate,plannedWorkDate,deliveryFromOfficeId,deliveryToOfficeId,finalDeliveryToOfficeId,remarks);
}

@override
String toString() {
    return 'Voucher(id: $id, transactionId: $transactionId, voucherType: $voucherType, plannedShipmentDate: $plannedShipmentDate, plannedReceiptDate: $plannedReceiptDate, plannedWorkDate: $plannedWorkDate, deliveryFromOfficeId: $deliveryFromOfficeId, deliveryToOfficeId: $deliveryToOfficeId, finalDeliveryToOfficeId: $finalDeliveryToOfficeId, remarks: $remarks)';
}


}

/// @nodoc
abstract mixin class _$VoucherCopyWith<$Res> implements $VoucherCopyWith<$Res> {
  factory _$VoucherCopyWith(_Voucher value, $Res Function(_Voucher) _then) = __$VoucherCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_id, toJson: Voucher._write_id) int id,@JsonKey(required: true, disallowNullValue: true, fromJson: Voucher._read_transactionId, toJson: Voucher._write_transactionId) int transactionId,@JsonKey(required: true, disallowNullValue: true) String voucherType,@JsonKey(required: true) String? plannedShipmentDate,@JsonKey(required: true) String? plannedReceiptDate,@JsonKey(required: true) String? plannedWorkDate,@JsonKey(required: true, fromJson: Voucher._read_deliveryFromOfficeId, toJson: Voucher._write_deliveryFromOfficeId) int? deliveryFromOfficeId,@JsonKey(required: true, fromJson: Voucher._read_deliveryToOfficeId, toJson: Voucher._write_deliveryToOfficeId) int? deliveryToOfficeId,@JsonKey(required: true, fromJson: Voucher._read_finalDeliveryToOfficeId, toJson: Voucher._write_finalDeliveryToOfficeId) int? finalDeliveryToOfficeId,@JsonKey(required: true) String? remarks
});




}
/// @nodoc
class __$VoucherCopyWithImpl<$Res>
    implements _$VoucherCopyWith<$Res> {
  __$VoucherCopyWithImpl(this._self, this._then);

  final _Voucher _self;
  final $Res Function(_Voucher) _then;

/// Create a copy of Voucher
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? transactionId = null,Object? voucherType = null,Object? plannedShipmentDate = freezed,Object? plannedReceiptDate = freezed,Object? plannedWorkDate = freezed,Object? deliveryFromOfficeId = freezed,Object? deliveryToOfficeId = freezed,Object? finalDeliveryToOfficeId = freezed,Object? remarks = freezed,}) {
  return _then(_Voucher(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,transactionId: null == transactionId ? _self.transactionId : transactionId // ignore: cast_nullable_to_non_nullable
as int,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,plannedShipmentDate: freezed == plannedShipmentDate ? _self.plannedShipmentDate : plannedShipmentDate // ignore: cast_nullable_to_non_nullable
as String?,plannedReceiptDate: freezed == plannedReceiptDate ? _self.plannedReceiptDate : plannedReceiptDate // ignore: cast_nullable_to_non_nullable
as String?,plannedWorkDate: freezed == plannedWorkDate ? _self.plannedWorkDate : plannedWorkDate // ignore: cast_nullable_to_non_nullable
as String?,deliveryFromOfficeId: freezed == deliveryFromOfficeId ? _self.deliveryFromOfficeId : deliveryFromOfficeId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,finalDeliveryToOfficeId: freezed == finalDeliveryToOfficeId ? _self.finalDeliveryToOfficeId : finalDeliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,remarks: freezed == remarks ? _self.remarks : remarks // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
