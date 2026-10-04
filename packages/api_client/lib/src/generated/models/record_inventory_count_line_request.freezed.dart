// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record_inventory_count_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecordInventoryCountLineRequest {

 String get clientOperationId; String get ownerPartyId; String get productId; String? get lotId; String get locationId; NonnegativeDecimal get countedQuantity;
/// Create a copy of RecordInventoryCountLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordInventoryCountLineRequestCopyWith<RecordInventoryCountLineRequest> get copyWith => _$RecordInventoryCountLineRequestCopyWithImpl<RecordInventoryCountLineRequest>(this as RecordInventoryCountLineRequest, _$identity);

  /// Serializes this RecordInventoryCountLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RecordInventoryCountLineRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordInventoryCountLineRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.countedQuantity, _this.countedQuantity) || other.countedQuantity == _this.countedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RecordInventoryCountLineRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.ownerPartyId,_this.productId,_this.lotId,_this.locationId,_this.countedQuantity);
}

@override
String toString() {
  final _this = this as RecordInventoryCountLineRequest;
  return 'RecordInventoryCountLineRequest(clientOperationId: ${_this.clientOperationId}, ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, lotId: ${_this.lotId}, locationId: ${_this.locationId}, countedQuantity: ${_this.countedQuantity})';
}


}

/// @nodoc
abstract mixin class $RecordInventoryCountLineRequestCopyWith<$Res>  {
  factory $RecordInventoryCountLineRequestCopyWith(RecordInventoryCountLineRequest value, $Res Function(RecordInventoryCountLineRequest) _then) = _$RecordInventoryCountLineRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, String ownerPartyId, String productId, String? lotId, String locationId, NonnegativeDecimal countedQuantity
});




}
/// @nodoc
class _$RecordInventoryCountLineRequestCopyWithImpl<$Res>
    implements $RecordInventoryCountLineRequestCopyWith<$Res> {
  _$RecordInventoryCountLineRequestCopyWithImpl(this._self, this._then);

  final RecordInventoryCountLineRequest _self;
  final $Res Function(RecordInventoryCountLineRequest) _then;

/// Create a copy of RecordInventoryCountLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = null,Object? countedQuantity = null,}) {
  return _then(RecordInventoryCountLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,countedQuantity: null == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as NonnegativeDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordInventoryCountLineRequest].
extension RecordInventoryCountLineRequestPatterns on RecordInventoryCountLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordInventoryCountLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordInventoryCountLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordInventoryCountLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _RecordInventoryCountLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordInventoryCountLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _RecordInventoryCountLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  String ownerPartyId,  String productId,  String? lotId,  String locationId,  NonnegativeDecimal countedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordInventoryCountLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.countedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  String ownerPartyId,  String productId,  String? lotId,  String locationId,  NonnegativeDecimal countedQuantity)  $default,) {final _that = this;
switch (_that) {
case _RecordInventoryCountLineRequest():
return $default(_that.clientOperationId,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.countedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  String ownerPartyId,  String productId,  String? lotId,  String locationId,  NonnegativeDecimal countedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _RecordInventoryCountLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.ownerPartyId,_that.productId,_that.lotId,_that.locationId,_that.countedQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecordInventoryCountLineRequest implements RecordInventoryCountLineRequest {
  const _RecordInventoryCountLineRequest({required this.clientOperationId, required this.ownerPartyId, required this.productId, required this.lotId, required this.locationId, required this.countedQuantity});
  factory _RecordInventoryCountLineRequest.fromJson(Map<String, dynamic> json) => _$RecordInventoryCountLineRequestFromJson(json);

@override final  String clientOperationId;
@override final  String ownerPartyId;
@override final  String productId;
@override final  String? lotId;
@override final  String locationId;
@override final  NonnegativeDecimal countedQuantity;

/// Create a copy of RecordInventoryCountLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordInventoryCountLineRequestCopyWith<_RecordInventoryCountLineRequest> get copyWith => __$RecordInventoryCountLineRequestCopyWithImpl<_RecordInventoryCountLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecordInventoryCountLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordInventoryCountLineRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.countedQuantity, countedQuantity) || other.countedQuantity == countedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,ownerPartyId,productId,lotId,locationId,countedQuantity);
}

@override
String toString() {
    return 'RecordInventoryCountLineRequest(clientOperationId: $clientOperationId, ownerPartyId: $ownerPartyId, productId: $productId, lotId: $lotId, locationId: $locationId, countedQuantity: $countedQuantity)';
}


}

/// @nodoc
abstract mixin class _$RecordInventoryCountLineRequestCopyWith<$Res> implements $RecordInventoryCountLineRequestCopyWith<$Res> {
  factory _$RecordInventoryCountLineRequestCopyWith(_RecordInventoryCountLineRequest value, $Res Function(_RecordInventoryCountLineRequest) _then) = __$RecordInventoryCountLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, String ownerPartyId, String productId, String? lotId, String locationId, NonnegativeDecimal countedQuantity
});




}
/// @nodoc
class __$RecordInventoryCountLineRequestCopyWithImpl<$Res>
    implements _$RecordInventoryCountLineRequestCopyWith<$Res> {
  __$RecordInventoryCountLineRequestCopyWithImpl(this._self, this._then);

  final _RecordInventoryCountLineRequest _self;
  final $Res Function(_RecordInventoryCountLineRequest) _then;

/// Create a copy of RecordInventoryCountLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? locationId = null,Object? countedQuantity = null,}) {
  return _then(_RecordInventoryCountLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as String,countedQuantity: null == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as NonnegativeDecimal,
  ));
}


}

// dart format on
