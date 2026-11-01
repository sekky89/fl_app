// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'imports_settings_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportsSettingsViewState {

 int get partnerId; bool get busy; bool get hasPendingUpdate; String? get error; String? get notice; NavigationIntent? get navigationIntent; int? get officeId; List<LogisticsCsvSetting> get settings; LogisticsCsvSetting? get setting; String get settingCode; String get settingName; String get skipRecords; List<CsvTypeDraft> get mappingDrafts; String get voucherType;
/// Create a copy of ImportsSettingsViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportsSettingsViewStateCopyWith<ImportsSettingsViewState> get copyWith => _$ImportsSettingsViewStateCopyWithImpl<ImportsSettingsViewState>(this as ImportsSettingsViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportsSettingsViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportsSettingsViewState&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.hasPendingUpdate, _this.hasPendingUpdate) || other.hasPendingUpdate == _this.hasPendingUpdate)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.officeId, _this.officeId) || other.officeId == _this.officeId)&&const DeepCollectionEquality().equals(other.settings, _this.settings)&&(identical(other.setting, _this.setting) || other.setting == _this.setting)&&(identical(other.settingCode, _this.settingCode) || other.settingCode == _this.settingCode)&&(identical(other.settingName, _this.settingName) || other.settingName == _this.settingName)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappingDrafts, _this.mappingDrafts)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType));
}


@override
int get hashCode {
  final _this = this as ImportsSettingsViewState;
  return Object.hash(runtimeType,_this.partnerId,_this.busy,_this.hasPendingUpdate,_this.error,_this.notice,_this.navigationIntent,_this.officeId,const DeepCollectionEquality().hash(_this.settings),_this.setting,_this.settingCode,_this.settingName,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappingDrafts),_this.voucherType);
}

@override
String toString() {
  final _this = this as ImportsSettingsViewState;
  return 'ImportsSettingsViewState(partnerId: ${_this.partnerId}, busy: ${_this.busy}, hasPendingUpdate: ${_this.hasPendingUpdate}, error: ${_this.error}, notice: ${_this.notice}, navigationIntent: ${_this.navigationIntent}, officeId: ${_this.officeId}, settings: ${_this.settings}, setting: ${_this.setting}, settingCode: ${_this.settingCode}, settingName: ${_this.settingName}, skipRecords: ${_this.skipRecords}, mappingDrafts: ${_this.mappingDrafts}, voucherType: ${_this.voucherType})';
}


}

