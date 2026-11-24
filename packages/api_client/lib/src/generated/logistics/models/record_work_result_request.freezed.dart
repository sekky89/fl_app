// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_work_result_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordWorkResultRequest {


/// Create a copy of RecordWorkResultRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordWorkResultRequestCopyWith<RecordWorkResultRequest> get copyWith => _$RecordWorkResultRequestCopyWithImpl<RecordWorkResultRequest>(this as RecordWorkResultRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordWorkResultRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordWorkResultRequest&&(identical(other.workKind, _this.workKind) || other.workKind == _this.workKind)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.deliveryToOfficeId, _this.deliveryToOfficeId) || other.deliveryToOfficeId == _this.deliveryToOfficeId)&&(identical(other.containerCode, _this.containerCode) || other.containerCode == _this.containerCode)&&(identical(other.reservationId, _this.reservationId) || other.reservationId == _this.reservationId));
}


@override
int get hashCode {
  final _this = this as RecordWorkResultRequest;
  return Object.hash(runtimeType,_this.workKind,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.sourceLocationId,_this.destinationLocationId,_this.deliveryToOfficeId,_this.containerCode,_this.reservationId);
}

@override
String toString() {
  final _this = this as RecordWorkResultRequest;
  return 'RecordWorkResultRequest(workKind: ${_this.workKind}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, deliveryToOfficeId: ${_this.deliveryToOfficeId}, containerCode: ${_this.containerCode}, reservationId: ${_this.reservationId})';
}


}

/// @nodoc
abstract mixin class $RecordWorkResultRequestCopyWith<$Res>  {
  factory $RecordWorkResultRequestCopyWith(RecordWorkResultRequest value, $Res Function(RecordWorkResultRequest) _then) = _$RecordWorkResultRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_workKind, toJson: RecordWorkResultRequest._write_workKind) RecordWorkResultRequestWorkKind workKind,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_quantity, toJson: RecordWorkResultRequest._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_ownerOrgId, toJson: RecordWorkResultRequest._write_ownerOrgId) int ownerOrgId,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_lotId, toJson: RecordWorkResultRequest._write_lotId) int lotId,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_stockStatusId, toJson: RecordWorkResultRequest._write_stockStatusId) int stockStatusId,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_sourceLocationId, toJson: RecordWorkResultRequest._write_sourceLocationId) int? sourceLocationId,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_destinationLocationId, toJson: RecordWorkResultRequest._write_destinationLocationId) int? destinationLocationId,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_deliveryToOfficeId, toJson: RecordWorkResultRequest._write_deliveryToOfficeId) int? deliveryToOfficeId,@JsonKey(includeIfNull: false) String? containerCode,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_reservationId, toJson: RecordWorkResultRequest._write_reservationId) int? reservationId
});




}
/// @nodoc
class _$RecordWorkResultRequestCopyWithImpl<$Res>
    implements $RecordWorkResultRequestCopyWith<$Res> {
  _$RecordWorkResultRequestCopyWithImpl(this._self, this._then);

  final RecordWorkResultRequest _self;
  final $Res Function(RecordWorkResultRequest) _then;

/// Create a copy of RecordWorkResultRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workKind = null,Object? quantity = null,Object? ownerOrgId = null,Object? lotId = null,Object? stockStatusId = null,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? deliveryToOfficeId = freezed,Object? containerCode = freezed,Object? reservationId = freezed,}) {
  return _then(RecordWorkResultRequest(
workKind: null == workKind ? _self.workKind : workKind // ignore: cast_nullable_to_non_nullable
as RecordWorkResultRequestWorkKind,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerCode: freezed == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String?,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordWorkResultRequest].
extension RecordWorkResultRequestPatterns on RecordWorkResultRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordWorkResultRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordWorkResultRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordWorkResultRequest value)  $default,){
final _that = this;
switch (_that) {
case _RecordWorkResultRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordWorkResultRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RecordWorkResultRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_workKind, toJson: RecordWorkResultRequest._write_workKind)  RecordWorkResultRequestWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_quantity, toJson: RecordWorkResultRequest._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_ownerOrgId, toJson: RecordWorkResultRequest._write_ownerOrgId)  int ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_lotId, toJson: RecordWorkResultRequest._write_lotId)  int lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_stockStatusId, toJson: RecordWorkResultRequest._write_stockStatusId)  int stockStatusId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_sourceLocationId, toJson: RecordWorkResultRequest._write_sourceLocationId)  int? sourceLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_destinationLocationId, toJson: RecordWorkResultRequest._write_destinationLocationId)  int? destinationLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_deliveryToOfficeId, toJson: RecordWorkResultRequest._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(includeIfNull: false)  String? containerCode, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_reservationId, toJson: RecordWorkResultRequest._write_reservationId)  int? reservationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordWorkResultRequest() when $default != null:
return $default(_that.workKind,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.deliveryToOfficeId,_that.containerCode,_that.reservationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_workKind, toJson: RecordWorkResultRequest._write_workKind)  RecordWorkResultRequestWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_quantity, toJson: RecordWorkResultRequest._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_ownerOrgId, toJson: RecordWorkResultRequest._write_ownerOrgId)  int ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_lotId, toJson: RecordWorkResultRequest._write_lotId)  int lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_stockStatusId, toJson: RecordWorkResultRequest._write_stockStatusId)  int stockStatusId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_sourceLocationId, toJson: RecordWorkResultRequest._write_sourceLocationId)  int? sourceLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_destinationLocationId, toJson: RecordWorkResultRequest._write_destinationLocationId)  int? destinationLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_deliveryToOfficeId, toJson: RecordWorkResultRequest._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(includeIfNull: false)  String? containerCode, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_reservationId, toJson: RecordWorkResultRequest._write_reservationId)  int? reservationId)  $default,) {final _that = this;
switch (_that) {
case _RecordWorkResultRequest():
return $default(_that.workKind,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.deliveryToOfficeId,_that.containerCode,_that.reservationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_workKind, toJson: RecordWorkResultRequest._write_workKind)  RecordWorkResultRequestWorkKind workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_quantity, toJson: RecordWorkResultRequest._write_quantity)  int quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_ownerOrgId, toJson: RecordWorkResultRequest._write_ownerOrgId)  int ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_lotId, toJson: RecordWorkResultRequest._write_lotId)  int lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_stockStatusId, toJson: RecordWorkResultRequest._write_stockStatusId)  int stockStatusId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_sourceLocationId, toJson: RecordWorkResultRequest._write_sourceLocationId)  int? sourceLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_destinationLocationId, toJson: RecordWorkResultRequest._write_destinationLocationId)  int? destinationLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_deliveryToOfficeId, toJson: RecordWorkResultRequest._write_deliveryToOfficeId)  int? deliveryToOfficeId, @JsonKey(includeIfNull: false)  String? containerCode, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_reservationId, toJson: RecordWorkResultRequest._write_reservationId)  int? reservationId)?  $default,) {final _that = this;
switch (_that) {
case _RecordWorkResultRequest() when $default != null:
return $default(_that.workKind,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.deliveryToOfficeId,_that.containerCode,_that.reservationId);case _:
  return null;

}
}

}

