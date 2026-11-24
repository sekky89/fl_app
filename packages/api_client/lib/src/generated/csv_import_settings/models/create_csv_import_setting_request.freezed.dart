// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_csv_import_setting_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateCsvImportSettingRequest {


/// Create a copy of CreateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCsvImportSettingRequestCopyWith<CreateCsvImportSettingRequest> get copyWith => _$CreateCsvImportSettingRequestCopyWithImpl<CreateCsvImportSettingRequest>(this as CreateCsvImportSettingRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreateCsvImportSettingRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCsvImportSettingRequest&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.orgOfficeId, _this.orgOfficeId) || other.orgOfficeId == _this.orgOfficeId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _this.mappings));
}


@override
int get hashCode {
  final _this = this as CreateCsvImportSettingRequest;
  return Object.hash(runtimeType,_this.orgId,_this.orgOfficeId,_this.code,_this.name,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappings));
}

@override
String toString() {
  final _this = this as CreateCsvImportSettingRequest;
  return 'CreateCsvImportSettingRequest(orgId: ${_this.orgId}, orgOfficeId: ${_this.orgOfficeId}, code: ${_this.code}, name: ${_this.name}, skipRecords: ${_this.skipRecords}, mappings: ${_this.mappings})';
}


}

/// @nodoc
abstract mixin class $CreateCsvImportSettingRequestCopyWith<$Res>  {
  factory $CreateCsvImportSettingRequestCopyWith(CreateCsvImportSettingRequest value, $Res Function(CreateCsvImportSettingRequest) _then) = _$CreateCsvImportSettingRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_orgId, toJson: CreateCsvImportSettingRequest._write_orgId) int orgId,@JsonKey(includeIfNull: false, fromJson: CreateCsvImportSettingRequest._read_orgOfficeId, toJson: CreateCsvImportSettingRequest._write_orgOfficeId) int? orgOfficeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_skipRecords, toJson: CreateCsvImportSettingRequest._write_skipRecords) int skipRecords,@JsonKey(required: true, disallowNullValue: true) List<CsvTypeMapping> mappings
});




}
/// @nodoc
class _$CreateCsvImportSettingRequestCopyWithImpl<$Res>
    implements $CreateCsvImportSettingRequestCopyWith<$Res> {
  _$CreateCsvImportSettingRequestCopyWithImpl(this._self, this._then);

  final CreateCsvImportSettingRequest _self;
  final $Res Function(CreateCsvImportSettingRequest) _then;

/// Create a copy of CreateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orgId = null,Object? orgOfficeId = freezed,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,}) {
  return _then(CreateCsvImportSettingRequest(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self.mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateCsvImportSettingRequest].
extension CreateCsvImportSettingRequestPatterns on CreateCsvImportSettingRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateCsvImportSettingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateCsvImportSettingRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateCsvImportSettingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_orgId, toJson: CreateCsvImportSettingRequest._write_orgId)  int orgId, @JsonKey(includeIfNull: false, fromJson: CreateCsvImportSettingRequest._read_orgOfficeId, toJson: CreateCsvImportSettingRequest._write_orgOfficeId)  int? orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_skipRecords, toJson: CreateCsvImportSettingRequest._write_skipRecords)  int skipRecords, @JsonKey(required: true, disallowNullValue: true)  List<CsvTypeMapping> mappings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest() when $default != null:
return $default(_that.orgId,_that.orgOfficeId,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_orgId, toJson: CreateCsvImportSettingRequest._write_orgId)  int orgId, @JsonKey(includeIfNull: false, fromJson: CreateCsvImportSettingRequest._read_orgOfficeId, toJson: CreateCsvImportSettingRequest._write_orgOfficeId)  int? orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_skipRecords, toJson: CreateCsvImportSettingRequest._write_skipRecords)  int skipRecords, @JsonKey(required: true, disallowNullValue: true)  List<CsvTypeMapping> mappings)  $default,) {final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest():
return $default(_that.orgId,_that.orgOfficeId,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_orgId, toJson: CreateCsvImportSettingRequest._write_orgId)  int orgId, @JsonKey(includeIfNull: false, fromJson: CreateCsvImportSettingRequest._read_orgOfficeId, toJson: CreateCsvImportSettingRequest._write_orgOfficeId)  int? orgOfficeId, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_skipRecords, toJson: CreateCsvImportSettingRequest._write_skipRecords)  int skipRecords, @JsonKey(required: true, disallowNullValue: true)  List<CsvTypeMapping> mappings)?  $default,) {final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest() when $default != null:
return $default(_that.orgId,_that.orgOfficeId,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
  return null;

}
}

}

