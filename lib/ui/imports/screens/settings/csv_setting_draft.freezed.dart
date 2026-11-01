// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'csv_setting_draft.dart';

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

// dart format on
