// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'warehouse_work_line.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WarehouseWorkLine {

 String get workLineId; int get lineNo; String get ownerPartyId; String get productId; String? get lotId; String? get sourceLocationId; String? get destinationLocationId; PositiveDecimal get plannedQuantity; NonnegativeDecimal get confirmedQuantity; List<WorkAllocation> get allocations; List<WorkResult> get results;
/// Create a copy of WarehouseWorkLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WarehouseWorkLineCopyWith<WarehouseWorkLine> get copyWith => _$WarehouseWorkLineCopyWithImpl<WarehouseWorkLine>(this as WarehouseWorkLine, _$identity);

  /// Serializes this WarehouseWorkLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WarehouseWorkLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WarehouseWorkLine&&(identical(other.workLineId, _this.workLineId) || other.workLineId == _this.workLineId)&&(identical(other.lineNo, _this.lineNo) || other.lineNo == _this.lineNo)&&(identical(other.ownerPartyId, _this.ownerPartyId) || other.ownerPartyId == _this.ownerPartyId)&&(identical(other.productId, _this.productId) || other.productId == _this.productId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.plannedQuantity, _this.plannedQuantity) || other.plannedQuantity == _this.plannedQuantity)&&(identical(other.confirmedQuantity, _this.confirmedQuantity) || other.confirmedQuantity == _this.confirmedQuantity)&&const DeepCollectionEquality().equals(other.allocations, _this.allocations)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WarehouseWorkLine;
  return Object.hash(runtimeType,_this.workLineId,_this.lineNo,_this.ownerPartyId,_this.productId,_this.lotId,_this.sourceLocationId,_this.destinationLocationId,_this.plannedQuantity,_this.confirmedQuantity,const DeepCollectionEquality().hash(_this.allocations),const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as WarehouseWorkLine;
  return 'WarehouseWorkLine(workLineId: ${_this.workLineId}, lineNo: ${_this.lineNo}, ownerPartyId: ${_this.ownerPartyId}, productId: ${_this.productId}, lotId: ${_this.lotId}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, plannedQuantity: ${_this.plannedQuantity}, confirmedQuantity: ${_this.confirmedQuantity}, allocations: ${_this.allocations}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $WarehouseWorkLineCopyWith<$Res>  {
  factory $WarehouseWorkLineCopyWith(WarehouseWorkLine value, $Res Function(WarehouseWorkLine) _then) = _$WarehouseWorkLineCopyWithImpl;
@useResult
$Res call({
 String workLineId, int lineNo, String ownerPartyId, String productId, String? lotId, String? sourceLocationId, String? destinationLocationId, PositiveDecimal plannedQuantity, NonnegativeDecimal confirmedQuantity, List<WorkAllocation> allocations, List<WorkResult> results
});




}
/// @nodoc
class _$WarehouseWorkLineCopyWithImpl<$Res>
    implements $WarehouseWorkLineCopyWith<$Res> {
  _$WarehouseWorkLineCopyWithImpl(this._self, this._then);

  final WarehouseWorkLine _self;
  final $Res Function(WarehouseWorkLine) _then;

/// Create a copy of WarehouseWorkLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workLineId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? plannedQuantity = null,Object? confirmedQuantity = null,Object? allocations = null,Object? results = null,}) {
  return _then(WarehouseWorkLine(
workLineId: null == workLineId ? _self.workLineId : workLineId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as String?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as String?,plannedQuantity: null == plannedQuantity ? _self.plannedQuantity : plannedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,confirmedQuantity: null == confirmedQuantity ? _self.confirmedQuantity : confirmedQuantity // ignore: cast_nullable_to_non_nullable
as NonnegativeDecimal,allocations: null == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<WorkAllocation>,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<WorkResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [WarehouseWorkLine].
extension WarehouseWorkLinePatterns on WarehouseWorkLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WarehouseWorkLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WarehouseWorkLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WarehouseWorkLine value)  $default,){
final _that = this;
switch (_that) {
case _WarehouseWorkLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WarehouseWorkLine value)?  $default,){
final _that = this;
switch (_that) {
case _WarehouseWorkLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String workLineId,  int lineNo,  String ownerPartyId,  String productId,  String? lotId,  String? sourceLocationId,  String? destinationLocationId,  PositiveDecimal plannedQuantity,  NonnegativeDecimal confirmedQuantity,  List<WorkAllocation> allocations,  List<WorkResult> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WarehouseWorkLine() when $default != null:
return $default(_that.workLineId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.lotId,_that.sourceLocationId,_that.destinationLocationId,_that.plannedQuantity,_that.confirmedQuantity,_that.allocations,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String workLineId,  int lineNo,  String ownerPartyId,  String productId,  String? lotId,  String? sourceLocationId,  String? destinationLocationId,  PositiveDecimal plannedQuantity,  NonnegativeDecimal confirmedQuantity,  List<WorkAllocation> allocations,  List<WorkResult> results)  $default,) {final _that = this;
switch (_that) {
case _WarehouseWorkLine():
return $default(_that.workLineId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.lotId,_that.sourceLocationId,_that.destinationLocationId,_that.plannedQuantity,_that.confirmedQuantity,_that.allocations,_that.results);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String workLineId,  int lineNo,  String ownerPartyId,  String productId,  String? lotId,  String? sourceLocationId,  String? destinationLocationId,  PositiveDecimal plannedQuantity,  NonnegativeDecimal confirmedQuantity,  List<WorkAllocation> allocations,  List<WorkResult> results)?  $default,) {final _that = this;
switch (_that) {
case _WarehouseWorkLine() when $default != null:
return $default(_that.workLineId,_that.lineNo,_that.ownerPartyId,_that.productId,_that.lotId,_that.sourceLocationId,_that.destinationLocationId,_that.plannedQuantity,_that.confirmedQuantity,_that.allocations,_that.results);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WarehouseWorkLine implements WarehouseWorkLine {
  const _WarehouseWorkLine({required this.workLineId, required this.lineNo, required this.ownerPartyId, required this.productId, required this.lotId, required this.sourceLocationId, required this.destinationLocationId, required this.plannedQuantity, required this.confirmedQuantity, required  List<WorkAllocation> allocations, required  List<WorkResult> results}): _allocations = allocations,_results = results;
  factory _WarehouseWorkLine.fromJson(Map<String, dynamic> json) => _$WarehouseWorkLineFromJson(json);

@override final  String workLineId;
@override final  int lineNo;
@override final  String ownerPartyId;
@override final  String productId;
@override final  String? lotId;
@override final  String? sourceLocationId;
@override final  String? destinationLocationId;
@override final  PositiveDecimal plannedQuantity;
@override final  NonnegativeDecimal confirmedQuantity;
 final  List<WorkAllocation> _allocations;
@override List<WorkAllocation> get allocations {
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allocations);
}

 final  List<WorkResult> _results;
@override List<WorkResult> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of WarehouseWorkLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WarehouseWorkLineCopyWith<_WarehouseWorkLine> get copyWith => __$WarehouseWorkLineCopyWithImpl<_WarehouseWorkLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WarehouseWorkLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WarehouseWorkLine&&(identical(other.workLineId, workLineId) || other.workLineId == workLineId)&&(identical(other.lineNo, lineNo) || other.lineNo == lineNo)&&(identical(other.ownerPartyId, ownerPartyId) || other.ownerPartyId == ownerPartyId)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.plannedQuantity, plannedQuantity) || other.plannedQuantity == plannedQuantity)&&(identical(other.confirmedQuantity, confirmedQuantity) || other.confirmedQuantity == confirmedQuantity)&&const DeepCollectionEquality().equals(other.allocations, _allocations)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,workLineId,lineNo,ownerPartyId,productId,lotId,sourceLocationId,destinationLocationId,plannedQuantity,confirmedQuantity,const DeepCollectionEquality().hash(_allocations),const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'WarehouseWorkLine(workLineId: $workLineId, lineNo: $lineNo, ownerPartyId: $ownerPartyId, productId: $productId, lotId: $lotId, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, plannedQuantity: $plannedQuantity, confirmedQuantity: $confirmedQuantity, allocations: $allocations, results: $results)';
}


}

