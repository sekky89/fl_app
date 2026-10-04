// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_business_document_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateBusinessDocumentRequest {

 String get clientOperationId; CreateBusinessDocumentRequestType get type; String? get issuerSiteId; String? get counterpartySiteId;
/// Create a copy of CreateBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateBusinessDocumentRequestCopyWith<CreateBusinessDocumentRequest> get copyWith => _$CreateBusinessDocumentRequestCopyWithImpl<CreateBusinessDocumentRequest>(this as CreateBusinessDocumentRequest, _$identity);

  /// Serializes this CreateBusinessDocumentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateBusinessDocumentRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateBusinessDocumentRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.issuerSiteId, _this.issuerSiteId) || other.issuerSiteId == _this.issuerSiteId)&&(identical(other.counterpartySiteId, _this.counterpartySiteId) || other.counterpartySiteId == _this.counterpartySiteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateBusinessDocumentRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.type,_this.issuerSiteId,_this.counterpartySiteId);
}

@override
String toString() {
  final _this = this as CreateBusinessDocumentRequest;
  return 'CreateBusinessDocumentRequest(clientOperationId: ${_this.clientOperationId}, type: ${_this.type}, issuerSiteId: ${_this.issuerSiteId}, counterpartySiteId: ${_this.counterpartySiteId})';
}


}

/// @nodoc
abstract mixin class $CreateBusinessDocumentRequestCopyWith<$Res>  {
  factory $CreateBusinessDocumentRequestCopyWith(CreateBusinessDocumentRequest value, $Res Function(CreateBusinessDocumentRequest) _then) = _$CreateBusinessDocumentRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, CreateBusinessDocumentRequestType type, String? issuerSiteId, String? counterpartySiteId
});




}
/// @nodoc
class _$CreateBusinessDocumentRequestCopyWithImpl<$Res>
    implements $CreateBusinessDocumentRequestCopyWith<$Res> {
  _$CreateBusinessDocumentRequestCopyWithImpl(this._self, this._then);

  final CreateBusinessDocumentRequest _self;
  final $Res Function(CreateBusinessDocumentRequest) _then;

/// Create a copy of CreateBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? type = null,Object? issuerSiteId = freezed,Object? counterpartySiteId = freezed,}) {
  return _then(CreateBusinessDocumentRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CreateBusinessDocumentRequestType,issuerSiteId: freezed == issuerSiteId ? _self.issuerSiteId : issuerSiteId // ignore: cast_nullable_to_non_nullable
as String?,counterpartySiteId: freezed == counterpartySiteId ? _self.counterpartySiteId : counterpartySiteId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateBusinessDocumentRequest].
extension CreateBusinessDocumentRequestPatterns on CreateBusinessDocumentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateBusinessDocumentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateBusinessDocumentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateBusinessDocumentRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateBusinessDocumentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateBusinessDocumentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateBusinessDocumentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  CreateBusinessDocumentRequestType type,  String? issuerSiteId,  String? counterpartySiteId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateBusinessDocumentRequest() when $default != null:
return $default(_that.clientOperationId,_that.type,_that.issuerSiteId,_that.counterpartySiteId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  CreateBusinessDocumentRequestType type,  String? issuerSiteId,  String? counterpartySiteId)  $default,) {final _that = this;
switch (_that) {
case _CreateBusinessDocumentRequest():
return $default(_that.clientOperationId,_that.type,_that.issuerSiteId,_that.counterpartySiteId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  CreateBusinessDocumentRequestType type,  String? issuerSiteId,  String? counterpartySiteId)?  $default,) {final _that = this;
switch (_that) {
case _CreateBusinessDocumentRequest() when $default != null:
return $default(_that.clientOperationId,_that.type,_that.issuerSiteId,_that.counterpartySiteId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateBusinessDocumentRequest implements CreateBusinessDocumentRequest {
  const _CreateBusinessDocumentRequest({required this.clientOperationId, required this.type, required this.issuerSiteId, required this.counterpartySiteId});
  factory _CreateBusinessDocumentRequest.fromJson(Map<String, dynamic> json) => _$CreateBusinessDocumentRequestFromJson(json);

@override final  String clientOperationId;
@override final  CreateBusinessDocumentRequestType type;
@override final  String? issuerSiteId;
@override final  String? counterpartySiteId;

/// Create a copy of CreateBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateBusinessDocumentRequestCopyWith<_CreateBusinessDocumentRequest> get copyWith => __$CreateBusinessDocumentRequestCopyWithImpl<_CreateBusinessDocumentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateBusinessDocumentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateBusinessDocumentRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.issuerSiteId, issuerSiteId) || other.issuerSiteId == issuerSiteId)&&(identical(other.counterpartySiteId, counterpartySiteId) || other.counterpartySiteId == counterpartySiteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,type,issuerSiteId,counterpartySiteId);
}

@override
String toString() {
    return 'CreateBusinessDocumentRequest(clientOperationId: $clientOperationId, type: $type, issuerSiteId: $issuerSiteId, counterpartySiteId: $counterpartySiteId)';
}


}

/// @nodoc
abstract mixin class _$CreateBusinessDocumentRequestCopyWith<$Res> implements $CreateBusinessDocumentRequestCopyWith<$Res> {
  factory _$CreateBusinessDocumentRequestCopyWith(_CreateBusinessDocumentRequest value, $Res Function(_CreateBusinessDocumentRequest) _then) = __$CreateBusinessDocumentRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, CreateBusinessDocumentRequestType type, String? issuerSiteId, String? counterpartySiteId
});




}
/// @nodoc
class __$CreateBusinessDocumentRequestCopyWithImpl<$Res>
    implements _$CreateBusinessDocumentRequestCopyWith<$Res> {
  __$CreateBusinessDocumentRequestCopyWithImpl(this._self, this._then);

  final _CreateBusinessDocumentRequest _self;
  final $Res Function(_CreateBusinessDocumentRequest) _then;

/// Create a copy of CreateBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? type = null,Object? issuerSiteId = freezed,Object? counterpartySiteId = freezed,}) {
  return _then(_CreateBusinessDocumentRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CreateBusinessDocumentRequestType,issuerSiteId: freezed == issuerSiteId ? _self.issuerSiteId : issuerSiteId // ignore: cast_nullable_to_non_nullable
as String?,counterpartySiteId: freezed == counterpartySiteId ? _self.counterpartySiteId : counterpartySiteId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
