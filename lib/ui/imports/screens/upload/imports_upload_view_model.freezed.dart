// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'imports_upload_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportsUploadViewState {

 int get partnerId; bool get busy; bool get hasPendingUpload; String? get error; String? get notice; NavigationIntent? get navigationIntent; int? get officeId; LogisticsCsvSetting? get setting; String get voucherType; String get fileName; String get csvText; LogisticsCsvFile? get csvFile; LogisticsCsvEncoding get csvEncoding; ImportsUploadState? get uploadSnapshot;
/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportsUploadViewStateCopyWith<ImportsUploadViewState> get copyWith => _$ImportsUploadViewStateCopyWithImpl<ImportsUploadViewState>(this as ImportsUploadViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportsUploadViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportsUploadViewState&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.hasPendingUpload, _this.hasPendingUpload) || other.hasPendingUpload == _this.hasPendingUpload)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.officeId, _this.officeId) || other.officeId == _this.officeId)&&(identical(other.setting, _this.setting) || other.setting == _this.setting)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.csvText, _this.csvText) || other.csvText == _this.csvText)&&(identical(other.csvFile, _this.csvFile) || other.csvFile == _this.csvFile)&&(identical(other.csvEncoding, _this.csvEncoding) || other.csvEncoding == _this.csvEncoding)&&(identical(other.uploadSnapshot, _this.uploadSnapshot) || other.uploadSnapshot == _this.uploadSnapshot));
}


@override
int get hashCode {
  final _this = this as ImportsUploadViewState;
  return Object.hash(runtimeType,_this.partnerId,_this.busy,_this.hasPendingUpload,_this.error,_this.notice,_this.navigationIntent,_this.officeId,_this.setting,_this.voucherType,_this.fileName,_this.csvText,_this.csvFile,_this.csvEncoding,_this.uploadSnapshot);
}

@override
String toString() {
  final _this = this as ImportsUploadViewState;
  return 'ImportsUploadViewState(partnerId: ${_this.partnerId}, busy: ${_this.busy}, hasPendingUpload: ${_this.hasPendingUpload}, error: ${_this.error}, notice: ${_this.notice}, navigationIntent: ${_this.navigationIntent}, officeId: ${_this.officeId}, setting: ${_this.setting}, voucherType: ${_this.voucherType}, fileName: ${_this.fileName}, csvText: ${_this.csvText}, csvFile: ${_this.csvFile}, csvEncoding: ${_this.csvEncoding}, uploadSnapshot: ${_this.uploadSnapshot})';
}


}

