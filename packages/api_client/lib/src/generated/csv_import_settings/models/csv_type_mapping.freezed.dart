// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_type_mapping.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvTypeMapping {


/// Create a copy of CsvTypeMapping
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvTypeMappingCopyWith<CsvTypeMapping> get copyWith => _$CsvTypeMappingCopyWithImpl<CsvTypeMapping>(this as CsvTypeMapping, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvTypeMapping;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvTypeMapping&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&const DeepCollectionEquality().equals(other.columns, _this.columns));
}


@override
int get hashCode {
  final _this = this as CsvTypeMapping;
  return Object.hash(runtimeType,_this.voucherType,const DeepCollectionEquality().hash(_this.columns));
}

@override
String toString() {
  final _this = this as CsvTypeMapping;
  return 'CsvTypeMapping(voucherType: ${_this.voucherType}, columns: ${_this.columns})';
}


}

/// @nodoc
abstract mixin class $CsvTypeMappingCopyWith<$Res>  {
  factory $CsvTypeMappingCopyWith(CsvTypeMapping value, $Res Function(CsvTypeMapping) _then) = _$CsvTypeMappingCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String voucherType,@JsonKey(required: true, disallowNullValue: true) List<CsvColumnMapping> columns
});




}
/// @nodoc
class _$CsvTypeMappingCopyWithImpl<$Res>
    implements $CsvTypeMappingCopyWith<$Res> {
  _$CsvTypeMappingCopyWithImpl(this._self, this._then);

  final CsvTypeMapping _self;
  final $Res Function(CsvTypeMapping) _then;

/// Create a copy of CsvTypeMapping
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(CsvTypeMapping(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<CsvColumnMapping>,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvTypeMapping].
extension CsvTypeMappingPatterns on CsvTypeMapping {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvTypeMapping value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvTypeMapping() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvTypeMapping value)  $default,){
final _that = this;
switch (_that) {
case _CsvTypeMapping():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvTypeMapping value)?  $default,){
final _that = this;
switch (_that) {
case _CsvTypeMapping() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true, disallowNullValue: true)  List<CsvColumnMapping> columns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvTypeMapping() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true, disallowNullValue: true)  List<CsvColumnMapping> columns)  $default,) {final _that = this;
switch (_that) {
case _CsvTypeMapping():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  String voucherType, @JsonKey(required: true, disallowNullValue: true)  List<CsvColumnMapping> columns)?  $default,) {final _that = this;
switch (_that) {
case _CsvTypeMapping() when $default != null:
return $default(_that.voucherType,_that.columns);case _:
  return null;

}
}

}

/// @nodoc


class _CsvTypeMapping extends CsvTypeMapping {
  const _CsvTypeMapping({@JsonKey(required: true, disallowNullValue: true) required this.voucherType, @JsonKey(required: true, disallowNullValue: true) required  List<CsvColumnMapping> columns}): _columns = columns,super(voucherType: voucherType, columns: columns);
  

@override@JsonKey(required: true, disallowNullValue: true) final  String voucherType;
 final  List<CsvColumnMapping> _columns;
@override@JsonKey(required: true, disallowNullValue: true) List<CsvColumnMapping> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}


/// Create a copy of CsvTypeMapping
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvTypeMappingCopyWith<_CsvTypeMapping> get copyWith => __$CsvTypeMappingCopyWithImpl<_CsvTypeMapping>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvTypeMapping&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&const DeepCollectionEquality().equals(other.columns, _columns));
}


@override
int get hashCode {
    return Object.hash(runtimeType,voucherType,const DeepCollectionEquality().hash(_columns));
}

@override
String toString() {
    return 'CsvTypeMapping(voucherType: $voucherType, columns: $columns)';
}


}

/// @nodoc
abstract mixin class _$CsvTypeMappingCopyWith<$Res> implements $CsvTypeMappingCopyWith<$Res> {
  factory _$CsvTypeMappingCopyWith(_CsvTypeMapping value, $Res Function(_CsvTypeMapping) _then) = __$CsvTypeMappingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) String voucherType,@JsonKey(required: true, disallowNullValue: true) List<CsvColumnMapping> columns
});




}
/// @nodoc
class __$CsvTypeMappingCopyWithImpl<$Res>
    implements _$CsvTypeMappingCopyWith<$Res> {
  __$CsvTypeMappingCopyWithImpl(this._self, this._then);

  final _CsvTypeMapping _self;
  final $Res Function(_CsvTypeMapping) _then;

/// Create a copy of CsvTypeMapping
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(_CsvTypeMapping(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<CsvColumnMapping>,
  ));
}


}

// dart format on
