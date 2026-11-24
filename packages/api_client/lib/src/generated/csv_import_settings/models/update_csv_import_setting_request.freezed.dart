// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_csv_import_setting_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateCsvImportSettingRequest {


/// Create a copy of UpdateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateCsvImportSettingRequestCopyWith<UpdateCsvImportSettingRequest> get copyWith => _$UpdateCsvImportSettingRequestCopyWithImpl<UpdateCsvImportSettingRequest>(this as UpdateCsvImportSettingRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UpdateCsvImportSettingRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateCsvImportSettingRequest&&(identical(other.expectedVersion, _this.expectedVersion) || other.expectedVersion == _this.expectedVersion)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _this.mappings));
}


@override
int get hashCode {
  final _this = this as UpdateCsvImportSettingRequest;
  return Object.hash(runtimeType,_this.expectedVersion,_this.code,_this.name,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappings));
}

@override
String toString() {
  final _this = this as UpdateCsvImportSettingRequest;
  return 'UpdateCsvImportSettingRequest(expectedVersion: ${_this.expectedVersion}, code: ${_this.code}, name: ${_this.name}, skipRecords: ${_this.skipRecords}, mappings: ${_this.mappings})';
}


}

/// @nodoc
abstract mixin class $UpdateCsvImportSettingRequestCopyWith<$Res>  {
  factory $UpdateCsvImportSettingRequestCopyWith(UpdateCsvImportSettingRequest value, $Res Function(UpdateCsvImportSettingRequest) _then) = _$UpdateCsvImportSettingRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_expectedVersion, toJson: UpdateCsvImportSettingRequest._write_expectedVersion) int expectedVersion,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_skipRecords, toJson: UpdateCsvImportSettingRequest._write_skipRecords) int skipRecords,@JsonKey(required: true, disallowNullValue: true) List<CsvTypeMapping> mappings
});




}
/// @nodoc
class _$UpdateCsvImportSettingRequestCopyWithImpl<$Res>
    implements $UpdateCsvImportSettingRequestCopyWith<$Res> {
  _$UpdateCsvImportSettingRequestCopyWithImpl(this._self, this._then);

  final UpdateCsvImportSettingRequest _self;
  final $Res Function(UpdateCsvImportSettingRequest) _then;

/// Create a copy of UpdateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? expectedVersion = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,}) {
  return _then(UpdateCsvImportSettingRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self.mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateCsvImportSettingRequest].
extension UpdateCsvImportSettingRequestPatterns on UpdateCsvImportSettingRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateCsvImportSettingRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateCsvImportSettingRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateCsvImportSettingRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateCsvImportSettingRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateCsvImportSettingRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateCsvImportSettingRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_expectedVersion, toJson: UpdateCsvImportSettingRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_skipRecords, toJson: UpdateCsvImportSettingRequest._write_skipRecords)  int skipRecords, @JsonKey(required: true, disallowNullValue: true)  List<CsvTypeMapping> mappings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateCsvImportSettingRequest() when $default != null:
return $default(_that.expectedVersion,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_expectedVersion, toJson: UpdateCsvImportSettingRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_skipRecords, toJson: UpdateCsvImportSettingRequest._write_skipRecords)  int skipRecords, @JsonKey(required: true, disallowNullValue: true)  List<CsvTypeMapping> mappings)  $default,) {final _that = this;
switch (_that) {
case _UpdateCsvImportSettingRequest():
return $default(_that.expectedVersion,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_expectedVersion, toJson: UpdateCsvImportSettingRequest._write_expectedVersion)  int expectedVersion, @JsonKey(required: true, disallowNullValue: true)  String code, @JsonKey(required: true, disallowNullValue: true)  String name, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_skipRecords, toJson: UpdateCsvImportSettingRequest._write_skipRecords)  int skipRecords, @JsonKey(required: true, disallowNullValue: true)  List<CsvTypeMapping> mappings)?  $default,) {final _that = this;
switch (_that) {
case _UpdateCsvImportSettingRequest() when $default != null:
return $default(_that.expectedVersion,_that.code,_that.name,_that.skipRecords,_that.mappings);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateCsvImportSettingRequest extends UpdateCsvImportSettingRequest {
  const _UpdateCsvImportSettingRequest({@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_expectedVersion, toJson: UpdateCsvImportSettingRequest._write_expectedVersion) required this.expectedVersion, @JsonKey(required: true, disallowNullValue: true) required this.code, @JsonKey(required: true, disallowNullValue: true) required this.name, @JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_skipRecords, toJson: UpdateCsvImportSettingRequest._write_skipRecords) required this.skipRecords, @JsonKey(required: true, disallowNullValue: true) required  List<CsvTypeMapping> mappings}): _mappings = mappings,super(expectedVersion: expectedVersion, code: code, name: name, skipRecords: skipRecords, mappings: mappings);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_expectedVersion, toJson: UpdateCsvImportSettingRequest._write_expectedVersion) final  int expectedVersion;
