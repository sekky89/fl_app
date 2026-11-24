// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voucher_import_job.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VoucherImportJob {


/// Create a copy of VoucherImportJob
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VoucherImportJobCopyWith<VoucherImportJob> get copyWith => _$VoucherImportJobCopyWithImpl<VoucherImportJob>(this as VoucherImportJob, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VoucherImportJob;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VoucherImportJob&&(identical(other.jobId, _this.jobId) || other.jobId == _this.jobId)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.sourceFormat, _this.sourceFormat) || other.sourceFormat == _this.sourceFormat)&&(identical(other.objectKey, _this.objectKey) || other.objectKey == _this.objectKey)&&(identical(other.csvSettingId, _this.csvSettingId) || other.csvSettingId == _this.csvSettingId)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&(identical(other.errorCode, _this.errorCode) || other.errorCode == _this.errorCode)&&(identical(other.processedRecordCount, _this.processedRecordCount) || other.processedRecordCount == _this.processedRecordCount)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as VoucherImportJob;
  return Object.hash(runtimeType,_this.jobId,_this.fileName,_this.sourceFormat,_this.objectKey,_this.csvSettingId,_this.voucherType,_this.errorCode,_this.processedRecordCount,_this.state,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as VoucherImportJob;
  return 'VoucherImportJob(jobId: ${_this.jobId}, fileName: ${_this.fileName}, sourceFormat: ${_this.sourceFormat}, objectKey: ${_this.objectKey}, csvSettingId: ${_this.csvSettingId}, voucherType: ${_this.voucherType}, errorCode: ${_this.errorCode}, processedRecordCount: ${_this.processedRecordCount}, state: ${_this.state}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $VoucherImportJobCopyWith<$Res>  {
  factory $VoucherImportJobCopyWith(VoucherImportJob value, $Res Function(VoucherImportJob) _then) = _$VoucherImportJobCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_jobId, toJson: VoucherImportJob._write_jobId) int jobId,@JsonKey(required: true, disallowNullValue: true) String fileName,@JsonKey(required: true) String? sourceFormat,@JsonKey(required: true, disallowNullValue: true) String objectKey,@JsonKey(required: true, fromJson: VoucherImportJob._read_csvSettingId, toJson: VoucherImportJob._write_csvSettingId) int? csvSettingId,@JsonKey(required: true) String? voucherType,@JsonKey(required: true) String? errorCode,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_processedRecordCount, toJson: VoucherImportJob._write_processedRecordCount) int processedRecordCount,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_state, toJson: VoucherImportJob._write_state) VoucherImportJobState state,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_createdAt, toJson: VoucherImportJob._write_createdAt) DateTime createdAt,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_updatedAt, toJson: VoucherImportJob._write_updatedAt) DateTime updatedAt
});




}
/// @nodoc
class _$VoucherImportJobCopyWithImpl<$Res>
    implements $VoucherImportJobCopyWith<$Res> {
  _$VoucherImportJobCopyWithImpl(this._self, this._then);

  final VoucherImportJob _self;
  final $Res Function(VoucherImportJob) _then;

/// Create a copy of VoucherImportJob
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jobId = null,Object? fileName = null,Object? sourceFormat = freezed,Object? objectKey = null,Object? csvSettingId = freezed,Object? voucherType = freezed,Object? errorCode = freezed,Object? processedRecordCount = null,Object? state = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(VoucherImportJob(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as int,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sourceFormat: freezed == sourceFormat ? _self.sourceFormat : sourceFormat // ignore: cast_nullable_to_non_nullable
as String?,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,csvSettingId: freezed == csvSettingId ? _self.csvSettingId : csvSettingId // ignore: cast_nullable_to_non_nullable
as int?,voucherType: freezed == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,processedRecordCount: null == processedRecordCount ? _self.processedRecordCount : processedRecordCount // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as VoucherImportJobState,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VoucherImportJob].
extension VoucherImportJobPatterns on VoucherImportJob {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VoucherImportJob value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VoucherImportJob() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VoucherImportJob value)  $default,){
final _that = this;
switch (_that) {
case _VoucherImportJob():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VoucherImportJob value)?  $default,){
final _that = this;
switch (_that) {
case _VoucherImportJob() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_jobId, toJson: VoucherImportJob._write_jobId)  int jobId, @JsonKey(required: true, disallowNullValue: true)  String fileName, @JsonKey(required: true)  String? sourceFormat, @JsonKey(required: true, disallowNullValue: true)  String objectKey, @JsonKey(required: true, fromJson: VoucherImportJob._read_csvSettingId, toJson: VoucherImportJob._write_csvSettingId)  int? csvSettingId, @JsonKey(required: true)  String? voucherType, @JsonKey(required: true)  String? errorCode, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_processedRecordCount, toJson: VoucherImportJob._write_processedRecordCount)  int processedRecordCount, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_state, toJson: VoucherImportJob._write_state)  VoucherImportJobState state, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_createdAt, toJson: VoucherImportJob._write_createdAt)  DateTime createdAt, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_updatedAt, toJson: VoucherImportJob._write_updatedAt)  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VoucherImportJob() when $default != null:
return $default(_that.jobId,_that.fileName,_that.sourceFormat,_that.objectKey,_that.csvSettingId,_that.voucherType,_that.errorCode,_that.processedRecordCount,_that.state,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_jobId, toJson: VoucherImportJob._write_jobId)  int jobId, @JsonKey(required: true, disallowNullValue: true)  String fileName, @JsonKey(required: true)  String? sourceFormat, @JsonKey(required: true, disallowNullValue: true)  String objectKey, @JsonKey(required: true, fromJson: VoucherImportJob._read_csvSettingId, toJson: VoucherImportJob._write_csvSettingId)  int? csvSettingId, @JsonKey(required: true)  String? voucherType, @JsonKey(required: true)  String? errorCode, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_processedRecordCount, toJson: VoucherImportJob._write_processedRecordCount)  int processedRecordCount, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_state, toJson: VoucherImportJob._write_state)  VoucherImportJobState state, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_createdAt, toJson: VoucherImportJob._write_createdAt)  DateTime createdAt, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_updatedAt, toJson: VoucherImportJob._write_updatedAt)  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _VoucherImportJob():
return $default(_that.jobId,_that.fileName,_that.sourceFormat,_that.objectKey,_that.csvSettingId,_that.voucherType,_that.errorCode,_that.processedRecordCount,_that.state,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_jobId, toJson: VoucherImportJob._write_jobId)  int jobId, @JsonKey(required: true, disallowNullValue: true)  String fileName, @JsonKey(required: true)  String? sourceFormat, @JsonKey(required: true, disallowNullValue: true)  String objectKey, @JsonKey(required: true, fromJson: VoucherImportJob._read_csvSettingId, toJson: VoucherImportJob._write_csvSettingId)  int? csvSettingId, @JsonKey(required: true)  String? voucherType, @JsonKey(required: true)  String? errorCode, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_processedRecordCount, toJson: VoucherImportJob._write_processedRecordCount)  int processedRecordCount, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_state, toJson: VoucherImportJob._write_state)  VoucherImportJobState state, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_createdAt, toJson: VoucherImportJob._write_createdAt)  DateTime createdAt, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_updatedAt, toJson: VoucherImportJob._write_updatedAt)  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _VoucherImportJob() when $default != null:
return $default(_that.jobId,_that.fileName,_that.sourceFormat,_that.objectKey,_that.csvSettingId,_that.voucherType,_that.errorCode,_that.processedRecordCount,_that.state,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _VoucherImportJob extends VoucherImportJob {
  const _VoucherImportJob({@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_jobId, toJson: VoucherImportJob._write_jobId) required this.jobId, @JsonKey(required: true, disallowNullValue: true) required this.fileName, @JsonKey(required: true) required this.sourceFormat, @JsonKey(required: true, disallowNullValue: true) required this.objectKey, @JsonKey(required: true, fromJson: VoucherImportJob._read_csvSettingId, toJson: VoucherImportJob._write_csvSettingId) required this.csvSettingId, @JsonKey(required: true) required this.voucherType, @JsonKey(required: true) required this.errorCode, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_processedRecordCount, toJson: VoucherImportJob._write_processedRecordCount) required this.processedRecordCount, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_state, toJson: VoucherImportJob._write_state) required this.state, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_createdAt, toJson: VoucherImportJob._write_createdAt) required this.createdAt, @JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_updatedAt, toJson: VoucherImportJob._write_updatedAt) required this.updatedAt}): super(jobId: jobId, fileName: fileName, sourceFormat: sourceFormat, objectKey: objectKey, csvSettingId: csvSettingId, voucherType: voucherType, errorCode: errorCode, processedRecordCount: processedRecordCount, state: state, createdAt: createdAt, updatedAt: updatedAt);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_jobId, toJson: VoucherImportJob._write_jobId) final  int jobId;
