// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'imports_flow_store.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvColumnDraft {

 LogisticsCsvField get field; String get rawNumber;
/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvColumnDraftCopyWith<CsvColumnDraft> get copyWith => _$CsvColumnDraftCopyWithImpl<CsvColumnDraft>(this as CsvColumnDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvColumnDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvColumnDraft&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.rawNumber, _this.rawNumber) || other.rawNumber == _this.rawNumber));
}


@override
int get hashCode {
  final _this = this as CsvColumnDraft;
  return Object.hash(runtimeType,_this.field,_this.rawNumber);
}

@override
String toString() {
  final _this = this as CsvColumnDraft;
  return 'CsvColumnDraft(field: ${_this.field}, rawNumber: ${_this.rawNumber})';
}


}

/// @nodoc
abstract mixin class $CsvColumnDraftCopyWith<$Res>  {
  factory $CsvColumnDraftCopyWith(CsvColumnDraft value, $Res Function(CsvColumnDraft) _then) = _$CsvColumnDraftCopyWithImpl;
@useResult
$Res call({
 LogisticsCsvField field, String rawNumber
});




}
/// @nodoc
class _$CsvColumnDraftCopyWithImpl<$Res>
    implements $CsvColumnDraftCopyWith<$Res> {
  _$CsvColumnDraftCopyWithImpl(this._self, this._then);

  final CsvColumnDraft _self;
  final $Res Function(CsvColumnDraft) _then;

/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field = null,Object? rawNumber = null,}) {
  return _then(CsvColumnDraft(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as LogisticsCsvField,rawNumber: null == rawNumber ? _self.rawNumber : rawNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvColumnDraft].
extension CsvColumnDraftPatterns on CsvColumnDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvColumnDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvColumnDraft value)  $default,){
final _that = this;
switch (_that) {
case _CsvColumnDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvColumnDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsCsvField field,  String rawNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
return $default(_that.field,_that.rawNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsCsvField field,  String rawNumber)  $default,) {final _that = this;
switch (_that) {
case _CsvColumnDraft():
return $default(_that.field,_that.rawNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsCsvField field,  String rawNumber)?  $default,) {final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
return $default(_that.field,_that.rawNumber);case _:
  return null;

}
}

}

/// @nodoc


class _CsvColumnDraft implements CsvColumnDraft {
  const _CsvColumnDraft({required this.field, required this.rawNumber});
  

@override final  LogisticsCsvField field;
@override final  String rawNumber;

/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvColumnDraftCopyWith<_CsvColumnDraft> get copyWith => __$CsvColumnDraftCopyWithImpl<_CsvColumnDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvColumnDraft&&(identical(other.field, field) || other.field == field)&&(identical(other.rawNumber, rawNumber) || other.rawNumber == rawNumber));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field,rawNumber);
}

@override
String toString() {
    return 'CsvColumnDraft(field: $field, rawNumber: $rawNumber)';
}


}

