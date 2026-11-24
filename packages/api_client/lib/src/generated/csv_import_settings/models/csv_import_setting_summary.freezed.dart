// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_import_setting_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvImportSettingSummary {


/// Create a copy of CsvImportSettingSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvImportSettingSummaryCopyWith<CsvImportSettingSummary> get copyWith => _$CsvImportSettingSummaryCopyWithImpl<CsvImportSettingSummary>(this as CsvImportSettingSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvImportSettingSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvImportSettingSummary&&(identical(other.settingId, _this.settingId) || other.settingId == _this.settingId)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.orgOfficeId, _this.orgOfficeId) || other.orgOfficeId == _this.orgOfficeId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.version, _this.version) || other.version == _this.version));
}


@override
int get hashCode {
  final _this = this as CsvImportSettingSummary;
  return Object.hash(runtimeType,_this.settingId,_this.orgId,_this.orgOfficeId,_this.code,_this.name,_this.version);
}

@override
String toString() {
  final _this = this as CsvImportSettingSummary;
  return 'CsvImportSettingSummary(settingId: ${_this.settingId}, orgId: ${_this.orgId}, orgOfficeId: ${_this.orgOfficeId}, code: ${_this.code}, name: ${_this.name}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $CsvImportSettingSummaryCopyWith<$Res>  {
  factory $CsvImportSettingSummaryCopyWith(CsvImportSettingSummary value, $Res Function(CsvImportSettingSummary) _then) = _$CsvImportSettingSummaryCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_settingId, toJson: CsvImportSettingSummary._write_settingId) int settingId,@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_orgId, toJson: CsvImportSettingSummary._write_orgId) int orgId,@JsonKey(required: true, fromJson: CsvImportSettingSummary._read_orgOfficeId, toJson: CsvImportSettingSummary._write_orgOfficeId) int? orgOfficeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_version, toJson: CsvImportSettingSummary._write_version) int version
});




}
/// @nodoc
class _$CsvImportSettingSummaryCopyWithImpl<$Res>
    implements $CsvImportSettingSummaryCopyWith<$Res> {
  _$CsvImportSettingSummaryCopyWithImpl(this._self, this._then);

  final CsvImportSettingSummary _self;
  final $Res Function(CsvImportSettingSummary) _then;

/// Create a copy of CsvImportSettingSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settingId = null,Object? orgId = null,Object? orgOfficeId = freezed,Object? code = null,Object? name = null,Object? version = null,}) {
  return _then(CsvImportSettingSummary(
settingId: null == settingId ? _self.settingId : settingId // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvImportSettingSummary].
extension CsvImportSettingSummaryPatterns on CsvImportSettingSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvImportSettingSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvImportSettingSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvImportSettingSummary value)  $default,){
final _that = this;
switch (_that) {
case _CsvImportSettingSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvImportSettingSummary value)?  $default,){
final _that = this;
switch (_that) {
case _CsvImportSettingSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_settingId, toJson: CsvImportSettingSummary._write_settingId)  int settingId, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_orgId, toJson: CsvImportSettingSummary._write_orgId)  int orgId, @JsonKey(required: true, fromJson: CsvImportSettingSummary._read_orgOfficeId, toJson: CsvImportSettingSummary._write_orgOfficeId)  int? orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_version, toJson: CsvImportSettingSummary._write_version)  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvImportSettingSummary() when $default != null:
return $default(_that.settingId,_that.orgId,_that.orgOfficeId,_that.code,_that.name,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_settingId, toJson: CsvImportSettingSummary._write_settingId)  int settingId, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_orgId, toJson: CsvImportSettingSummary._write_orgId)  int orgId, @JsonKey(required: true, fromJson: CsvImportSettingSummary._read_orgOfficeId, toJson: CsvImportSettingSummary._write_orgOfficeId)  int? orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_version, toJson: CsvImportSettingSummary._write_version)  int version)  $default,) {final _that = this;
switch (_that) {
case _CsvImportSettingSummary():
return $default(_that.settingId,_that.orgId,_that.orgOfficeId,_that.code,_that.name,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_settingId, toJson: CsvImportSettingSummary._write_settingId)  int settingId, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_orgId, toJson: CsvImportSettingSummary._write_orgId)  int orgId, @JsonKey(required: true, fromJson: CsvImportSettingSummary._read_orgOfficeId, toJson: CsvImportSettingSummary._write_orgOfficeId)  int? orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_version, toJson: CsvImportSettingSummary._write_version)  int version)?  $default,) {final _that = this;
switch (_that) {
case _CsvImportSettingSummary() when $default != null:
return $default(_that.settingId,_that.orgId,_that.orgOfficeId,_that.code,_that.name,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _CsvImportSettingSummary extends CsvImportSettingSummary {
  const _CsvImportSettingSummary({@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_settingId, toJson: CsvImportSettingSummary._write_settingId) required this.settingId, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_orgId, toJson: CsvImportSettingSummary._write_orgId) required this.orgId, @JsonKey(required: true, fromJson: CsvImportSettingSummary._read_orgOfficeId, toJson: CsvImportSettingSummary._write_orgOfficeId) required this.orgOfficeId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.name, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_version, toJson: CsvImportSettingSummary._write_version) required this.version}): super(settingId: settingId, orgId: orgId, orgOfficeId: orgOfficeId, code: code, name: name, version: version);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_settingId, toJson: CsvImportSettingSummary._write_settingId) final  int settingId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_orgId, toJson: CsvImportSettingSummary._write_orgId) final  int orgId;