@override@JsonKey(required: true, disallowNullValue: true) final  String fileName;
@override@JsonKey(required: true) final  String? sourceFormat;
@override@JsonKey(required: true, disallowNullValue: true) final  String objectKey;
@override@JsonKey(required: true, fromJson: VoucherImportJob._read_csvSettingId, toJson: VoucherImportJob._write_csvSettingId) final  int? csvSettingId;
@override@JsonKey(required: true) final  String? voucherType;
@override@JsonKey(required: true) final  String? errorCode;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_processedRecordCount, toJson: VoucherImportJob._write_processedRecordCount) final  int processedRecordCount;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_state, toJson: VoucherImportJob._write_state) final  VoucherImportJobState state;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_createdAt, toJson: VoucherImportJob._write_createdAt) final  DateTime createdAt;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_updatedAt, toJson: VoucherImportJob._write_updatedAt) final  DateTime updatedAt;

/// Create a copy of VoucherImportJob
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VoucherImportJobCopyWith<_VoucherImportJob> get copyWith => __$VoucherImportJobCopyWithImpl<_VoucherImportJob>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VoucherImportJob&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.sourceFormat, sourceFormat) || other.sourceFormat == sourceFormat)&&(identical(other.objectKey, objectKey) || other.objectKey == objectKey)&&(identical(other.csvSettingId, csvSettingId) || other.csvSettingId == csvSettingId)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.processedRecordCount, processedRecordCount) || other.processedRecordCount == processedRecordCount)&&(identical(other.state, state) || other.state == state)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,jobId,fileName,sourceFormat,objectKey,csvSettingId,voucherType,errorCode,processedRecordCount,state,createdAt,updatedAt);
}