/// @nodoc
abstract mixin class $ImportsUploadViewStateCopyWith<$Res>  {
  factory $ImportsUploadViewStateCopyWith(ImportsUploadViewState value, $Res Function(ImportsUploadViewState) _then) = _$ImportsUploadViewStateCopyWithImpl;
@useResult
$Res call({
 int partnerId, bool busy, bool hasPendingUpload, String? error, String? notice, NavigationIntent? navigationIntent, int? officeId, LogisticsCsvSetting? setting, String voucherType, String fileName, String csvText, LogisticsCsvFile? csvFile, LogisticsCsvEncoding csvEncoding, ImportsUploadState? uploadSnapshot
});


$LogisticsCsvSettingCopyWith<$Res>? get setting;$LogisticsCsvFileCopyWith<$Res>? get csvFile;$ImportsUploadStateCopyWith<$Res>? get uploadSnapshot;

}
/// @nodoc
class _$ImportsUploadViewStateCopyWithImpl<$Res>
    implements $ImportsUploadViewStateCopyWith<$Res> {
  _$ImportsUploadViewStateCopyWithImpl(this._self, this._then);

  final ImportsUploadViewState _self;
  final $Res Function(ImportsUploadViewState) _then;

/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? busy = null,Object? hasPendingUpload = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? officeId = freezed,Object? setting = freezed,Object? voucherType = null,Object? fileName = null,Object? csvText = null,Object? csvFile = freezed,Object? csvEncoding = null,Object? uploadSnapshot = freezed,}) {
  return _then(ImportsUploadViewState(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpload: null == hasPendingUpload ? _self.hasPendingUpload : hasPendingUpload // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,csvText: null == csvText ? _self.csvText : csvText // ignore: cast_nullable_to_non_nullable
as String,csvFile: freezed == csvFile ? _self.csvFile : csvFile // ignore: cast_nullable_to_non_nullable
as LogisticsCsvFile?,csvEncoding: null == csvEncoding ? _self.csvEncoding : csvEncoding // ignore: cast_nullable_to_non_nullable
as LogisticsCsvEncoding,uploadSnapshot: freezed == uploadSnapshot ? _self.uploadSnapshot : uploadSnapshot // ignore: cast_nullable_to_non_nullable
as ImportsUploadState?,
  ));
}
/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvSettingCopyWith<$Res>? get setting {
    if (_self.setting == null) {
    return null;
  }

  return $LogisticsCsvSettingCopyWith<$Res>(_self.setting!, (value) {
    return _then(_self.copyWith(setting: value));
  });
}/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvFileCopyWith<$Res>? get csvFile {
    if (_self.csvFile == null) {
    return null;
  }

  return $LogisticsCsvFileCopyWith<$Res>(_self.csvFile!, (value) {
    return _then(_self.copyWith(csvFile: value));
  });
}/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportsUploadStateCopyWith<$Res>? get uploadSnapshot {
    if (_self.uploadSnapshot == null) {
    return null;
  }

  return $ImportsUploadStateCopyWith<$Res>(_self.uploadSnapshot!, (value) {
    return _then(_self.copyWith(uploadSnapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportsUploadViewState].
extension ImportsUploadViewStatePatterns on ImportsUploadViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportsUploadViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportsUploadViewState value)  $default,){
final _that = this;
switch (_that) {
case _ImportsUploadViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportsUploadViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int partnerId,  bool busy,  bool hasPendingUpload,  String? error,  String? notice,  NavigationIntent? navigationIntent,  int? officeId,  LogisticsCsvSetting? setting,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  ImportsUploadState? uploadSnapshot)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
return $default(_that.partnerId,_that.busy,_that.hasPendingUpload,_that.error,_that.notice,_that.navigationIntent,_that.officeId,_that.setting,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.uploadSnapshot);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int partnerId,  bool busy,  bool hasPendingUpload,  String? error,  String? notice,  NavigationIntent? navigationIntent,  int? officeId,  LogisticsCsvSetting? setting,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  ImportsUploadState? uploadSnapshot)  $default,) {final _that = this;
switch (_that) {
case _ImportsUploadViewState():
return $default(_that.partnerId,_that.busy,_that.hasPendingUpload,_that.error,_that.notice,_that.navigationIntent,_that.officeId,_that.setting,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.uploadSnapshot);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int partnerId,  bool busy,  bool hasPendingUpload,  String? error,  String? notice,  NavigationIntent? navigationIntent,  int? officeId,  LogisticsCsvSetting? setting,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  ImportsUploadState? uploadSnapshot)?  $default,) {final _that = this;
switch (_that) {
case _ImportsUploadViewState() when $default != null:
return $default(_that.partnerId,_that.busy,_that.hasPendingUpload,_that.error,_that.notice,_that.navigationIntent,_that.officeId,_that.setting,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.uploadSnapshot);case _:
  return null;

}
}

}

/// @nodoc


class _ImportsUploadViewState extends ImportsUploadViewState {
  const _ImportsUploadViewState({required this.partnerId, this.busy = false, this.hasPendingUpload = false, this.error, this.notice, this.navigationIntent, this.officeId, this.setting, this.voucherType = '', this.fileName = 'import.csv', this.csvText = '', this.csvFile, this.csvEncoding = LogisticsCsvEncoding.utf8, this.uploadSnapshot}): super._();


@override final  int partnerId;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool hasPendingUpload;
@override final  String? error;
@override final  String? notice;
@override final  NavigationIntent? navigationIntent;
@override final  int? officeId;
@override final  LogisticsCsvSetting? setting;
@override@JsonKey() final  String voucherType;
@override@JsonKey() final  String fileName;
@override@JsonKey() final  String csvText;
@override final  LogisticsCsvFile? csvFile;
@override@JsonKey() final  LogisticsCsvEncoding csvEncoding;
@override final  ImportsUploadState? uploadSnapshot;

/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportsUploadViewStateCopyWith<_ImportsUploadViewState> get copyWith => __$ImportsUploadViewStateCopyWithImpl<_ImportsUploadViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportsUploadViewState&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.hasPendingUpload, hasPendingUpload) || other.hasPendingUpload == hasPendingUpload)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.officeId, officeId) || other.officeId == officeId)&&(identical(other.setting, setting) || other.setting == setting)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.csvText, csvText) || other.csvText == csvText)&&(identical(other.csvFile, csvFile) || other.csvFile == csvFile)&&(identical(other.csvEncoding, csvEncoding) || other.csvEncoding == csvEncoding)&&(identical(other.uploadSnapshot, uploadSnapshot) || other.uploadSnapshot == uploadSnapshot));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,busy,hasPendingUpload,error,notice,navigationIntent,officeId,setting,voucherType,fileName,csvText,csvFile,csvEncoding,uploadSnapshot);
}

