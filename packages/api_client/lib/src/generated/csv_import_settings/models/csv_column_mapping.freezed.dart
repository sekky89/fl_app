// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_column_mapping.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvColumnMapping {


/// Create a copy of CsvColumnMapping
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvColumnMappingCopyWith<CsvColumnMapping> get copyWith => _$CsvColumnMappingCopyWithImpl<CsvColumnMapping>(this as CsvColumnMapping, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvColumnMapping;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvColumnMapping&&(identical(other.columnNumber, _this.columnNumber) || other.columnNumber == _this.columnNumber)&&(identical(other.targetField, _this.targetField) || other.targetField == _this.targetField));
}


@override
int get hashCode {
  final _this = this as CsvColumnMapping;
  return Object.hash(runtimeType,_this.columnNumber,_this.targetField);
}

@override
String toString() {
  final _this = this as CsvColumnMapping;
  return 'CsvColumnMapping(columnNumber: ${_this.columnNumber}, targetField: ${_this.targetField})';
}


}

/// @nodoc
abstract mixin class $CsvColumnMappingCopyWith<$Res>  {
  factory $CsvColumnMappingCopyWith(CsvColumnMapping value, $Res Function(CsvColumnMapping) _then) = _$CsvColumnMappingCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_columnNumber, toJson: CsvColumnMapping._write_columnNumber) int columnNumber,@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_targetField, toJson: CsvColumnMapping._write_targetField) CsvColumnMappingTargetField targetField
});




}
/// @nodoc
class _$CsvColumnMappingCopyWithImpl<$Res>
    implements $CsvColumnMappingCopyWith<$Res> {
  _$CsvColumnMappingCopyWithImpl(this._self, this._then);

  final CsvColumnMapping _self;
  final $Res Function(CsvColumnMapping) _then;

/// Create a copy of CsvColumnMapping
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? columnNumber = null,Object? targetField = null,}) {
  return _then(CsvColumnMapping(
columnNumber: null == columnNumber ? _self.columnNumber : columnNumber // ignore: cast_nullable_to_non_nullable
as int,targetField: null == targetField ? _self.targetField : targetField // ignore: cast_nullable_to_non_nullable
as CsvColumnMappingTargetField,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvColumnMapping].
extension CsvColumnMappingPatterns on CsvColumnMapping {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvColumnMapping value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvColumnMapping() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvColumnMapping value)  $default,){
final _that = this;
switch (_that) {
case _CsvColumnMapping():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvColumnMapping value)?  $default,){
final _that = this;
switch (_that) {
case _CsvColumnMapping() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_columnNumber, toJson: CsvColumnMapping._write_columnNumber)  int columnNumber, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_targetField, toJson: CsvColumnMapping._write_targetField)  CsvColumnMappingTargetField targetField)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvColumnMapping() when $default != null:
return $default(_that.columnNumber,_that.targetField);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_columnNumber, toJson: CsvColumnMapping._write_columnNumber)  int columnNumber, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_targetField, toJson: CsvColumnMapping._write_targetField)  CsvColumnMappingTargetField targetField)  $default,) {final _that = this;
switch (_that) {
case _CsvColumnMapping():
return $default(_that.columnNumber,_that.targetField);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_columnNumber, toJson: CsvColumnMapping._write_columnNumber)  int columnNumber, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_targetField, toJson: CsvColumnMapping._write_targetField)  CsvColumnMappingTargetField targetField)?  $default,) {final _that = this;
switch (_that) {
case _CsvColumnMapping() when $default != null:
return $default(_that.columnNumber,_that.targetField);case _:
  return null;

}
}

}

/// @nodoc


class _CsvColumnMapping extends CsvColumnMapping {
  const _CsvColumnMapping({@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_columnNumber, toJson: CsvColumnMapping._write_columnNumber) required this.columnNumber, @JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_targetField, toJson: CsvColumnMapping._write_targetField) required this.targetField}): super(columnNumber: columnNumber, targetField: targetField);
  

@override@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_columnNumber, toJson: CsvColumnMapping._write_columnNumber) final  int columnNumber;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_targetField, toJson: CsvColumnMapping._write_targetField) final  CsvColumnMappingTargetField targetField;

/// Create a copy of CsvColumnMapping
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvColumnMappingCopyWith<_CsvColumnMapping> get copyWith => __$CsvColumnMappingCopyWithImpl<_CsvColumnMapping>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvColumnMapping&&(identical(other.columnNumber, columnNumber) || other.columnNumber == columnNumber)&&(identical(other.targetField, targetField) || other.targetField == targetField));
}


@override
int get hashCode {
    return Object.hash(runtimeType,columnNumber,targetField);
}

@override
String toString() {
    return 'CsvColumnMapping(columnNumber: $columnNumber, targetField: $targetField)';
}


}

/// @nodoc
abstract mixin class _$CsvColumnMappingCopyWith<$Res> implements $CsvColumnMappingCopyWith<$Res> {
  factory _$CsvColumnMappingCopyWith(_CsvColumnMapping value, $Res Function(_CsvColumnMapping) _then) = __$CsvColumnMappingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_columnNumber, toJson: CsvColumnMapping._write_columnNumber) int columnNumber,@JsonKey(required: true, disallowNullValue: true, fromJson: CsvColumnMapping._read_targetField, toJson: CsvColumnMapping._write_targetField) CsvColumnMappingTargetField targetField
});




}
/// @nodoc
class __$CsvColumnMappingCopyWithImpl<$Res>
    implements _$CsvColumnMappingCopyWith<$Res> {
  __$CsvColumnMappingCopyWithImpl(this._self, this._then);

  final _CsvColumnMapping _self;
  final $Res Function(_CsvColumnMapping) _then;

/// Create a copy of CsvColumnMapping
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? columnNumber = null,Object? targetField = null,}) {
  return _then(_CsvColumnMapping(
columnNumber: null == columnNumber ? _self.columnNumber : columnNumber // ignore: cast_nullable_to_non_nullable
as int,targetField: null == targetField ? _self.targetField : targetField // ignore: cast_nullable_to_non_nullable
as CsvColumnMappingTargetField,
  ));
}


}

// dart format on