/// @nodoc


class _RecordWorkResultRequest extends RecordWorkResultRequest {
  const _RecordWorkResultRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_workKind, toJson: RecordWorkResultRequest._write_workKind) required this.workKind, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_quantity, toJson: RecordWorkResultRequest._write_quantity) required this.quantity, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_ownerOrgId, toJson: RecordWorkResultRequest._write_ownerOrgId) required this.ownerOrgId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_lotId, toJson: RecordWorkResultRequest._write_lotId) required this.lotId, @JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_stockStatusId, toJson: RecordWorkResultRequest._write_stockStatusId) required this.stockStatusId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_sourceLocationId, toJson: RecordWorkResultRequest._write_sourceLocationId) this.sourceLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_destinationLocationId, toJson: RecordWorkResultRequest._write_destinationLocationId) this.destinationLocationId, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_deliveryToOfficeId, toJson: RecordWorkResultRequest._write_deliveryToOfficeId) this.deliveryToOfficeId, @JsonKey(includeIfNull: false) this.containerCode, @JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_reservationId, toJson: RecordWorkResultRequest._write_reservationId) this.reservationId}): super(workKind: workKind, quantity: quantity, ownerOrgId: ownerOrgId, lotId: lotId, stockStatusId: stockStatusId, sourceLocationId: sourceLocationId, destinationLocationId: destinationLocationId, deliveryToOfficeId: deliveryToOfficeId, containerCode: containerCode, reservationId: reservationId);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_workKind, toJson: RecordWorkResultRequest._write_workKind) final  RecordWorkResultRequestWorkKind workKind;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_quantity, toJson: RecordWorkResultRequest._write_quantity) final  int quantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_ownerOrgId, toJson: RecordWorkResultRequest._write_ownerOrgId) final  int ownerOrgId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_lotId, toJson: RecordWorkResultRequest._write_lotId) final  int lotId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_stockStatusId, toJson: RecordWorkResultRequest._write_stockStatusId) final  int stockStatusId;
