// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_warehouse_work_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddWarehouseWorkLineRequest {

 String get clientOperationId; int get lineNo; String get ownerPartyId; String get productId; String? get lotId; String? get sourceLocationId; String? get destinationLocationId; PositiveDecimal get plannedQuantity;
/// Create a copy of AddWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddWarehouseWorkLineRequestCopyWith<AddWarehouseWorkLineRequest> get copyWith => _$AddWarehouseWorkLineRequestCopyWithImpl<AddWarehouseWorkLineRequest>(this as AddWarehouseWorkLineRequest, _$identity);

  /// Serializes this AddWarehouseWorkLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddWarehouseWorkLineRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddWarehouseWorkLineRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.lineNo, _this.lineNo) || other.lineNo == _this.lineNo)&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.plannedQuantity, _this.plannedQuantity) || other.plannedQuantity == _this.plannedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddWarehouseWorkLineRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.lineNo,_this.ownerPartyId,_this.productId,_this.lotId,_this.sourceLocationId,_this.destinationLocationId,_this.plannedQuantity);
}

@override
String toString() {
  final _this = this as AddWarehouseWorkLineRequest;
  return 'AddWarehouseWorkLineRequest(clientOperationId: ${_this.clientOperationId}, lineNo: ${_this.lineNo}, ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, lotId: ${_this.lotId}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, plannedQuantity: ${_this.plannedQuantity})';
}


}

/// @nodoc
abstract mixin class $AddWarehouseWorkLineRequestCopyWith<$Res>  {
  factory $AddWarehouseWorkLineRequestCopyWith(AddWarehouseWorkLineRequest value, $Res Function(AddWarehouseWorkLineRequest) _then) = _$AddWarehouseWorkLineRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, int lineNo, String ownerPartyId, String productId, String? lotId, String? sourceLocationId, String? destinationLocationId, PositiveDecimal plannedQuantity
});




}
/// @nodoc
class _$AddWarehouseWorkLineRequestCopyWithImpl<$Res>
    implements $AddWarehouseWorkLineRequestCopyWith<$Res> {
  _$AddWarehouseWorkLineRequestCopyWithImpl(this._self, this._then);

  final AddWarehouseWorkLineRequest _self;
  final $Res Function(AddWarehouseWorkLineRequest) _then;

/// Create a copy of AddWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? plannedQuantity = null,}) {
  return _then(AddWarehouseWorkLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as String?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as String?,plannedQuantity: null == plannedQuantity ? _self.plannedQuantity : plannedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [AddWarehouseWorkLineRequest].
extension AddWarehouseWorkLineRequestPatterns on AddWarehouseWorkLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddWarehouseWorkLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddWarehouseWorkLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddWarehouseWorkLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _AddWarehouseWorkLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddWarehouseWorkLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AddWarehouseWorkLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  int lineNo,  String ownerPartyId,  String productId,  String? lotId,  String? sourceLocationId,  String? destinationLocationId,  PositiveDecimal plannedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddWarehouseWorkLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.lotId,_that.sourceLocationId,_that.destinationLocationId,_that.plannedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  int lineNo,  String ownerPartyId,  String productId,  String? lotId,  String? sourceLocationId,  String? destinationLocationId,  PositiveDecimal plannedQuantity)  $default,) {final _that = this;
switch (_that) {
case _AddWarehouseWorkLineRequest():
return $default(_that.clientOperationId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.lotId,_that.sourceLocationId,_that.destinationLocationId,_that.plannedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  int lineNo,  String ownerPartyId,  String productId,  String? lotId,  String? sourceLocationId,  String? destinationLocationId,  PositiveDecimal plannedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _AddWarehouseWorkLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.lotId,_that.sourceLocationId,_that.destinationLocationId,_that.plannedQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddWarehouseWorkLineRequest implements AddWarehouseWorkLineRequest {
  const _AddWarehouseWorkLineRequest({required this.clientOperationId, required this.lineNo, required this.ownerPartyId, required this.productId, required this.lotId, required this.sourceLocationId, required this.destinationLocationId, required this.plannedQuantity});
  factory _AddWarehouseWorkLineRequest.fromJson(Map<String, dynamic> json) => _$AddWarehouseWorkLineRequestFromJson(json);

@override final  String clientOperationId;
@override final  int lineNo;
@override final  String ownerPartyId;
@override final  String productId;
@override final  String? lotId;
@override final  String? sourceLocationId;
@override final  String? destinationLocationId;
@override final  PositiveDecimal plannedQuantity;

/// Create a copy of AddWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddWarehouseWorkLineRequestCopyWith<_AddWarehouseWorkLineRequest> get copyWith => __$AddWarehouseWorkLineRequestCopyWithImpl<_AddWarehouseWorkLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddWarehouseWorkLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddWarehouseWorkLineRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.lineNo, lineNo) || other.lineNo == lineNo)&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.plannedQuantity, plannedQuantity) || other.plannedQuantity == plannedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,lineNo,ownerPartyId,productId,lotId,sourceLocationId,destinationLocationId,plannedQuantity);
}

@override
String toString() {
    return 'AddWarehouseWorkLineRequest(clientOperationId: $clientOperationId, lineNo: $lineNo, ownerPartyId: $ownerPartyId, productId: $productId, lotId: $lotId, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, plannedQuantity: $plannedQuantity)';
}


}

/// @nodoc
abstract mixin class _$AddWarehouseWorkLineRequestCopyWith<$Res> implements $AddWarehouseWorkLineRequestCopyWith<$Res> {
  factory _$AddWarehouseWorkLineRequestCopyWith(_AddWarehouseWorkLineRequest value, $Res Function(_AddWarehouseWorkLineRequest) _then) = __$AddWarehouseWorkLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, int lineNo, String ownerPartyId, String productId, String? lotId, String? sourceLocationId, String? destinationLocationId, PositiveDecimal plannedQuantity
});




}
/// @nodoc
class __$AddWarehouseWorkLineRequestCopyWithImpl<$Res>
    implements _$AddWarehouseWorkLineRequestCopyWith<$Res> {
  __$AddWarehouseWorkLineRequestCopyWithImpl(this._self, this._then);

  final _AddWarehouseWorkLineRequest _self;
  final $Res Function(_AddWarehouseWorkLineRequest) _then;

/// Create a copy of AddWarehouseWorkLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? plannedQuantity = null,}) {
  return _then(_AddWarehouseWorkLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as String?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as String?,plannedQuantity: null == plannedQuantity ? _self.plannedQuantity : plannedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}


}

// dart format on