@override@JsonKey(required: true, disallowNullValue: true) final  String code;
@override@JsonKey(required: true, disallowNullValue: true) final  String name;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_skipRecords, toJson: UpdateCsvImportSettingRequest._write_skipRecords) final  int skipRecords;
 final  List<CsvTypeMapping> _mappings;
@override@JsonKey(required: true, disallowNullValue: true) List<CsvTypeMapping> get mappings {
  if (_mappings is EqualUnmodifiableListView) return _mappings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mappings);
}


/// Create a copy of UpdateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCsvImportSettingRequestCopyWith<_UpdateCsvImportSettingRequest> get copyWith => __$UpdateCsvImportSettingRequestCopyWithImpl<_UpdateCsvImportSettingRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCsvImportSettingRequest&&(identical(other.expectedVersion, expectedVersion) || other.expectedVersion == expectedVersion)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _mappings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,expectedVersion,code,name,skipRecords,const DeepCollectionEquality().hash(_mappings));
}

@override
String toString() {
    return 'UpdateCsvImportSettingRequest(expectedVersion: $expectedVersion, code: $code, name: $name, skipRecords: $skipRecords, mappings: $mappings)';
}


}

/// @nodoc
abstract mixin class _$UpdateCsvImportSettingRequestCopyWith<$Res> implements $UpdateCsvImportSettingRequestCopyWith<$Res> {
  factory _$UpdateCsvImportSettingRequestCopyWith(_UpdateCsvImportSettingRequest value, $Res Function(_UpdateCsvImportSettingRequest) _then) = __$UpdateCsvImportSettingRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_expectedVersion, toJson: UpdateCsvImportSettingRequest._write_expectedVersion) int expectedVersion,@JsonKey(required: true, disallowNullValue: true) String code,@JsonKey(required: true, disallowNullValue: true) String name,@JsonKey(required: true, disallowNullValue: true, fromJson: UpdateCsvImportSettingRequest._read_skipRecords, toJson: UpdateCsvImportSettingRequest._write_skipRecords) int skipRecords,@JsonKey(required: true, disallowNullValue: true) List<CsvTypeMapping> mappings
});




}
/// @nodoc
class __$UpdateCsvImportSettingRequestCopyWithImpl<$Res>
    implements _$UpdateCsvImportSettingRequestCopyWith<$Res> {
  __$UpdateCsvImportSettingRequestCopyWithImpl(this._self, this._then);

  final _UpdateCsvImportSettingRequest _self;
  final $Res Function(_UpdateCsvImportSettingRequest) _then;

/// Create a copy of UpdateCsvImportSettingRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? expectedVersion = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,}) {
  return _then(_UpdateCsvImportSettingRequest(
expectedVersion: null == expectedVersion ? _self.expectedVersion : expectedVersion // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self._mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<CsvTypeMapping>,
  ));
}


}

// dart format on
