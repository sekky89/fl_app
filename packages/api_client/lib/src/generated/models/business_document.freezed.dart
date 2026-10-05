// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'business_document.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BusinessDocument {

 String get documentId; BusinessDocumentType get type; BusinessDocumentStatus get status; String? get issuerSiteId; String? get counterpartySiteId; List<BusinessDocumentLine> get lines;
/// Create a copy of BusinessDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessDocumentCopyWith<BusinessDocument> get copyWith => _$BusinessDocumentCopyWithImpl<BusinessDocument>(this as BusinessDocument, _$identity);

  /// Serializes this BusinessDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BusinessDocument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessDocument&&(identical(other.documentId, _this.documentId) || other.documentId == _this.documentId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.issuerSiteId, _this.issuerSiteId) || other.issuerSiteId == _this.issuerSiteId)&&(identical(other.counterpartySiteId, _this.counterpartySiteId) || other.counterpartySiteId == _this.counterpartySiteId)&&const DeepCollectionEquality().equals(other.lines, _this.lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BusinessDocument;
  return Object.hash(runtimeType,_this.documentId,_this.type,_this.status,_this.issuerSiteId,_this.counterpartySiteId,const DeepCollectionEquality().hash(_this.lines));
}

@override
String toString() {
  final _this = this as BusinessDocument;
  return 'BusinessDocument(documentId: ${_this.documentId}, type: ${_this.type}, status: ${_this.status}, issuerSiteId: ${_this.issuerSiteId}, counterpartySiteId: ${_this.counterpartySiteId}, lines: ${_this.lines})';
}


}

/// @nodoc
abstract mixin class $BusinessDocumentCopyWith<$Res>  {
  factory $BusinessDocumentCopyWith(BusinessDocument value, $Res Function(BusinessDocument) _then) = _$BusinessDocumentCopyWithImpl;
@useResult
$Res call({
 String documentId, BusinessDocumentType type, BusinessDocumentStatus status, String? issuerSiteId, String? counterpartySiteId, List<BusinessDocumentLine> lines
});




}
/// @nodoc
class _$BusinessDocumentCopyWithImpl<$Res>
    implements $BusinessDocumentCopyWith<$Res> {
  _$BusinessDocumentCopyWithImpl(this._self, this._then);

  final BusinessDocument _self;
  final $Res Function(BusinessDocument) _then;

/// Create a copy of BusinessDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentId = null,Object? type = null,Object? status = null,Object? issuerSiteId = freezed,Object? counterpartySiteId = freezed,Object? lines = null,}) {
  return _then(BusinessDocument(
documentId: null == documentId ? _self.documentId : documentId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as BusinessDocumentType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BusinessDocumentStatus,issuerSiteId: freezed == issuerSiteId ? _self.issuerSiteId : issuerSiteId // ignore: cast_nullable_to_non_nullable
as String?,counterpartySiteId: freezed == counterpartySiteId ? _self.counterpartySiteId : counterpartySiteId // ignore: cast_nullable_to_non_nullable
as String?,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<BusinessDocumentLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessDocument].
extension BusinessDocumentPatterns on BusinessDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessDocument value)  $default,){
final _that = this;
switch (_that) {
case _BusinessDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessDocument value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessDocument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String documentId,  BusinessDocumentType type,  BusinessDocumentStatus status,  String? issuerSiteId,  String? counterpartySiteId,  List<BusinessDocumentLine> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessDocument() when $default != null:
return $default(_that.documentId,_that.type,_that.status,_that.issuerSiteId,_that.counterpartySiteId,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String documentId,  BusinessDocumentType type,  BusinessDocumentStatus status,  String? issuerSiteId,  String? counterpartySiteId,  List<BusinessDocumentLine> lines)  $default,) {final _that = this;
switch (_that) {
case _BusinessDocument():
return $default(_that.documentId,_that.type,_that.status,_that.issuerSiteId,_that.counterpartySiteId,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String documentId,  BusinessDocumentType type,  BusinessDocumentStatus status,  String? issuerSiteId,  String? counterpartySiteId,  List<BusinessDocumentLine> lines)?  $default,) {final _that = this;
switch (_that) {
case _BusinessDocument() when $default != null:
return $default(_that.documentId,_that.type,_that.status,_that.issuerSiteId,_that.counterpartySiteId,_that.lines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessDocument implements BusinessDocument {
  const _BusinessDocument({required this.documentId, required this.type, required this.status, required this.issuerSiteId, required this.counterpartySiteId, required  List<BusinessDocumentLine> lines}): _lines = lines;
  factory _BusinessDocument.fromJson(Map<String, dynamic> json) => _$BusinessDocumentFromJson(json);

@override final  String documentId;
@override final  BusinessDocumentType type;
@override final  BusinessDocumentStatus status;
@override final  String? issuerSiteId;
@override final  String? counterpartySiteId;
 final  List<BusinessDocumentLine> _lines;
@override List<BusinessDocumentLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of BusinessDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessDocumentCopyWith<_BusinessDocument> get copyWith => __$BusinessDocumentCopyWithImpl<_BusinessDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessDocument&&(identical(other.documentId, documentId) || other.documentId == documentId)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.issuerSiteId, issuerSiteId) || other.issuerSiteId == issuerSiteId)&&(identical(other.counterpartySiteId, counterpartySiteId) || other.counterpartySiteId == counterpartySiteId)&&const DeepCollectionEquality().equals(other.lines, _lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,documentId,type,status,issuerSiteId,counterpartySiteId,const DeepCollectionEquality().hash(_lines));
}

@override
String toString() {
    return 'BusinessDocument(documentId: $documentId, type: $type, status: $status, issuerSiteId: $issuerSiteId, counterpartySiteId: $counterpartySiteId, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$BusinessDocumentCopyWith<$Res> implements $BusinessDocumentCopyWith<$Res> {
  factory _$BusinessDocumentCopyWith(_BusinessDocument value, $Res Function(_BusinessDocument) _then) = __$BusinessDocumentCopyWithImpl;
@override @useResult
$Res call({
 String documentId, BusinessDocumentType type, BusinessDocumentStatus status, String? issuerSiteId, String? counterpartySiteId, List<BusinessDocumentLine> lines
});




}
/// @nodoc
class __$BusinessDocumentCopyWithImpl<$Res>
    implements _$BusinessDocumentCopyWith<$Res> {
  __$BusinessDocumentCopyWithImpl(this._self, this._then);

  final _BusinessDocument _self;
  final $Res Function(_BusinessDocument) _then;

/// Create a copy of BusinessDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentId = null,Object? type = null,Object? status = null,Object? issuerSiteId = freezed,Object? counterpartySiteId = freezed,Object? lines = null,}) {
  return _then(_BusinessDocument(
documentId: null == documentId ? _self.documentId : documentId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as BusinessDocumentType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BusinessDocumentStatus,issuerSiteId: freezed == issuerSiteId ? _self.issuerSiteId : issuerSiteId // ignore: cast_nullable_to_non_nullable
as String?,counterpartySiteId: freezed == counterpartySiteId ? _self.counterpartySiteId : counterpartySiteId // ignore: cast_nullable_to_non_nullable
as String?,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<BusinessDocumentLine>,
  ));
}


}

// dart format on