/// @nodoc
abstract mixin class _$CsvColumnDraftCopyWith<$Res> implements $CsvColumnDraftCopyWith<$Res> {
  factory _$CsvColumnDraftCopyWith(_CsvColumnDraft value, $Res Function(_CsvColumnDraft) _then) = __$CsvColumnDraftCopyWithImpl;
@override @useResult
$Res call({
 LogisticsCsvField field, String rawNumber
});




}
/// @nodoc
class __$CsvColumnDraftCopyWithImpl<$Res>
    implements _$CsvColumnDraftCopyWith<$Res> {
  __$CsvColumnDraftCopyWithImpl(this._self, this._then);

  final _CsvColumnDraft _self;
  final $Res Function(_CsvColumnDraft) _then;

/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field = null,Object? rawNumber = null,}) {
  return _then(_CsvColumnDraft(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as LogisticsCsvField,rawNumber: null == rawNumber ? _self.rawNumber : rawNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CsvTypeDraft {

 String get voucherType; List<CsvColumnDraft> get columns;
/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvTypeDraftCopyWith<CsvTypeDraft> get copyWith => _$CsvTypeDraftCopyWithImpl<CsvTypeDraft>(this as CsvTypeDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvTypeDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvTypeDraft&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&const DeepCollectionEquality().equals(other.columns, _this.columns));
}


@override
int get hashCode {
  final _this = this as CsvTypeDraft;
  return Object.hash(runtimeType,_this.voucherType,const DeepCollectionEquality().hash(_this.columns));
}

@override
String toString() {
  final _this = this as CsvTypeDraft;
  return 'CsvTypeDraft(voucherType: ${_this.voucherType}, columns: ${_this.columns})';
}


}

/// @nodoc
abstract mixin class $CsvTypeDraftCopyWith<$Res>  {
  factory $CsvTypeDraftCopyWith(CsvTypeDraft value, $Res Function(CsvTypeDraft) _then) = _$CsvTypeDraftCopyWithImpl;
@useResult
$Res call({
 String voucherType, List<CsvColumnDraft> columns
});




}
/// @nodoc
class _$CsvTypeDraftCopyWithImpl<$Res>
    implements $CsvTypeDraftCopyWith<$Res> {
  _$CsvTypeDraftCopyWithImpl(this._self, this._then);

  final CsvTypeDraft _self;
  final $Res Function(CsvTypeDraft) _then;

/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(CsvTypeDraft(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<CsvColumnDraft>,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvTypeDraft].
extension CsvTypeDraftPatterns on CsvTypeDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvTypeDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvTypeDraft value)  $default,){
final _that = this;
switch (_that) {
case _CsvTypeDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvTypeDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String voucherType,  List<CsvColumnDraft> columns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
return $default(_that.voucherType,_that.columns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String voucherType,  List<CsvColumnDraft> columns)  $default,) {final _that = this;
switch (_that) {
case _CsvTypeDraft():
return $default(_that.voucherType,_that.columns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String voucherType,  List<CsvColumnDraft> columns)?  $default,) {final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
return $default(_that.voucherType,_that.columns);case _:
  return null;

}
}

}

/// @nodoc


class _CsvTypeDraft implements CsvTypeDraft {
  const _CsvTypeDraft({required this.voucherType, required  List<CsvColumnDraft> columns}): _columns = columns;
  

@override final  String voucherType;
 final  List<CsvColumnDraft> _columns;
@override List<CsvColumnDraft> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}


/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvTypeDraftCopyWith<_CsvTypeDraft> get copyWith => __$CsvTypeDraftCopyWithImpl<_CsvTypeDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvTypeDraft&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&const DeepCollectionEquality().equals(other.columns, _columns));
}


@override
int get hashCode {
    return Object.hash(runtimeType,voucherType,const DeepCollectionEquality().hash(_columns));
}

@override
String toString() {
    return 'CsvTypeDraft(voucherType: $voucherType, columns: $columns)';
}


}

/// @nodoc
abstract mixin class _$CsvTypeDraftCopyWith<$Res> implements $CsvTypeDraftCopyWith<$Res> {
  factory _$CsvTypeDraftCopyWith(_CsvTypeDraft value, $Res Function(_CsvTypeDraft) _then) = __$CsvTypeDraftCopyWithImpl;
@override @useResult
$Res call({
 String voucherType, List<CsvColumnDraft> columns
});




}
/// @nodoc
class __$CsvTypeDraftCopyWithImpl<$Res>
    implements _$CsvTypeDraftCopyWith<$Res> {
  __$CsvTypeDraftCopyWithImpl(this._self, this._then);

  final _CsvTypeDraft _self;
  final $Res Function(_CsvTypeDraft) _then;

/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(_CsvTypeDraft(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<CsvColumnDraft>,
  ));
}


}

