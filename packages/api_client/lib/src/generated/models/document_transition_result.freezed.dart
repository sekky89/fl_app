// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'document_transition_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DocumentTransitionResult {

 String get documentId; DocumentTransitionResultStatus get status;
/// Create a copy of DocumentTransitionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentTransitionResultCopyWith<DocumentTransitionResult> get copyWith => _$DocumentTransitionResultCopyWithImpl<DocumentTransitionResult>(this as DocumentTransitionResult, _$identity);

  /// Serializes this DocumentTransitionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DocumentTransitionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentTransitionResult&&(identical(other.documentId, _this.documentId) || other.documentId == _this.documentId)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DocumentTransitionResult;
  return Object.hash(runtimeType,_this.documentId,_this.status);
}

@override
String toString() {
  final _this = this as DocumentTransitionResult;
  return 'DocumentTransitionResult(documentId: ${_this.documentId}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $DocumentTransitionResultCopyWith<$Res>  {
  factory $DocumentTransitionResultCopyWith(DocumentTransitionResult value, $Res Function(DocumentTransitionResult) _then) = _$DocumentTransitionResultCopyWithImpl;
@useResult
$Res call({
 String documentId, DocumentTransitionResultStatus status
});




}
/// @nodoc
class _$DocumentTransitionResultCopyWithImpl<$Res>
    implements $DocumentTransitionResultCopyWith<$Res> {
  _$DocumentTransitionResultCopyWithImpl(this._self, this._then);

  final DocumentTransitionResult _self;
  final $Res Function(DocumentTransitionResult) _then;

/// Create a copy of DocumentTransitionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentId = null,Object? status = null,}) {
  return _then(DocumentTransitionResult(
documentId: null == documentId ? _self.documentId : documentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DocumentTransitionResultStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentTransitionResult].
extension DocumentTransitionResultPatterns on DocumentTransitionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentTransitionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentTransitionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentTransitionResult value)  $default,){
final _that = this;
switch (_that) {
case _DocumentTransitionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentTransitionResult value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentTransitionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String documentId,  DocumentTransitionResultStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentTransitionResult() when $default != null:
return $default(_that.documentId,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String documentId,  DocumentTransitionResultStatus status)  $default,) {final _that = this;
switch (_that) {
case _DocumentTransitionResult():
return $default(_that.documentId,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String documentId,  DocumentTransitionResultStatus status)?  $default,) {final _that = this;
switch (_that) {
case _DocumentTransitionResult() when $default != null:
return $default(_that.documentId,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentTransitionResult implements DocumentTransitionResult {
  const _DocumentTransitionResult({required this.documentId, required this.status});
  factory _DocumentTransitionResult.fromJson(Map<String, dynamic> json) => _$DocumentTransitionResultFromJson(json);

@override final  String documentId;
@override final  DocumentTransitionResultStatus status;

/// Create a copy of DocumentTransitionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentTransitionResultCopyWith<_DocumentTransitionResult> get copyWith => __$DocumentTransitionResultCopyWithImpl<_DocumentTransitionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentTransitionResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentTransitionResult&&(identical(other.documentId, documentId) || other.documentId == documentId)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,documentId,status);
}

@override
String toString() {
    return 'DocumentTransitionResult(documentId: $documentId, status: $status)';
}


}

/// @nodoc
abstract mixin class _$DocumentTransitionResultCopyWith<$Res> implements $DocumentTransitionResultCopyWith<$Res> {
  factory _$DocumentTransitionResultCopyWith(_DocumentTransitionResult value, $Res Function(_DocumentTransitionResult) _then) = __$DocumentTransitionResultCopyWithImpl;
@override @useResult
$Res call({
 String documentId, DocumentTransitionResultStatus status
});




}
/// @nodoc
class __$DocumentTransitionResultCopyWithImpl<$Res>
    implements _$DocumentTransitionResultCopyWith<$Res> {
  __$DocumentTransitionResultCopyWithImpl(this._self, this._then);

  final _DocumentTransitionResult _self;
  final $Res Function(_DocumentTransitionResult) _then;

/// Create a copy of DocumentTransitionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentId = null,Object? status = null,}) {
  return _then(_DocumentTransitionResult(
documentId: null == documentId ? _self.documentId : documentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DocumentTransitionResultStatus,
  ));
}


}

// dart format on
