// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issue_business_document_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IssueBusinessDocumentRequest {

 String get clientOperationId;
/// Create a copy of IssueBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssueBusinessDocumentRequestCopyWith<IssueBusinessDocumentRequest> get copyWith => _$IssueBusinessDocumentRequestCopyWithImpl<IssueBusinessDocumentRequest>(this as IssueBusinessDocumentRequest, _$identity);

  /// Serializes this IssueBusinessDocumentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IssueBusinessDocumentRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssueBusinessDocumentRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IssueBusinessDocumentRequest;
  return Object.hash(runtimeType,_this.clientOperationId);
}

@override
String toString() {
  final _this = this as IssueBusinessDocumentRequest;
  return 'IssueBusinessDocumentRequest(clientOperationId: ${_this.clientOperationId})';
}


}

/// @nodoc
abstract mixin class $IssueBusinessDocumentRequestCopyWith<$Res>  {
  factory $IssueBusinessDocumentRequestCopyWith(IssueBusinessDocumentRequest value, $Res Function(IssueBusinessDocumentRequest) _then) = _$IssueBusinessDocumentRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId
});




}
/// @nodoc
class _$IssueBusinessDocumentRequestCopyWithImpl<$Res>
    implements $IssueBusinessDocumentRequestCopyWith<$Res> {
  _$IssueBusinessDocumentRequestCopyWithImpl(this._self, this._then);

  final IssueBusinessDocumentRequest _self;
  final $Res Function(IssueBusinessDocumentRequest) _then;

/// Create a copy of IssueBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,}) {
  return _then(IssueBusinessDocumentRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [IssueBusinessDocumentRequest].
extension IssueBusinessDocumentRequestPatterns on IssueBusinessDocumentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssueBusinessDocumentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssueBusinessDocumentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssueBusinessDocumentRequest value)  $default,){
final _that = this;
switch (_that) {
case _IssueBusinessDocumentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssueBusinessDocumentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _IssueBusinessDocumentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssueBusinessDocumentRequest() when $default != null:
return $default(_that.clientOperationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId)  $default,) {final _that = this;
switch (_that) {
case _IssueBusinessDocumentRequest():
return $default(_that.clientOperationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId)?  $default,) {final _that = this;
switch (_that) {
case _IssueBusinessDocumentRequest() when $default != null:
return $default(_that.clientOperationId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssueBusinessDocumentRequest implements IssueBusinessDocumentRequest {
  const _IssueBusinessDocumentRequest({required this.clientOperationId});
  factory _IssueBusinessDocumentRequest.fromJson(Map<String, dynamic> json) => _$IssueBusinessDocumentRequestFromJson(json);

@override final  String clientOperationId;

/// Create a copy of IssueBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssueBusinessDocumentRequestCopyWith<_IssueBusinessDocumentRequest> get copyWith => __$IssueBusinessDocumentRequestCopyWithImpl<_IssueBusinessDocumentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssueBusinessDocumentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssueBusinessDocumentRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId);
}

@override
String toString() {
    return 'IssueBusinessDocumentRequest(clientOperationId: $clientOperationId)';
}


}

/// @nodoc
abstract mixin class _$IssueBusinessDocumentRequestCopyWith<$Res> implements $IssueBusinessDocumentRequestCopyWith<$Res> {
  factory _$IssueBusinessDocumentRequestCopyWith(_IssueBusinessDocumentRequest value, $Res Function(_IssueBusinessDocumentRequest) _then) = __$IssueBusinessDocumentRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId
});




}
/// @nodoc
class __$IssueBusinessDocumentRequestCopyWithImpl<$Res>
    implements _$IssueBusinessDocumentRequestCopyWith<$Res> {
  __$IssueBusinessDocumentRequestCopyWithImpl(this._self, this._then);

  final _IssueBusinessDocumentRequest _self;
  final $Res Function(_IssueBusinessDocumentRequest) _then;

/// Create a copy of IssueBusinessDocumentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,}) {
  return _then(_IssueBusinessDocumentRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