@override
String toString() {
    return 'VoucherImportJob(jobId: $jobId, fileName: $fileName, sourceFormat: $sourceFormat, objectKey: $objectKey, csvSettingId: $csvSettingId, voucherType: $voucherType, errorCode: $errorCode, processedRecordCount: $processedRecordCount, state: $state, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$VoucherImportJobCopyWith<$Res> implements $VoucherImportJobCopyWith<$Res> {
  factory _$VoucherImportJobCopyWith(_VoucherImportJob value, $Res Function(_VoucherImportJob) _then) = __$VoucherImportJobCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_jobId, toJson: VoucherImportJob._write_jobId) int jobId,@JsonKey(required: true, disallowNullValue: true) String fileName,@JsonKey(required: true) String? sourceFormat,@JsonKey(required: true, disallowNullValue: true) String objectKey,@JsonKey(required: true, fromJson: VoucherImportJob._read_csvSettingId, toJson: VoucherImportJob._write_csvSettingId) int? csvSettingId,@JsonKey(required: true) String? voucherType,@JsonKey(required: true) String? errorCode,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_processedRecordCount, toJson: VoucherImportJob._write_processedRecordCount) int processedRecordCount,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_state, toJson: VoucherImportJob._write_state) VoucherImportJobState state,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_createdAt, toJson: VoucherImportJob._write_createdAt) DateTime createdAt,@JsonKey(required: true, disallowNullValue: true, fromJson: VoucherImportJob._read_updatedAt, toJson: VoucherImportJob._write_updatedAt) DateTime updatedAt
});




}
/// @nodoc
class __$VoucherImportJobCopyWithImpl<$Res>
    implements _$VoucherImportJobCopyWith<$Res> {
  __$VoucherImportJobCopyWithImpl(this._self, this._then);

  final _VoucherImportJob _self;
  final $Res Function(_VoucherImportJob) _then;

/// Create a copy of VoucherImportJob
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jobId = null,Object? fileName = null,Object? sourceFormat = freezed,Object? objectKey = null,Object? csvSettingId = freezed,Object? voucherType = freezed,Object? errorCode = freezed,Object? processedRecordCount = null,Object? state = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_VoucherImportJob(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as int,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,sourceFormat: freezed == sourceFormat ? _self.sourceFormat : sourceFormat // ignore: cast_nullable_to_non_nullable
as String?,objectKey: null == objectKey ? _self.objectKey : objectKey // ignore: cast_nullable_to_non_nullable
as String,csvSettingId: freezed == csvSettingId ? _self.csvSettingId : csvSettingId // ignore: cast_nullable_to_non_nullable
as int?,voucherType: freezed == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as String?,processedRecordCount: null == processedRecordCount ? _self.processedRecordCount : processedRecordCount // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as VoucherImportJobState,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