/// @nodoc
mixin _$ImportsFlowState {

 LogisticsMasters? get masters; bool get busy; String? get error; String? get notice; int? get partnerId; int? get officeId; List<LogisticsCsvSetting> get settings; LogisticsCsvSetting? get setting; String get settingCode; String get settingName; String get skipRecords; List<CsvTypeDraft> get mappingDrafts; String get voucherType; String get fileName; String get csvText; LogisticsCsvFile? get csvFile; LogisticsCsvEncoding get csvEncoding; LogisticsImportJob? get importJob;
/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportsFlowStateCopyWith<ImportsFlowState> get copyWith => _$ImportsFlowStateCopyWithImpl<ImportsFlowState>(this as ImportsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportsFlowState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.officeId, _this.officeId) || other.officeId == _this.officeId)&&const DeepCollectionEquality().equals(other.settings, _this.settings)&&(identical(other.setting, _this.setting) || other.setting == _this.setting)&&(identical(other.settingCode, _this.settingCode) || other.settingCode == _this.settingCode)&&(identical(other.settingName, _this.settingName) || other.settingName == _this.settingName)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappingDrafts, _this.mappingDrafts)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.csvText, _this.csvText) || other.csvText == _this.csvText)&&(identical(other.csvFile, _this.csvFile) || other.csvFile == _this.csvFile)&&(identical(other.csvEncoding, _this.csvEncoding) || other.csvEncoding == _this.csvEncoding)&&(identical(other.importJob, _this.importJob) || other.importJob == _this.importJob));
}


@override
int get hashCode {
  final _this = this as ImportsFlowState;
  return Object.hash(runtimeType,_this.masters,_this.busy,_this.error,_this.notice,_this.partnerId,_this.officeId,const DeepCollectionEquality().hash(_this.settings),_this.setting,_this.settingCode,_this.settingName,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappingDrafts),_this.voucherType,_this.fileName,_this.csvText,_this.csvFile,_this.csvEncoding,_this.importJob);
}

@override
String toString() {
  final _this = this as ImportsFlowState;
  return 'ImportsFlowState(masters: ${_this.masters}, busy: ${_this.busy}, error: ${_this.error}, notice: ${_this.notice}, partnerId: ${_this.partnerId}, officeId: ${_this.officeId}, settings: ${_this.settings}, setting: ${_this.setting}, settingCode: ${_this.settingCode}, settingName: ${_this.settingName}, skipRecords: ${_this.skipRecords}, mappingDrafts: ${_this.mappingDrafts}, voucherType: ${_this.voucherType}, fileName: ${_this.fileName}, csvText: ${_this.csvText}, csvFile: ${_this.csvFile}, csvEncoding: ${_this.csvEncoding}, importJob: ${_this.importJob})';
}


}

/// @nodoc
abstract mixin class $ImportsFlowStateCopyWith<$Res>  {
  factory $ImportsFlowStateCopyWith(ImportsFlowState value, $Res Function(ImportsFlowState) _then) = _$ImportsFlowStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, bool busy, String? error, String? notice, int? partnerId, int? officeId, List<LogisticsCsvSetting> settings, LogisticsCsvSetting? setting, String settingCode, String settingName, String skipRecords, List<CsvTypeDraft> mappingDrafts, String voucherType, String fileName, String csvText, LogisticsCsvFile? csvFile, LogisticsCsvEncoding csvEncoding, LogisticsImportJob? importJob
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCsvSettingCopyWith<$Res>? get setting;$LogisticsCsvFileCopyWith<$Res>? get csvFile;$LogisticsImportJobCopyWith<$Res>? get importJob;

}
/// @nodoc
class _$ImportsFlowStateCopyWithImpl<$Res>
    implements $ImportsFlowStateCopyWith<$Res> {
  _$ImportsFlowStateCopyWithImpl(this._self, this._then);

  final ImportsFlowState _self;
  final $Res Function(ImportsFlowState) _then;

/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? partnerId = freezed,Object? officeId = freezed,Object? settings = null,Object? setting = freezed,Object? settingCode = null,Object? settingName = null,Object? skipRecords = null,Object? mappingDrafts = null,Object? voucherType = null,Object? fileName = null,Object? csvText = null,Object? csvFile = freezed,Object? csvEncoding = null,Object? importJob = freezed,}) {
  return _then(ImportsFlowState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvSetting>,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,settingCode: null == settingCode ? _self.settingCode : settingCode // ignore: cast_nullable_to_non_nullable
as String,settingName: null == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as String,mappingDrafts: null == mappingDrafts ? _self.mappingDrafts : mappingDrafts // ignore: cast_nullable_to_non_nullable
as List<CsvTypeDraft>,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,csvText: null == csvText ? _self.csvText : csvText // ignore: cast_nullable_to_non_nullable
as String,csvFile: freezed == csvFile ? _self.csvFile : csvFile // ignore: cast_nullable_to_non_nullable
as LogisticsCsvFile?,csvEncoding: null == csvEncoding ? _self.csvEncoding : csvEncoding // ignore: cast_nullable_to_non_nullable
as LogisticsCsvEncoding,importJob: freezed == importJob ? _self.importJob : importJob // ignore: cast_nullable_to_non_nullable
as LogisticsImportJob?,
  ));
}
/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<$Res>? get masters {
    if (_self.masters == null) {
    return null;
  }

  return $LogisticsMastersCopyWith<$Res>(_self.masters!, (value) {
    return _then(_self.copyWith(masters: value));
  });
}/// Create a copy of ImportsFlowState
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
}/// Create a copy of ImportsFlowState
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
}/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsImportJobCopyWith<$Res>? get importJob {
    if (_self.importJob == null) {
    return null;
  }

  return $LogisticsImportJobCopyWith<$Res>(_self.importJob!, (value) {
    return _then(_self.copyWith(importJob: value));
  });
}
}


