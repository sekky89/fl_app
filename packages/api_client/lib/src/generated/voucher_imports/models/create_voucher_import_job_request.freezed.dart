// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_voucher_import_job_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateVoucherImportJobRequest {


/// Create a copy of CreateVoucherImportJobRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateVoucherImportJobRequestCopyWith<CreateVoucherImportJobRequest> get copyWith => _$CreateVoucherImportJobRequestCopyWithImpl<CreateVoucherImportJobRequest>(this as CreateVoucherImportJobRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateVoucherImportJobRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateVoucherImportJobRequest&&(identical(other.csvSettingId, _this.csvSettingId) || other.csvSettingId == _this.csvSettingId)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.sourceFormat, _this.sourceFormat) || other.sourceFormat == _this.sourceFormat));
}


@override
int get hashCode {
  final _this = this as CreateVoucherImportJobRequest;
  return Object.hash(runtimeType,_this.csvSettingId,_this.fileName,_this.sourceFormat);
}

@override
String toString() {
  final _this = this as CreateVoucherImportJobRequest;
  return 'CreateVoucherImportJobRequest(csvSettingId: ${_this.csvSettingId}, fileName: ${_this.fileName}, sourceFormat: ${_this.sourceFormat})';
}


}

/// @nodoc
abstract mixin class $CreateVoucherImportJobRequestCopyWith<$Res>  {
  factory $CreateVoucherImportJobRequestCopyWith(CreateVoucherImportJobRequest value, $Res Function(CreateVoucherImportJobRequest) _then) = _$CreateVoucherImportJobRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateVoucherImportJobRequest._read_csvSettingId, toJson: CreateVoucherImportJobRequest._write_csvSettingId) int csvSettingId,@JsonKey(required: true, disallowNullValue: true) String fileName,@JsonKey(includeIfNull: false) String? sourceFormat
});




}
/// @nodoc
class _$CreateVoucherImportJobRequestCopyWithImpl<$Res>
    implements $CreateVoucherImportJobRequestCopyWith<$Res> {
  _$CreateVoucherImportJobRequestCopyWithImpl(this._self, this._then);

  final CreateVoucherImportJobRequest _self;
  final $Res Function(CreateVoucherImportJobRequest) _then;

/// Create a copy of CreateVoucherImportJobRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? csvSettingId = null,Object? fileName = null,Object? sourceFormat = freezed,}) {
  return _then(CreateVoucherImportJobRequest(
csvSettingId: null == csvSettingId ? _self.csvSettingId : csvSettingId // ignore: cast_nullable_to_non_nullable
as int,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sourceFormat: freezed == sourceFormat ? _self.sourceFormat : sourceFormat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateVoucherImportJobRequest].
extension CreateVoucherImportJobRequestPatterns on CreateVoucherImportJobRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateVoucherImportJobRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateVoucherImportJobRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateVoucherImportJobRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherImportJobRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateVoucherImportJobRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateVoucherImportJobRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateVoucherImportJobRequest._read_csvSettingId, toJson: CreateVoucherImportJobRequest._write_csvSettingId)  int csvSettingId, @JsonKey(required: true, disallowNullValue: true)  String fileName, @JsonKey(includeIfNull: false)  String? sourceFormat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateVoucherImportJobRequest() when $default != null:
return $default(_that.csvSettingId,_that.fileName,_that.sourceFormat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateVoucherImportJobRequest._read_csvSettingId, toJson: CreateVoucherImportJobRequest._write_csvSettingId)  int csvSettingId, @JsonKey(required: true, disallowNullValue: true)  String fileName, @JsonKey(includeIfNull: false)  String? sourceFormat)  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherImportJobRequest():
return $default(_that.csvSettingId,_that.fileName,_that.sourceFormat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateVoucherImportJobRequest._read_csvSettingId, toJson: CreateVoucherImportJobRequest._write_csvSettingId)  int csvSettingId, @JsonKey(required: true, disallowNullValue: true)  String fileName, @JsonKey(includeIfNull: false)  String? sourceFormat)?  $default,) {final _that = this;
switch (_that) {
case _CreateVoucherImportJobRequest() when $default != null:
return $default(_that.csvSettingId,_that.fileName,_that.sourceFormat);case _:
  return null;

}
}

}

/// @nodoc


class _CreateVoucherImportJobRequest extends CreateVoucherImportJobRequest {
  const _CreateVoucherImportJobRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: CreateVoucherImportJobRequest._read_csvSettingId, toJson: CreateVoucherImportJobRequest._write_csvSettingId) required this.csvSettingId, @JsonKey(required: true, disallowNullValue: true) required this.fileName, @JsonKey(includeIfNull: false) this.sourceFormat}): super(csvSettingId: csvSettingId, fileName: fileName, sourceFormat: sourceFormat);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: CreateVoucherImportJobRequest._read_csvSettingId, toJson: CreateVoucherImportJobRequest._write_csvSettingId) final  int csvSettingId;
@override@JsonKey(required: true, disallowNullValue: true) final  String fileName;
@override@JsonKey(includeIfNull: false) final  String? sourceFormat;

/// Create a copy of CreateVoucherImportJobRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateVoucherImportJobRequestCopyWith<_CreateVoucherImportJobRequest> get copyWith => __$CreateVoucherImportJobRequestCopyWithImpl<_CreateVoucherImportJobRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateVoucherImportJobRequest&&(identical(other.csvSettingId, csvSettingId) || other.csvSettingId == csvSettingId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sourceFormat, sourceFormat) || other.sourceFormat == sourceFormat));
}


@override
int get hashCode {
    return Object.hash(runtimeType,csvSettingId,fileName,sourceFormat);
}

@override
String toString() {
    return 'CreateVoucherImportJobRequest(csvSettingId: $csvSettingId, fileName: $fileName, sourceFormat: $sourceFormat)';
}


}

/// @nodoc
abstract mixin class _$CreateVoucherImportJobRequestCopyWith<$Res> implements $CreateVoucherImportJobRequestCopyWith<$Res> {
  factory _$CreateVoucherImportJobRequestCopyWith(_CreateVoucherImportJobRequest value, $Res Function(_CreateVoucherImportJobRequest) _then) = __$CreateVoucherImportJobRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateVoucherImportJobRequest._read_csvSettingId, toJson: CreateVoucherImportJobRequest._write_csvSettingId) int csvSettingId,@JsonKey(required: true, disallowNullValue: true) String fileName,@JsonKey(includeIfNull: false) String? sourceFormat
});




}
/// @nodoc
class __$CreateVoucherImportJobRequestCopyWithImpl<$Res>
    implements _$CreateVoucherImportJobRequestCopyWith<$Res> {
  __$CreateVoucherImportJobRequestCopyWithImpl(this._self, this._then);

  final _CreateVoucherImportJobRequest _self;
  final $Res Function(_CreateVoucherImportJobRequest) _then;

/// Create a copy of CreateVoucherImportJobRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? csvSettingId = null,Object? fileName = null,Object? sourceFormat = freezed,}) {
  return _then(_CreateVoucherImportJobRequest(
csvSettingId: null == csvSettingId ? _self.csvSettingId : csvSettingId // ignore: cast_nullable_to_non_nullable
as int,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sourceFormat: freezed == sourceFormat ? _self.sourceFormat : sourceFormat // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
