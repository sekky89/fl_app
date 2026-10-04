// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_business_document_line_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddBusinessDocumentLineRequest {

 String get clientOperationId; int get lineNo; String get ownerPartyId; String get productId; PositiveDecimal get quantity;
/// Create a copy of AddBusinessDocumentLineRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddBusinessDocumentLineRequestCopyWith<AddBusinessDocumentLineRequest> get copyWith => _$AddBusinessDocumentLineRequestCopyWithImpl<AddBusinessDocumentLineRequest>(this as AddBusinessDocumentLineRequest, _$identity);

  /// Serializes this AddBusinessDocumentLineRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddBusinessDocumentLineRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddBusinessDocumentLineRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.lineNo, _this.lineNo) || other.lineNo == _this.lineNo)&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddBusinessDocumentLineRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.lineNo,_this.ownerPartyId,_this.productId,_this.quantity);
}

@override
String toString() {
  final _this = this as AddBusinessDocumentLineRequest;
  return 'AddBusinessDocumentLineRequest(clientOperationId: ${_this.clientOperationId}, lineNo: ${_this.lineNo}, ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $AddBusinessDocumentLineRequestCopyWith<$Res>  {
  factory $AddBusinessDocumentLineRequestCopyWith(AddBusinessDocumentLineRequest value, $Res Function(AddBusinessDocumentLineRequest) _then) = _$AddBusinessDocumentLineRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, int lineNo, String ownerPartyId, String productId, PositiveDecimal quantity
});




}
/// @nodoc
class _$AddBusinessDocumentLineRequestCopyWithImpl<$Res>
    implements $AddBusinessDocumentLineRequestCopyWith<$Res> {
  _$AddBusinessDocumentLineRequestCopyWithImpl(this._self, this._then);

  final AddBusinessDocumentLineRequest _self;
  final $Res Function(AddBusinessDocumentLineRequest) _then;

/// Create a copy of AddBusinessDocumentLineRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? quantity = null,}) {
  return _then(AddBusinessDocumentLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [AddBusinessDocumentLineRequest].
extension AddBusinessDocumentLineRequestPatterns on AddBusinessDocumentLineRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddBusinessDocumentLineRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddBusinessDocumentLineRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddBusinessDocumentLineRequest value)  $default,){
final _that = this;
switch (_that) {
case _AddBusinessDocumentLineRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddBusinessDocumentLineRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AddBusinessDocumentLineRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  int lineNo,  String ownerPartyId,  String productId,  PositiveDecimal quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddBusinessDocumentLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  int lineNo,  String ownerPartyId,  String productId,  PositiveDecimal quantity)  $default,) {final _that = this;
switch (_that) {
case _AddBusinessDocumentLineRequest():
return $default(_that.clientOperationId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  int lineNo,  String ownerPartyId,  String productId,  PositiveDecimal quantity)?  $default,) {final _that = this;
switch (_that) {
case _AddBusinessDocumentLineRequest() when $default != null:
return $default(_that.clientOperationId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddBusinessDocumentLineRequest implements AddBusinessDocumentLineRequest {
  const _AddBusinessDocumentLineRequest({required this.clientOperationId, required this.lineNo, required this.ownerPartyId, required this.productId, required this.quantity});
  factory _AddBusinessDocumentLineRequest.fromJson(Map<String, dynamic> json) => _$AddBusinessDocumentLineRequestFromJson(json);

@override final  String clientOperationId;
@override final  int lineNo;
@override final  String ownerPartyId;
@override final  String productId;
@override final  PositiveDecimal quantity;

/// Create a copy of AddBusinessDocumentLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddBusinessDocumentLineRequestCopyWith<_AddBusinessDocumentLineRequest> get copyWith => __$AddBusinessDocumentLineRequestCopyWithImpl<_AddBusinessDocumentLineRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddBusinessDocumentLineRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddBusinessDocumentLineRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.lineNo, lineNo) || other.lineNo == lineNo)&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,lineNo,ownerPartyId,productId,quantity);
}

@override
String toString() {
    return 'AddBusinessDocumentLineRequest(clientOperationId: $clientOperationId, lineNo: $lineNo, ownerPartyId: $ownerPartyId, productId: $productId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$AddBusinessDocumentLineRequestCopyWith<$Res> implements $AddBusinessDocumentLineRequestCopyWith<$Res> {
  factory _$AddBusinessDocumentLineRequestCopyWith(_AddBusinessDocumentLineRequest value, $Res Function(_AddBusinessDocumentLineRequest) _then) = __$AddBusinessDocumentLineRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, int lineNo, String ownerPartyId, String productId, PositiveDecimal quantity
});




}
/// @nodoc
class __$AddBusinessDocumentLineRequestCopyWithImpl<$Res>
    implements _$AddBusinessDocumentLineRequestCopyWith<$Res> {
  __$AddBusinessDocumentLineRequestCopyWithImpl(this._self, this._then);

  final _AddBusinessDocumentLineRequest _self;
  final $Res Function(_AddBusinessDocumentLineRequest) _then;

/// Create a copy of AddBusinessDocumentLineRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? quantity = null,}) {
  return _then(_AddBusinessDocumentLineRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}


}

// dart format on