/// Adds pattern-matching-related methods to [ImportsFlowState].
extension ImportsFlowStatePatterns on ImportsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _ImportsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? partnerId,  int? officeId,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  LogisticsImportJob? importJob)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportsFlowState() when $default != null:
return $default(_that.masters,_that.busy,_that.error,_that.notice,_that.partnerId,_that.officeId,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.importJob);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? partnerId,  int? officeId,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  LogisticsImportJob? importJob)  $default,) {final _that = this;
switch (_that) {
case _ImportsFlowState():
return $default(_that.masters,_that.busy,_that.error,_that.notice,_that.partnerId,_that.officeId,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.importJob);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? partnerId,  int? officeId,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  LogisticsImportJob? importJob)?  $default,) {final _that = this;
switch (_that) {
case _ImportsFlowState() when $default != null:
return $default(_that.masters,_that.busy,_that.error,_that.notice,_that.partnerId,_that.officeId,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.importJob);case _:
  return null;

}
}

}

/// @nodoc


class _ImportsFlowState extends ImportsFlowState {
  const _ImportsFlowState({this.masters, this.busy = false, this.error, this.notice, this.partnerId, this.officeId,  List<LogisticsCsvSetting> settings = const [], this.setting, this.settingCode = '', this.settingName = '', this.skipRecords = '0',  List<CsvTypeDraft> mappingDrafts = const [], this.voucherType = '', this.fileName = 'import.csv', this.csvText = '', this.csvFile, this.csvEncoding = LogisticsCsvEncoding.utf8, this.importJob}): _settings = settings,_mappingDrafts = mappingDrafts,super._();
  

@override final  LogisticsMasters? masters;
@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  String? notice;
@override final  int? partnerId;
@override final  int? officeId;
 final  List<LogisticsCsvSetting> _settings;
@override@JsonKey() List<LogisticsCsvSetting> get settings {
  if (_settings is EqualUnmodifiableListView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_settings);
}

@override final  LogisticsCsvSetting? setting;
@override@JsonKey() final  String settingCode;
@override@JsonKey() final  String settingName;
@override@JsonKey() final  String skipRecords;
 final  List<CsvTypeDraft> _mappingDrafts;
@override@JsonKey() List<CsvTypeDraft> get mappingDrafts {
  if (_mappingDrafts is EqualUnmodifiableListView) return _mappingDrafts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mappingDrafts);
}

@override@JsonKey() final  String voucherType;
@override@JsonKey() final  String fileName;
@override@JsonKey() final  String csvText;
@override final  LogisticsCsvFile? csvFile;
@override@JsonKey() final  LogisticsCsvEncoding csvEncoding;
@override final  LogisticsImportJob? importJob;

/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportsFlowStateCopyWith<_ImportsFlowState> get copyWith => __$ImportsFlowStateCopyWithImpl<_ImportsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportsFlowState&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.officeId, officeId) || other.officeId == officeId)&&const DeepCollectionEquality().equals(other.settings, _settings)&&(identical(other.setting, setting) || other.setting == setting)&&(identical(other.settingCode, settingCode) || other.settingCode == settingCode)&&(identical(other.settingName, settingName) || other.settingName == settingName)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappingDrafts, _mappingDrafts)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.csvText, csvText) || other.csvText == csvText)&&(identical(other.csvFile, csvFile) || other.csvFile == csvFile)&&(identical(other.csvEncoding, csvEncoding) || other.csvEncoding == csvEncoding)&&(identical(other.importJob, importJob) || other.importJob == importJob));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,busy,error,notice,partnerId,officeId,const DeepCollectionEquality().hash(_settings),setting,settingCode,settingName,skipRecords,const DeepCollectionEquality().hash(_mappingDrafts),voucherType,fileName,csvText,csvFile,csvEncoding,importJob);
}