/// @nodoc
abstract mixin class _$WarehouseWorkLineCopyWith<$Res> implements $WarehouseWorkLineCopyWith<$Res> {
  factory _$WarehouseWorkLineCopyWith(_WarehouseWorkLine value, $Res Function(_WarehouseWorkLine) _then) = __$WarehouseWorkLineCopyWithImpl;
@override @useResult
$Res call({
 String workLineId, int lineNo, String ownerPartyId, String productId, String? lotId, String? sourceLocationId, String? destinationLocationId, PositiveDecimal plannedQuantity, NonnegativeDecimal confirmedQuantity, List<WorkAllocation> allocations, List<WorkResult> results
});




}
/// @nodoc
class __$WarehouseWorkLineCopyWithImpl<$Res>
    implements _$WarehouseWorkLineCopyWith<$Res> {
  __$WarehouseWorkLineCopyWithImpl(this._self, this._then);

  final _WarehouseWorkLine _self;
  final $Res Function(_WarehouseWorkLine) _then;

/// Create a copy of WarehouseWorkLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workLineId = null,Object? lineNo = null,Object? ownerPartyId = null,Object? productId = null,Object? lotId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? plannedQuantity = null,Object? confirmedQuantity = null,Object? allocations = null,Object? results = null,}) {
  return _then(_WarehouseWorkLine(
workLineId: null == workLineId ? _self.workLineId : workLineId // ignore: cast_nullable_to_non_nullable
as String,lineNo: null == lineNo ? _self.lineNo : lineNo // ignore: cast_nullable_to_non_nullable
as int,ownerPartyId: null == ownerPartyId ? _self.ownerPartyId : ownerPartyId // ignore: cast_nullable_to_non_nullable
as String,productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as String?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as String?,plannedQuantity: null == plannedQuantity ? _self.plannedQuantity : plannedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,confirmedQuantity: null == confirmedQuantity ? _self.confirmedQuantity : confirmedQuantity // ignore: cast_nullable_to_non_nullable
as NonnegativeDecimal,allocations: null == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<WorkAllocation>,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<WorkResult>,
  ));
}


}

// dart format on
