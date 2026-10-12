// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_import_setting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CsvImportSetting {

 int get settingId; int get orgId; int? get orgOfficeId; int get version; DateTime get createdAt; DateTime get updatedAt; String get code; String get name; int get skipRecords; List<CsvTypeMapping> get mappings;
/// Create a copy of CsvImportSetting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportSettingCopyWith<CsvImportSetting> get copyWith => _$CsvImportSettingCopyWithImpl<CsvImportSetting>(this as CsvImportSetting, _$identity);

  /// Serializes this CsvImportSetting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CsvImportSetting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportSetting&&(identical(other.settingId, _this.settingId) || other.settingId == _this.settingId)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.orgOfficeId, _this.orgOfficeId) || other.orgOfficeId == _this.orgOfficeId)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _this.mappings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CsvImportSetting;
  return Object.hash(runtimeType,_this.settingId,_this.orgId,_this.orgOfficeId,_this.version,_this.createdAt,_this.updatedAt,_this.code,_this.name,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappings));
}

@override
String toString() {
  final _this = this as CsvImportSetting;
  return 'CsvImportSetting(settingId: ${_this.settingId}, orgId: ${_this.orgId}, orgOfficeId: ${_this.orgOfficeId}, version: ${_this.version}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, code: ${_this.code}, name: ${_this.name}, skipRecords: ${_this.skipRecords}, mappings: ${_this.mappings})';
}


}

/// @nodoc
abstract mixin class $CsvImportSettingCopyWith<$Res>  {
  factory $CsvImportSettingCopyWith(CsvImportSetting value, $Res Function(CsvImportSetting) _then) = _$CsvImportSettingCopyWithImpl;
@useResult
$Res call({
 int settingId, int orgId, int? orgOfficeId, int version, DateTime createdAt, DateTime updatedAt, String code, String name, int skipRecords, List<CsvTypeMapping> mappings
});




}
/// @nodoc
class _$CsvImportSettingCopyWithImpl<$Res>
    implements $CsvImportSettingCopyWith<$Res> {
  _$CsvImportSettingCopyWithImpl(this._self, this._then);

  final CsvImportSetting _self;
  final $Res Function(CsvImportSetting) _then;

/// Create a copy of CsvImportSetting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settingId = null,Object? orgId = null,Object? orgOfficeId = freezed,Object? version = null,Object? createdAt = null,Object? updatedAt = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,}) {
  return _then(CsvImportSetting(
settingId: null == settingId ? _self.settingId : settingId // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self.mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvImportSetting].
extension CsvImportSettingPatterns on CsvImportSetting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvImportSetting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvImportSetting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvImportSetting value)  $default,){
final _that = this;
switch (_that) {
case _CsvImportSetting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvImportSetting value)?  $default,){
final _that = this;
switch (_that) {
case _CsvImportSetting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int settingId,  int orgId,  int? orgOfficeId,  int version,  DateTime createdAt,  DateTime updatedAt,  String code,  String name,  int skipRecords,  List<CsvTypeMapping> mappings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvImportSetting() when $default != null:
return $default(_that.settingId,_that.orgId,_that.orgOfficeId,_that.version,_that.createdAt,_that.updatedAt,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int settingId,  int orgId,  int? orgOfficeId,  int version,  DateTime createdAt,  DateTime updatedAt,  String code,  String name,  int skipRecords,  List<CsvTypeMapping> mappings)  $default,) {final _that = this;
switch (_that) {
case _CsvImportSetting():
return $default(_that.settingId,_that.orgId,_that.orgOfficeId,_that.version,_that.createdAt,_that.updatedAt,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int settingId,  int orgId,  int? orgOfficeId,  int version,  DateTime createdAt,  DateTime updatedAt,  String code,  String name,  int skipRecords,  List<CsvTypeMapping> mappings)?  $default,) {final _that = this;
switch (_that) {
case _CsvImportSetting() when $default != null:
return $default(_that.settingId,_that.orgId,_that.orgOfficeId,_that.version,_that.createdAt,_that.updatedAt,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CsvImportSetting implements CsvImportSetting {
  const _CsvImportSetting({required this.settingId, required this.orgId, required this.orgOfficeId, required this.version, required this.createdAt, required this.updatedAt, required this.code, required this.name, required this.skipRecords, required  List<CsvTypeMapping> mappings}): _mappings = mappings;
  factory _CsvImportSetting.fromJson(Map<String, dynamic> json) => _$CsvImportSettingFromJson(json);

@override final  int settingId;
@override final  int orgId;
@override final  int? orgOfficeId;
@override final  int version;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String code;
@override final  String name;
@override final  int skipRecords;
 final  List<CsvTypeMapping> _mappings;
@override List<CsvTypeMapping> get mappings {
  if (_mappings is EqualUnmodifiableListView) return _mappings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mappings);
}


/// Create a copy of CsvImportSetting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvImportSettingCopyWith<_CsvImportSetting> get copyWith => __$CsvImportSettingCopyWithImpl<_CsvImportSetting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CsvImportSettingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvImportSetting&&(identical(other.settingId, settingId) || other.settingId == settingId)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.orgOfficeId, orgOfficeId) || other.orgOfficeId == orgOfficeId)&&(identical(other.version, version) || other.version == version)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _mappings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,settingId,orgId,orgOfficeId,version,createdAt,updatedAt,code,name,skipRecords,const DeepCollectionEquality().hash(_mappings));
}

@override
String toString() {
    return 'CsvImportSetting(settingId: $settingId, orgId: $orgId, orgOfficeId: $orgOfficeId, version: $version, createdAt: $createdAt, updatedAt: $updatedAt, code: $code, name: $name, skipRecords: $skipRecords, mappings: $mappings)';
}


}

/// @nodoc
abstract mixin class _$CsvImportSettingCopyWith<$Res> implements $CsvImportSettingCopyWith<$Res> {
  factory _$CsvImportSettingCopyWith(_CsvImportSetting value, $Res Function(_CsvImportSetting) _then) = __$CsvImportSettingCopyWithImpl;
@override @useResult
$Res call({
 int settingId, int orgId, int? orgOfficeId, int version, DateTime createdAt, DateTime updatedAt, String code, String name, int skipRecords, List<CsvTypeMapping> mappings
});




}
/// @nodoc
class __$CsvImportSettingCopyWithImpl<$Res>
    implements _$CsvImportSettingCopyWith<$Res> {
  __$CsvImportSettingCopyWithImpl(this._self, this._then);

  final _CsvImportSetting _self;
  final $Res Function(_CsvImportSetting) _then;

/// Create a copy of CsvImportSetting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settingId = null,Object? orgId = null,Object? orgOfficeId = freezed,Object? version = null,Object? createdAt = null,Object? updatedAt = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,}) {
  return _then(_CsvImportSetting(
settingId: null == settingId ? _self.settingId : settingId // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self._mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,
  ));
}


}

// dart format on