@override
String toString() {
    return 'ImportsFlowState(masters: $masters, busy: $busy, error: $error, notice: $notice, partnerId: $partnerId, officeId: $officeId, settings: $settings, setting: $setting, settingCode: $settingCode, settingName: $settingName, skipRecords: $skipRecords, mappingDrafts: $mappingDrafts, voucherType: $voucherType, fileName: $fileName, csvText: $csvText, csvFile: $csvFile, csvEncoding: $csvEncoding, importJob: $importJob)';
}


}

/// @nodoc
abstract mixin class _$ImportsFlowStateCopyWith<$Res> implements $ImportsFlowStateCopyWith<$Res> {
  factory _$ImportsFlowStateCopyWith(_ImportsFlowState value, $Res Function(_ImportsFlowState) _then) = __$ImportsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, bool busy, String? error, String? notice, int? partnerId, int? officeId, List<LogisticsCsvSetting> settings, LogisticsCsvSetting? setting, String settingCode, String settingName, String skipRecords, List<CsvTypeDraft> mappingDrafts, String voucherType, String fileName, String csvText, LogisticsCsvFile? csvFile, LogisticsCsvEncoding csvEncoding, LogisticsImportJob? importJob
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCsvSettingCopyWith<$Res>? get setting;@override $LogisticsCsvFileCopyWith<$Res>? get csvFile;@override $LogisticsImportJobCopyWith<$Res>? get importJob;

}
/// @nodoc
class __$ImportsFlowStateCopyWithImpl<$Res>
    implements _$ImportsFlowStateCopyWith<$Res> {
  __$ImportsFlowStateCopyWithImpl(this._self, this._then);

  final _ImportsFlowState _self;
  final $Res Function(_ImportsFlowState) _then;

/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? partnerId = freezed,Object? officeId = freezed,Object? settings = null,Object? setting = freezed,Object? settingCode = null,Object? settingName = null,Object? skipRecords = null,Object? mappingDrafts = null,Object? voucherType = null,Object? fileName = null,Object? csvText = null,Object? csvFile = freezed,Object? csvEncoding = null,Object? importJob = freezed,}) {
  return _then(_ImportsFlowState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvSetting>,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,settingCode: null == settingCode ? _self.settingCode : settingCode // ignore: cast_nullable_to_non_nullable
as String,settingName: null == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as String,mappingDrafts: null == mappingDrafts ? _self._mappingDrafts : mappingDrafts // ignore: cast_nullable_to_non_nullable
as List<CsvTypeDraft>,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,csvText: null == csvText ? _self.csvText : csvText // ignore: cast_nullable_to_non_nullable
as String,csvFile: freezed == csvFile ? _self.csvFile : csvFile // ignore: cast_nullable_to_non_nullable
as LogisticsCsvFile?,csvEncoding: null == csvEncoding ? _self.csvEncoding : csvEncoding // ignore: cast_nullable_to_non_nullable
as LogisticsCsvEncoding,importJob: freezed == importJob ? _self.importJob : importJob // ignore: cast_nullable_to_non_nullable
as LogisticsImportJob?,
  ));
}

/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<$Res>? get masters {
    if (_self.masters == null) {
    return null;
  }

  return $LogisticsMastersCopyWith<$Res>(_self.masters!, (value) {
    return _then(_self.copyWith(masters: value));
  });
}/// Create a copy of ImportsFlowState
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
}/// Create a copy of ImportsFlowState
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
}/// Create a copy of ImportsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsImportJobCopyWith<$Res>? get importJob {
    if (_self.importJob == null) {
    return null;
  }

  return $LogisticsImportJobCopyWith<$Res>(_self.importJob!, (value) {
    return _then(_self.copyWith(importJob: value));
  });
}
}

// dart format on