@override@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_sourceLocationId, toJson: RecordWorkResultRequest._write_sourceLocationId) final  int? sourceLocationId;
@override@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_destinationLocationId, toJson: RecordWorkResultRequest._write_destinationLocationId) final  int? destinationLocationId;
@override@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_deliveryToOfficeId, toJson: RecordWorkResultRequest._write_deliveryToOfficeId) final  int? deliveryToOfficeId;
@override@JsonKey(includeIfNull: false) final  String? containerCode;
@override@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_reservationId, toJson: RecordWorkResultRequest._write_reservationId) final  int? reservationId;

/// Create a copy of RecordWorkResultRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordWorkResultRequestCopyWith<_RecordWorkResultRequest> get copyWith => __$RecordWorkResultRequestCopyWithImpl<_RecordWorkResultRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordWorkResultRequest&&(identical(other.workKind, workKind) || other.workKind == workKind)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.deliveryToOfficeId, deliveryToOfficeId) || other.deliveryToOfficeId == deliveryToOfficeId)&&(identical(other.containerCode, containerCode) || other.containerCode == containerCode)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workKind,quantity,ownerOrgId,lotId,stockStatusId,sourceLocationId,destinationLocationId,deliveryToOfficeId,containerCode,reservationId);
}

@override
String toString() {
    return 'RecordWorkResultRequest(workKind: $workKind, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, deliveryToOfficeId: $deliveryToOfficeId, containerCode: $containerCode, reservationId: $reservationId)';
}


}

/// @nodoc
abstract mixin class _$RecordWorkResultRequestCopyWith<$Res> implements $RecordWorkResultRequestCopyWith<$Res> {
  factory _$RecordWorkResultRequestCopyWith(_RecordWorkResultRequest value, $Res Function(_RecordWorkResultRequest) _then) = __$RecordWorkResultRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_workKind, toJson: RecordWorkResultRequest._write_workKind) RecordWorkResultRequestWorkKind workKind,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_quantity, toJson: RecordWorkResultRequest._write_quantity) int quantity,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_ownerOrgId, toJson: RecordWorkResultRequest._write_ownerOrgId) int ownerOrgId,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_lotId, toJson: RecordWorkResultRequest._write_lotId) int lotId,@JsonKey(required: true, disallowNullValue: true, fromJson: RecordWorkResultRequest._read_stockStatusId, toJson: RecordWorkResultRequest._write_stockStatusId) int stockStatusId,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_sourceLocationId, toJson: RecordWorkResultRequest._write_sourceLocationId) int? sourceLocationId,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_destinationLocationId, toJson: RecordWorkResultRequest._write_destinationLocationId) int? destinationLocationId,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_deliveryToOfficeId, toJson: RecordWorkResultRequest._write_deliveryToOfficeId) int? deliveryToOfficeId,@JsonKey(includeIfNull: false) String? containerCode,@JsonKey(includeIfNull: false, fromJson: RecordWorkResultRequest._read_reservationId, toJson: RecordWorkResultRequest._write_reservationId) int? reservationId
});




}
/// @nodoc
class __$RecordWorkResultRequestCopyWithImpl<$Res>
    implements _$RecordWorkResultRequestCopyWith<$Res> {
  __$RecordWorkResultRequestCopyWithImpl(this._self, this._then);

  final _RecordWorkResultRequest _self;
  final $Res Function(_RecordWorkResultRequest) _then;

/// Create a copy of RecordWorkResultRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workKind = null,Object? quantity = null,Object? ownerOrgId = null,Object? lotId = null,Object? stockStatusId = null,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? deliveryToOfficeId = freezed,Object? containerCode = freezed,Object? reservationId = freezed,}) {
  return _then(_RecordWorkResultRequest(
workKind: null == workKind ? _self.workKind : workKind // ignore: cast_nullable_to_non_nullable
as RecordWorkResultRequestWorkKind,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerCode: freezed == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String?,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