@override
String toString() {
    return 'ImportsUploadViewState(partnerId: $partnerId, busy: $busy, hasPendingUpload: $hasPendingUpload, error: $error, notice: $notice, navigationIntent: $navigationIntent, officeId: $officeId, setting: $setting, voucherType: $voucherType, fileName: $fileName, csvText: $csvText, csvFile: $csvFile, csvEncoding: $csvEncoding, uploadSnapshot: $uploadSnapshot)';
}


}

/// @nodoc
abstract mixin class _$ImportsUploadViewStateCopyWith<$Res> implements $ImportsUploadViewStateCopyWith<$Res> {
  factory _$ImportsUploadViewStateCopyWith(_ImportsUploadViewState value, $Res Function(_ImportsUploadViewState) _then) = __$ImportsUploadViewStateCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, bool busy, bool hasPendingUpload, String? error, String? notice, NavigationIntent? navigationIntent, int? officeId, LogisticsCsvSetting? setting, String voucherType, String fileName, String csvText, LogisticsCsvFile? csvFile, LogisticsCsvEncoding csvEncoding, ImportsUploadState? uploadSnapshot
});


@override $LogisticsCsvSettingCopyWith<$Res>? get setting;@override $LogisticsCsvFileCopyWith<$Res>? get csvFile;@override $ImportsUploadStateCopyWith<$Res>? get uploadSnapshot;

}
/// @nodoc
class __$ImportsUploadViewStateCopyWithImpl<$Res>
    implements _$ImportsUploadViewStateCopyWith<$Res> {
  __$ImportsUploadViewStateCopyWithImpl(this._self, this._then);

  final _ImportsUploadViewState _self;
  final $Res Function(_ImportsUploadViewState) _then;

/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? busy = null,Object? hasPendingUpload = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? officeId = freezed,Object? setting = freezed,Object? voucherType = null,Object? fileName = null,Object? csvText = null,Object? csvFile = freezed,Object? csvEncoding = null,Object? uploadSnapshot = freezed,}) {
  return _then(_ImportsUploadViewState(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpload: null == hasPendingUpload ? _self.hasPendingUpload : hasPendingUpload // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,csvText: null == csvText ? _self.csvText : csvText // ignore: cast_nullable_to_non_nullable
as String,csvFile: freezed == csvFile ? _self.csvFile : csvFile // ignore: cast_nullable_to_non_nullable
as LogisticsCsvFile?,csvEncoding: null == csvEncoding ? _self.csvEncoding : csvEncoding // ignore: cast_nullable_to_non_nullable
as LogisticsCsvEncoding,uploadSnapshot: freezed == uploadSnapshot ? _self.uploadSnapshot : uploadSnapshot // ignore: cast_nullable_to_non_nullable
as ImportsUploadState?,
  ));
}

/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvSettingCopyWith<$Res>? get setting {
    if (_self.setting == null) {
    return null;
  }

  return $LogisticsCsvSettingCopyWith<$Res>(_self.setting!, (value) {
    return _then(_self.copyWith(setting: value));
  });
}/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvFileCopyWith<$Res>? get csvFile {
    if (_self.csvFile == null) {
    return null;
  }

  return $LogisticsCsvFileCopyWith<$Res>(_self.csvFile!, (value) {
    return _then(_self.copyWith(csvFile: value));
  });
}/// Create a copy of ImportsUploadViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportsUploadStateCopyWith<$Res>? get uploadSnapshot {
    if (_self.uploadSnapshot == null) {
    return null;
  }

  return $ImportsUploadStateCopyWith<$Res>(_self.uploadSnapshot!, (value) {
    return _then(_self.copyWith(uploadSnapshot: value));
  });
}
}

// dart format on
