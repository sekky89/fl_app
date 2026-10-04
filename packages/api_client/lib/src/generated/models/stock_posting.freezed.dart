// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_posting.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockPosting {

 String get postingId; int get postingSequence; String get clientOperationId; StockPostingPostingType get postingType; DateTime get postedAt; PackageConversionSnapshot? get packageConversion; List<StockPostingLine> get lines; String? get sourceWorkResultId; String? get sourceCountId; String? get reversesPostingId;
/// Create a copy of StockPosting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockPostingCopyWith<StockPosting> get copyWith => _$StockPostingCopyWithImpl<StockPosting>(this as StockPosting, _$identity);

  /// Serializes this StockPosting to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StockPosting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockPosting&&(identical(other.postingId, _this.postingId) || other.postingId == _this.postingId)&&(identical(other.postingSequence, _this.postingSequence) || other.postingSequence == _this.postingSequence)&&(identical(other.clientOperationId, _this.clientOperationId) || other.clientOperationId == _this.clientOperationId)&&(identical(other.postingType, _this.postingType) || other.postingType == _this.postingType)&&(identical(other.postedAt, _this.postedAt) || other.postedAt == _this.postedAt)&&(identical(other.packageConversion, _this.packageConversion) || other.packageConversion == _this.packageConversion)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.sourceWorkResultId, _this.sourceWorkResultId) || other.sourceWorkResultId == _this.sourceWorkResultId)&&(identical(other.sourceCountId, _this.sourceCountId) || other.sourceCountId == _this.sourceCountId)&&(identical(other.reversesPostingId, _this.reversesPostingId) || other.reversesPostingId == _this.reversesPostingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StockPosting;
  return Object.hash(runtimeType,_this.postingId,_this.postingSequence,_this.clientOperationId,_this.postingType,_this.postedAt,_this.packageConversion,const DeepCollectionEquality().hash(_this.lines),_this.sourceWorkResultId,_this.sourceCountId,_this.reversesPostingId);
}

@override
String toString() {
  final _this = this as StockPosting;
  return 'StockPosting(postingId: ${_this.postingId}, postingSequence: ${_this.postingSequence}, clientOperationId: ${_this.clientOperationId}, postingType: ${_this.postingType}, postedAt: ${_this.postedAt}, packageConversion: ${_this.packageConversion}, lines: ${_this.lines}, sourceWorkResultId: ${_this.sourceWorkResultId}, sourceCountId: ${_this.sourceCountId}, reversesPostingId: ${_this.reversesPostingId})';
}


}