/// @nodoc
abstract mixin class $ImportsSettingsViewStateCopyWith<$Res>  {
  factory $ImportsSettingsViewStateCopyWith(ImportsSettingsViewState value, $Res Function(ImportsSettingsViewState) _then) = _$ImportsSettingsViewStateCopyWithImpl;
@useResult
$Res call({
 int partnerId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, int? officeId, List<LogisticsCsvSetting> settings, LogisticsCsvSetting? setting, String settingCode, String settingName, String skipRecords, List<CsvTypeDraft> mappingDrafts, String voucherType
});


$LogisticsCsvSettingCopyWith<$Res>? get setting;

}
/// @nodoc
class _$ImportsSettingsViewStateCopyWithImpl<$Res>
    implements $ImportsSettingsViewStateCopyWith<$Res> {
  _$ImportsSettingsViewStateCopyWithImpl(this._self, this._then);

  final ImportsSettingsViewState _self;
  final $Res Function(ImportsSettingsViewState) _then;

/// Create a copy of ImportsSettingsViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? officeId = freezed,Object? settings = null,Object? setting = freezed,Object? settingCode = null,Object? settingName = null,Object? skipRecords = null,Object? mappingDrafts = null,Object? voucherType = null,}) {
  return _then(ImportsSettingsViewState(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvSetting>,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,settingCode: null == settingCode ? _self.settingCode : settingCode // ignore: cast_nullable_to_non_nullable
as String,settingName: null == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as String,mappingDrafts: null == mappingDrafts ? _self.mappingDrafts : mappingDrafts // ignore: cast_nullable_to_non_nullable
as List<CsvTypeDraft>,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ImportsSettingsViewState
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
}
}


/// Adds pattern-matching-related methods to [ImportsSettingsViewState].
extension ImportsSettingsViewStatePatterns on ImportsSettingsViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportsSettingsViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportsSettingsViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportsSettingsViewState value)  $default,){
final _that = this;
switch (_that) {
case _ImportsSettingsViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportsSettingsViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportsSettingsViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int partnerId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  int? officeId,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportsSettingsViewState() when $default != null:
return $default(_that.partnerId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.officeId,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int partnerId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  int? officeId,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType)  $default,) {final _that = this;
switch (_that) {
case _ImportsSettingsViewState():
return $default(_that.partnerId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.officeId,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int partnerId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  int? officeId,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType)?  $default,) {final _that = this;
switch (_that) {
case _ImportsSettingsViewState() when $default != null:
return $default(_that.partnerId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.officeId,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType);case _:
  return null;

}
}

}

/// @nodoc


class _ImportsSettingsViewState extends ImportsSettingsViewState {
  const _ImportsSettingsViewState({required this.partnerId, this.busy = false, this.hasPendingUpdate = false, this.error, this.notice, this.navigationIntent, this.officeId,  List<LogisticsCsvSetting> settings = const [], this.setting, this.settingCode = '', this.settingName = '', this.skipRecords = '0',  List<CsvTypeDraft> mappingDrafts = const [], this.voucherType = ''}): _settings = settings,_mappingDrafts = mappingDrafts,super._();


@override final  int partnerId;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool hasPendingUpdate;
@override final  String? error;
@override final  String? notice;
@override final  NavigationIntent? navigationIntent;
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

/// Create a copy of ImportsSettingsViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportsSettingsViewStateCopyWith<_ImportsSettingsViewState> get copyWith => __$ImportsSettingsViewStateCopyWithImpl<_ImportsSettingsViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportsSettingsViewState&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.hasPendingUpdate, hasPendingUpdate) || other.hasPendingUpdate == hasPendingUpdate)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.officeId, officeId) || other.officeId == officeId)&&const DeepCollectionEquality().equals(other.settings, _settings)&&(identical(other.setting, setting) || other.setting == setting)&&(identical(other.settingCode, settingCode) || other.settingCode == settingCode)&&(identical(other.settingName, settingName) || other.settingName == settingName)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappingDrafts, _mappingDrafts)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,busy,hasPendingUpdate,error,notice,navigationIntent,officeId,const DeepCollectionEquality().hash(_settings),setting,settingCode,settingName,skipRecords,const DeepCollectionEquality().hash(_mappingDrafts),voucherType);
}

@override
String toString() {
    return 'ImportsSettingsViewState(partnerId: $partnerId, busy: $busy, hasPendingUpdate: $hasPendingUpdate, error: $error, notice: $notice, navigationIntent: $navigationIntent, officeId: $officeId, settings: $settings, setting: $setting, settingCode: $settingCode, settingName: $settingName, skipRecords: $skipRecords, mappingDrafts: $mappingDrafts, voucherType: $voucherType)';
}


}

/// @nodoc
abstract mixin class _$ImportsSettingsViewStateCopyWith<$Res> implements $ImportsSettingsViewStateCopyWith<$Res> {
  factory _$ImportsSettingsViewStateCopyWith(_ImportsSettingsViewState value, $Res Function(_ImportsSettingsViewState) _then) = __$ImportsSettingsViewStateCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, int? officeId, List<LogisticsCsvSetting> settings, LogisticsCsvSetting? setting, String settingCode, String settingName, String skipRecords, List<CsvTypeDraft> mappingDrafts, String voucherType
});


@override $LogisticsCsvSettingCopyWith<$Res>? get setting;

}
/// @nodoc
class __$ImportsSettingsViewStateCopyWithImpl<$Res>
    implements _$ImportsSettingsViewStateCopyWith<$Res> {
  __$ImportsSettingsViewStateCopyWithImpl(this._self, this._then);

  final _ImportsSettingsViewState _self;
  final $Res Function(_ImportsSettingsViewState) _then;

/// Create a copy of ImportsSettingsViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? officeId = freezed,Object? settings = null,Object? setting = freezed,Object? settingCode = null,Object? settingName = null,Object? skipRecords = null,Object? mappingDrafts = null,Object? voucherType = null,}) {
  return _then(_ImportsSettingsViewState(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvSetting>,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,settingCode: null == settingCode ? _self.settingCode : settingCode // ignore: cast_nullable_to_non_nullable
as String,settingName: null == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as String,mappingDrafts: null == mappingDrafts ? _self._mappingDrafts : mappingDrafts // ignore: cast_nullable_to_non_nullable
as List<CsvTypeDraft>,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ImportsSettingsViewState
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
}
}

// dart format on
