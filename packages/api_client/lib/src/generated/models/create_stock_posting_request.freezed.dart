// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_stock_posting_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateStockPostingRequest {

 String get clientOperationId; CreateStockPostingRequestPostingType get postingType; List<StockPostingLine> get lines; String? get reversesPostingId;
/// Create a copy of CreateStockPostingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateStockPostingRequestCopyWith<CreateStockPostingRequest> get copyWith => _$CreateStockPostingRequestCopyWithImpl<CreateStockPostingRequest>(this as CreateStockPostingRequest, _$identity);

  /// Serializes this CreateStockPostingRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateStockPostingRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateStockPostingRequest&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.postingType, _this.postingType) || other.postingType == _this.postingType)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.reversesPostingId, _this.reversesPostingId) || other.reversesPostingId == _this.reversesPostingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateStockPostingRequest;
  return Object.hash(runtimeType,_this.clientOperationId,_this.postingType,const DeepCollectionEquality().hash(_this.lines),_this.reversesPostingId);
}

@override
String toString() {
  final _this = this as CreateStockPostingRequest;
  return 'CreateStockPostingRequest(clientOperationId: ${_this.clientOperationId}, postingType: ${_this.postingType}, lines: ${_this.lines}, reversesPostingId: ${_this.reversesPostingId})';
}


}

/// @nodoc
abstract mixin class $CreateStockPostingRequestCopyWith<$Res>  {
  factory $CreateStockPostingRequestCopyWith(CreateStockPostingRequest value, $Res Function(CreateStockPostingRequest) _then) = _$CreateStockPostingRequestCopyWithImpl;
@useResult
$Res call({
 String clientOperationId, CreateStockPostingRequestPostingType postingType, List<StockPostingLine> lines, String? reversesPostingId
});




}
/// @nodoc
class _$CreateStockPostingRequestCopyWithImpl<$Res>
    implements $CreateStockPostingRequestCopyWith<$Res> {
  _$CreateStockPostingRequestCopyWithImpl(this._self, this._then);

  final CreateStockPostingRequest _self;
  final $Res Function(CreateStockPostingRequest) _then;

/// Create a copy of CreateStockPostingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clientOperationId = null,Object? postingType = null,Object? lines = null,Object? reversesPostingId = freezed,}) {
  return _then(CreateStockPostingRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,postingType: null == postingType ? _self.postingType : postingType // ignore: cast_nullable_to_non_nullable
as CreateStockPostingRequestPostingType,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockPostingLine>,reversesPostingId: freezed == reversesPostingId ? _self.reversesPostingId : reversesPostingId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateStockPostingRequest].
extension CreateStockPostingRequestPatterns on CreateStockPostingRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateStockPostingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateStockPostingRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateStockPostingRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateStockPostingRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateStockPostingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateStockPostingRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String clientOperationId,  CreateStockPostingRequestPostingType postingType,  List<StockPostingLine> lines,  String? reversesPostingId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateStockPostingRequest() when $default != null:
return $default(_that.clientOperationId,_that.postingType,_that.lines,_that.reversesPostingId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String clientOperationId,  CreateStockPostingRequestPostingType postingType,  List<StockPostingLine> lines,  String? reversesPostingId)  $default,) {final _that = this;
switch (_that) {
case _CreateStockPostingRequest():
return $default(_that.clientOperationId,_that.postingType,_that.lines,_that.reversesPostingId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String clientOperationId,  CreateStockPostingRequestPostingType postingType,  List<StockPostingLine> lines,  String? reversesPostingId)?  $default,) {final _that = this;
switch (_that) {
case _CreateStockPostingRequest() when $default != null:
return $default(_that.clientOperationId,_that.postingType,_that.lines,_that.reversesPostingId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateStockPostingRequest implements CreateStockPostingRequest {
  const _CreateStockPostingRequest({required this.clientOperationId, required this.postingType, required  List<StockPostingLine> lines, this.reversesPostingId}): _lines = lines;
  factory _CreateStockPostingRequest.fromJson(Map<String, dynamic> json) => _$CreateStockPostingRequestFromJson(json);

@override final  String clientOperationId;
@override final  CreateStockPostingRequestPostingType postingType;
 final  List<StockPostingLine> _lines;
@override List<StockPostingLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  String? reversesPostingId;

/// Create a copy of CreateStockPostingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateStockPostingRequestCopyWith<_CreateStockPostingRequest> get copyWith => __$CreateStockPostingRequestCopyWithImpl<_CreateStockPostingRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateStockPostingRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateStockPostingRequest&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.postingType, postingType) || other.postingType == postingType)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.reversesPostingId, reversesPostingId) || other.reversesPostingId == reversesPostingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clientOperationId,postingType,const DeepCollectionEquality().hash(_lines),reversesPostingId);
}

@override
String toString() {
    return 'CreateStockPostingRequest(clientOperationId: $clientOperationId, postingType: $postingType, lines: $lines, reversesPostingId: $reversesPostingId)';
}


}

/// @nodoc
abstract mixin class _$CreateStockPostingRequestCopyWith<$Res> implements $CreateStockPostingRequestCopyWith<$Res> {
  factory _$CreateStockPostingRequestCopyWith(_CreateStockPostingRequest value, $Res Function(_CreateStockPostingRequest) _then) = __$CreateStockPostingRequestCopyWithImpl;
@override @useResult
$Res call({
 String clientOperationId, CreateStockPostingRequestPostingType postingType, List<StockPostingLine> lines, String? reversesPostingId
});




}
/// @nodoc
class __$CreateStockPostingRequestCopyWithImpl<$Res>
    implements _$CreateStockPostingRequestCopyWith<$Res> {
  __$CreateStockPostingRequestCopyWithImpl(this._self, this._then);

  final _CreateStockPostingRequest _self;
  final $Res Function(_CreateStockPostingRequest) _then;

/// Create a copy of CreateStockPostingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clientOperationId = null,Object? postingType = null,Object? lines = null,Object? reversesPostingId = freezed,}) {
  return _then(_CreateStockPostingRequest(
clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,postingType: null == postingType ? _self.postingType : postingType // ignore: cast_nullable_to_non_nullable
as CreateStockPostingRequestPostingType,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockPostingLine>,reversesPostingId: freezed == reversesPostingId ? _self.reversesPostingId : reversesPostingId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