/// @nodoc


class _CreateCsvImportSettingRequest extends CreateCsvImportSettingRequest {
  const _CreateCsvImportSettingRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_orgId, toJson: CreateCsvImportSettingRequest._write_orgId) required this.orgId, @JsonKey(includeIfNull: false, fromJson: CreateCsvImportSettingRequest._read_orgOfficeId, toJson: CreateCsvImportSettingRequest._write_orgOfficeId) this.orgOfficeId, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.name, @JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_skipRecords, toJson: CreateCsvImportSettingRequest._write_skipRecords) required this.skipRecords, @JsonKey(required: true, disallowNullValue: true) required  List<CsvTypeMapping> mappings}): _mappings = mappings,super(orgId: orgId, orgOfficeId: orgOfficeId, code: code, name: name, skipRecords: skipRecords, mappings: mappings);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_orgId, toJson: CreateCsvImportSettingRequest._write_orgId) final  int orgId;
@override@JsonKey(includeIfNull: false, fromJson: CreateCsvImportSettingRequest._read_orgOfficeId, toJson: CreateCsvImportSettingRequest._write_orgOfficeId) final  int? orgOfficeId;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String name;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_skipRecords, toJson: CreateCsvImportSettingRequest._write_skipRecords) final  int skipRecords;
 final  List<CsvTypeMapping> _mappings;
@override@JsonKey(required: true, disallowNullValue: true) List<CsvTypeMapping> get mappings {
  if (_mappings is EqualUnmodifiableListView) return _mappings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mappings);
}


/// Create a copy of CreateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCsvImportSettingRequestCopyWith<_CreateCsvImportSettingRequest> get copyWith => __$CreateCsvImportSettingRequestCopyWithImpl<_CreateCsvImportSettingRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCsvImportSettingRequest&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.orgOfficeId, orgOfficeId) || other.orgOfficeId == orgOfficeId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _mappings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,orgId,orgOfficeId,code,name,skipRecords,const DeepCollectionEquality().hash(_mappings));
}

@override
String toString() {
    return 'CreateCsvImportSettingRequest(orgId: $orgId, orgOfficeId: $orgOfficeId, code: $code, name: $name, skipRecords: $skipRecords, mappings: $mappings)';
}


}

/// @nodoc
abstract mixin class _$CreateCsvImportSettingRequestCopyWith<$Res> implements $CreateCsvImportSettingRequestCopyWith<$Res> {
  factory _$CreateCsvImportSettingRequestCopyWith(_CreateCsvImportSettingRequest value, $Res Function(_CreateCsvImportSettingRequest) _then) = __$CreateCsvImportSettingRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_orgId, toJson: CreateCsvImportSettingRequest._write_orgId) int orgId,@JsonKey(includeIfNull: false, fromJson: CreateCsvImportSettingRequest._read_orgOfficeId, toJson: CreateCsvImportSettingRequest._write_orgOfficeId) int? orgOfficeId,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true, fromJson: CreateCsvImportSettingRequest._read_skipRecords, toJson: CreateCsvImportSettingRequest._write_skipRecords) int skipRecords,@JsonKey(required: true, disallowNullValue: true) List<CsvTypeMapping> mappings
});




}
/// @nodoc
class __$CreateCsvImportSettingRequestCopyWithImpl<$Res>
    implements _$CreateCsvImportSettingRequestCopyWith<$Res> {
  __$CreateCsvImportSettingRequestCopyWithImpl(this._self, this._then);

  final _CreateCsvImportSettingRequest _self;
  final $Res Function(_CreateCsvImportSettingRequest) _then;

/// Create a copy of CreateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orgId = null,Object? orgOfficeId = freezed,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,}) {
  return _then(_CreateCsvImportSettingRequest(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self._mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,
  ));
}


}

// dart format on