@override@JsonKey(required: true, fromJson: CsvImportSettingSummary._read_orgOfficeId, toJson: CsvImportSettingSummary._write_orgOfficeId) final  int? orgOfficeId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String name;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_version, toJson: CsvImportSettingSummary._write_version) final  int version;

/// Create a copy of CsvImportSettingSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvImportSettingSummaryCopyWith<_CsvImportSettingSummary> get copyWith => __$CsvImportSettingSummaryCopyWithImpl<_CsvImportSettingSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvImportSettingSummary&&(identical(other.settingId, settingId) || other.settingId == settingId)&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.orgOfficeId, orgOfficeId) || other.orgOfficeId == orgOfficeId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,settingId,orgId,orgOfficeId,code,name,version);
}

@override
String toString() {
    return 'CsvImportSettingSummary(settingId: $settingId, orgId: $orgId, orgOfficeId: $orgOfficeId, code: $code, name: $name, version: $version)';
}


}

/// @nodoc
abstract mixin class _$CsvImportSettingSummaryCopyWith<$Res> implements $CsvImportSettingSummaryCopyWith<$Res> {
  factory _$CsvImportSettingSummaryCopyWith(_CsvImportSettingSummary value, $Res Function(_CsvImportSettingSummary) _then) = __$CsvImportSettingSummaryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_settingId, toJson: CsvImportSettingSummary._write_settingId) int settingId,@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_orgId, toJson: CsvImportSettingSummary._write_orgId) int orgId,@JsonKey(required: true, fromJson: CsvImportSettingSummary._read_orgOfficeId, toJson: CsvImportSettingSummary._write_orgOfficeId) int? orgOfficeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true, fromJson: CsvImportSettingSummary._read_version, toJson: CsvImportSettingSummary._write_version) int version
});




}
/// @nodoc
class __$CsvImportSettingSummaryCopyWithImpl<$Res>
    implements _$CsvImportSettingSummaryCopyWith<$Res> {
  __$CsvImportSettingSummaryCopyWithImpl(this._self, this._then);

  final _CsvImportSettingSummary _self;
  final $Res Function(_CsvImportSettingSummary) _then;

/// Create a copy of CsvImportSettingSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settingId = null,Object? orgId = null,Object? orgOfficeId = freezed,Object? code = null,Object? name = null,Object? version = null,}) {
  return _then(_CsvImportSettingSummary(
settingId: null == settingId ? _self.settingId : settingId // ignore: cast_nullable_to_non_nullable
as int,orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
