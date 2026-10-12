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

 int get orgId; String get code; String get name; int get skipRecords; List<CsvTypeMapping> get mappings; int? get orgOfficeId;
/// Create a copy of CreateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCsvImportSettingRequestCopyWith<CreateCsvImportSettingRequest> get copyWith => _$CreateCsvImportSettingRequestCopyWithImpl<CreateCsvImportSettingRequest>(this as CreateCsvImportSettingRequest, _$identity);

  /// Serializes this CreateCsvImportSettingRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateCsvImportSettingRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCsvImportSettingRequest&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _this.mappings)&&(identical(other.orgOfficeId, _this.orgOfficeId) || other.orgOfficeId == _this.orgOfficeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateCsvImportSettingRequest;
  return Object.hash(runtimeType,_this.orgId,_this.code,_this.name,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappings),_this.orgOfficeId);
}

@override
String toString() {
  final _this = this as CreateCsvImportSettingRequest;
  return 'CreateCsvImportSettingRequest(orgId: ${_this.orgId}, code: ${_this.code}, name: ${_this.name}, skipRecords: ${_this.skipRecords}, mappings: ${_this.mappings}, orgOfficeId: ${_this.orgOfficeId})';
}


}

/// @nodoc
abstract mixin class $CreateCsvImportSettingRequestCopyWith<$Res>  {
  factory $CreateCsvImportSettingRequestCopyWith(CreateCsvImportSettingRequest value, $Res Function(CreateCsvImportSettingRequest) _then) = _$CreateCsvImportSettingRequestCopyWithImpl;
@useResult
$Res call({
 int orgId, String code, String name, int skipRecords, List<CsvTypeMapping> mappings, int? orgOfficeId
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
@pragma('vm:prefer-inline') @override $Res call({Object? orgId = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,Object? orgOfficeId = freezed,}) {
  return _then(CreateCsvImportSettingRequest(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self.mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orgId,  String code,  String name,  int skipRecords,  List<CsvTypeMapping> mappings,  int? orgOfficeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest() when $default != null:
return $default(_that.orgId,_that.code,_that.name,_that.skipRecords,_that.mappings,_that.orgOfficeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orgId,  String code,  String name,  int skipRecords,  List<CsvTypeMapping> mappings,  int? orgOfficeId)  $default,) {final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest():
return $default(_that.orgId,_that.code,_that.name,_that.skipRecords,_that.mappings,_that.orgOfficeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orgId,  String code,  String name,  int skipRecords,  List<CsvTypeMapping> mappings,  int? orgOfficeId)?  $default,) {final _that = this;
switch (_that) {
case _CreateCsvImportSettingRequest() when $default != null:
return $default(_that.orgId,_that.code,_that.name,_that.skipRecords,_that.mappings,_that.orgOfficeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateCsvImportSettingRequest implements CreateCsvImportSettingRequest {
  const _CreateCsvImportSettingRequest({required this.orgId, required this.code, required this.name, required this.skipRecords, required  List<CsvTypeMapping> mappings, this.orgOfficeId}): _mappings = mappings;
  factory _CreateCsvImportSettingRequest.fromJson(Map<String, dynamic> json) => _$CreateCsvImportSettingRequestFromJson(json);

@override final  int orgId;
@override final  String code;
@override final  String name;
@override final  int skipRecords;
 final  List<CsvTypeMapping> _mappings;
@override List<CsvTypeMapping> get mappings {
  if (_mappings is EqualUnmodifiableListView) return _mappings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mappings);
}

@override final  int? orgOfficeId;

/// Create a copy of CreateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCsvImportSettingRequestCopyWith<_CreateCsvImportSettingRequest> get copyWith => __$CreateCsvImportSettingRequestCopyWithImpl<_CreateCsvImportSettingRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateCsvImportSettingRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCsvImportSettingRequest&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _mappings)&&(identical(other.orgOfficeId, orgOfficeId) || other.orgOfficeId == orgOfficeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orgId,code,name,skipRecords,const DeepCollectionEquality().hash(_mappings),orgOfficeId);
}

@override
String toString() {
    return 'CreateCsvImportSettingRequest(orgId: $orgId, code: $code, name: $name, skipRecords: $skipRecords, mappings: $mappings, orgOfficeId: $orgOfficeId)';
}


}

/// @nodoc
abstract mixin class _$CreateCsvImportSettingRequestCopyWith<$Res> implements $CreateCsvImportSettingRequestCopyWith<$Res> {
  factory _$CreateCsvImportSettingRequestCopyWith(_CreateCsvImportSettingRequest value, $Res Function(_CreateCsvImportSettingRequest) _then) = __$CreateCsvImportSettingRequestCopyWithImpl;
@override @useResult
$Res call({
 int orgId, String code, String name, int skipRecords, List<CsvTypeMapping> mappings, int? orgOfficeId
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
@override @pragma('vm:prefer-inline') $Res call({Object? orgId = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,Object? orgOfficeId = freezed,}) {
  return _then(_CreateCsvImportSettingRequest(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self._mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,orgOfficeId: freezed == orgOfficeId ? _self.orgOfficeId : orgOfficeId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