/// @nodoc
abstract mixin class $StockPostingCopyWith<$Res>  {
  factory $StockPostingCopyWith(StockPosting value, $Res Function(StockPosting) _then) = _$StockPostingCopyWithImpl;
@useResult
$Res call({
 String postingId, int postingSequence, String clientOperationId, StockPostingPostingType postingType, DateTime postedAt, PackageConversionSnapshot? packageConversion, List<StockPostingLine> lines, String? sourceWorkResultId, String? sourceCountId, String? reversesPostingId
});


$PackageConversionSnapshotCopyWith<$Res>? get packageConversion;

}
/// @nodoc
class _$StockPostingCopyWithImpl<$Res>
    implements $StockPostingCopyWith<$Res> {
  _$StockPostingCopyWithImpl(this._self, this._then);

  final StockPosting _self;
  final $Res Function(StockPosting) _then;

/// Create a copy of StockPosting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? postingId = null,Object? postingSequence = null,Object? clientOperationId = null,Object? postingType = null,Object? postedAt = null,Object? packageConversion = freezed,Object? lines = null,Object? sourceWorkResultId = freezed,Object? sourceCountId = freezed,Object? reversesPostingId = freezed,}) {
  return _then(StockPosting(
postingId: null == postingId ? _self.postingId : postingId // ignore: cast_nullable_to_non_nullable
as String,postingSequence: null == postingSequence ? _self.postingSequence : postingSequence // ignore: cast_nullable_to_non_nullable
as int,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,postingType: null == postingType ? _self.postingType : postingType // ignore: cast_nullable_to_non_nullable
as StockPostingPostingType,postedAt: null == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime,packageConversion: freezed == packageConversion ? _self.packageConversion : packageConversion // ignore: cast_nullable_to_non_nullable
as PackageConversionSnapshot?,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockPostingLine>,sourceWorkResultId: freezed == sourceWorkResultId ? _self.sourceWorkResultId : sourceWorkResultId // ignore: cast_nullable_to_non_nullable
as String?,sourceCountId: freezed == sourceCountId ? _self.sourceCountId : sourceCountId // ignore: cast_nullable_to_non_nullable
as String?,reversesPostingId: freezed == reversesPostingId ? _self.reversesPostingId : reversesPostingId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of StockPosting
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PackageConversionSnapshotCopyWith<$Res>? get packageConversion {
    if (_self.packageConversion == null) {
    return null;
  }

  return $PackageConversionSnapshotCopyWith<$Res>(_self.packageConversion!, (value) {
    return _then(_self.copyWith(packageConversion: value));
  });
}
}


/// Adds pattern-matching-related methods to [StockPosting].
extension StockPostingPatterns on StockPosting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockPosting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockPosting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockPosting value)  $default,){
final _that = this;
switch (_that) {
case _StockPosting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockPosting value)?  $default,){
final _that = this;
switch (_that) {
case _StockPosting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String postingId,  int postingSequence,  String clientOperationId,  StockPostingPostingType postingType,  DateTime postedAt,  PackageConversionSnapshot? packageConversion,  List<StockPostingLine> lines,  String? sourceWorkResultId,  String? sourceCountId,  String? reversesPostingId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockPosting() when $default != null:
return $default(_that.postingId,_that.postingSequence,_that.clientOperationId,_that.postingType,_that.postedAt,_that.packageConversion,_that.lines,_that.sourceWorkResultId,_that.sourceCountId,_that.reversesPostingId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String postingId,  int postingSequence,  String clientOperationId,  StockPostingPostingType postingType,  DateTime postedAt,  PackageConversionSnapshot? packageConversion,  List<StockPostingLine> lines,  String? sourceWorkResultId,  String? sourceCountId,  String? reversesPostingId)  $default,) {final _that = this;
switch (_that) {
case _StockPosting():
return $default(_that.postingId,_that.postingSequence,_that.clientOperationId,_that.postingType,_that.postedAt,_that.packageConversion,_that.lines,_that.sourceWorkResultId,_that.sourceCountId,_that.reversesPostingId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String postingId,  int postingSequence,  String clientOperationId,  StockPostingPostingType postingType,  DateTime postedAt,  PackageConversionSnapshot? packageConversion,  List<StockPostingLine> lines,  String? sourceWorkResultId,  String? sourceCountId,  String? reversesPostingId)?  $default,) {final _that = this;
switch (_that) {
case _StockPosting() when $default != null:
return $default(_that.postingId,_that.postingSequence,_that.clientOperationId,_that.postingType,_that.postedAt,_that.packageConversion,_that.lines,_that.sourceWorkResultId,_that.sourceCountId,_that.reversesPostingId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StockPosting implements StockPosting {
  const _StockPosting({required this.postingId, required this.postingSequence, required this.clientOperationId, required this.postingType, required this.postedAt, required this.packageConversion, required  List<StockPostingLine> lines, this.sourceWorkResultId, this.sourceCountId, this.reversesPostingId}): _lines = lines;
  factory _StockPosting.fromJson(Map<String, dynamic> json) => _$StockPostingFromJson(json);

@override final  String postingId;
@override final  int postingSequence;
@override final  String clientOperationId;
@override final  StockPostingPostingType postingType;
@override final  DateTime postedAt;
@override final  PackageConversionSnapshot? packageConversion;
 final  List<StockPostingLine> _lines;
@override List<StockPostingLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  String? sourceWorkResultId;
@override final  String? sourceCountId;
@override final  String? reversesPostingId;

/// Create a copy of StockPosting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockPostingCopyWith<_StockPosting> get copyWith => __$StockPostingCopyWithImpl<_StockPosting>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StockPostingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockPosting&&(identical(other.postingId, postingId) || other.postingId == postingId)&&(identical(other.postingSequence, postingSequence) || other.postingSequence == postingSequence)&&(identical(other.clientOperationId, clientOperationId) || other.clientOperationId == clientOperationId)&&(identical(other.postingType, postingType) || other.postingType == postingType)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.packageConversion, packageConversion) || other.packageConversion == packageConversion)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.sourceWorkResultId, sourceWorkResultId) || other.sourceWorkResultId == sourceWorkResultId)&&(identical(other.sourceCountId, sourceCountId) || other.sourceCountId == sourceCountId)&&(identical(other.reversesPostingId, reversesPostingId) || other.reversesPostingId == reversesPostingId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,postingId,postingSequence,clientOperationId,postingType,postedAt,packageConversion,const DeepCollectionEquality().hash(_lines),sourceWorkResultId,sourceCountId,reversesPostingId);
}

@override
String toString() {
    return 'StockPosting(postingId: $postingId, postingSequence: $postingSequence, clientOperationId: $clientOperationId, postingType: $postingType, postedAt: $postedAt, packageConversion: $packageConversion, lines: $lines, sourceWorkResultId: $sourceWorkResultId, sourceCountId: $sourceCountId, reversesPostingId: $reversesPostingId)';
}


}

/// @nodoc
abstract mixin class _$StockPostingCopyWith<$Res> implements $StockPostingCopyWith<$Res> {
  factory _$StockPostingCopyWith(_StockPosting value, $Res Function(_StockPosting) _then) = __$StockPostingCopyWithImpl;
@override @useResult
$Res call({
 String postingId, int postingSequence, String clientOperationId, StockPostingPostingType postingType, DateTime postedAt, PackageConversionSnapshot? packageConversion, List<StockPostingLine> lines, String? sourceWorkResultId, String? sourceCountId, String? reversesPostingId
});


@override $PackageConversionSnapshotCopyWith<$Res>? get packageConversion;

}
/// @nodoc
class __$StockPostingCopyWithImpl<$Res>
    implements _$StockPostingCopyWith<$Res> {
  __$StockPostingCopyWithImpl(this._self, this._then);

  final _StockPosting _self;
  final $Res Function(_StockPosting) _then;

/// Create a copy of StockPosting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? postingId = null,Object? postingSequence = null,Object? clientOperationId = null,Object? postingType = null,Object? postedAt = null,Object? packageConversion = freezed,Object? lines = null,Object? sourceWorkResultId = freezed,Object? sourceCountId = freezed,Object? reversesPostingId = freezed,}) {
  return _then(_StockPosting(
postingId: null == postingId ? _self.postingId : postingId // ignore: cast_nullable_to_non_nullable
as String,postingSequence: null == postingSequence ? _self.postingSequence : postingSequence // ignore: cast_nullable_to_non_nullable
as int,clientOperationId: null == clientOperationId ? _self.clientOperationId : clientOperationId // ignore: cast_nullable_to_non_nullable
as String,postingType: null == postingType ? _self.postingType : postingType // ignore: cast_nullable_to_non_nullable
as StockPostingPostingType,postedAt: null == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as DateTime,packageConversion: freezed == packageConversion ? _self.packageConversion : packageConversion // ignore: cast_nullable_to_non_nullable
as PackageConversionSnapshot?,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<StockPostingLine>,sourceWorkResultId: freezed == sourceWorkResultId ? _self.sourceWorkResultId : sourceWorkResultId // ignore: cast_nullable_to_non_nullable
as String?,sourceCountId: freezed == sourceCountId ? _self.sourceCountId : sourceCountId // ignore: cast_nullable_to_non_nullable
as String?,reversesPostingId: freezed == reversesPostingId ? _self.reversesPostingId : reversesPostingId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of StockPosting
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PackageConversionSnapshotCopyWith<$Res>? get packageConversion {
    if (_self.packageConversion == null) {
    return null;
  }

  return $PackageConversionSnapshotCopyWith<$Res>(_self.packageConversion!, (value) {
    return _then(_self.copyWith(packageConversion: value));
  });
}
}

// dart format on
