// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work_allocation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkAllocation {

 String get documentLineId; String get workLineId; PositiveDecimal get allocatedQuantity;
/// Create a copy of WorkAllocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkAllocationCopyWith<WorkAllocation> get copyWith => _$WorkAllocationCopyWithImpl<WorkAllocation>(this as WorkAllocation, _$identity);

  /// Serializes this WorkAllocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkAllocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkAllocation&&(identical(other.documentLineId, _this.documentLineId) || other.documentLineId == _this.documentLineId)&&(identical(other.workLineId, _this.workLineId) || other.workLineId == _this.workLineId)&&(identical(other.allocatedQuantity, _this.allocatedQuantity) || other.allocatedQuantity == _this.allocatedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkAllocation;
  return Object.hash(runtimeType,_this.documentLineId,_this.workLineId,_this.allocatedQuantity);
}

@override
String toString() {
  final _this = this as WorkAllocation;
  return 'WorkAllocation(documentLineId: ${_this.documentLineId}, workLineId: ${_this.workLineId}, allocatedQuantity: ${_this.allocatedQuantity})';
}


}

/// @nodoc
abstract mixin class $WorkAllocationCopyWith<$Res>  {
  factory $WorkAllocationCopyWith(WorkAllocation value, $Res Function(WorkAllocation) _then) = _$WorkAllocationCopyWithImpl;
@useResult
$Res call({
 String documentLineId, String workLineId, PositiveDecimal allocatedQuantity
});




}
/// @nodoc
class _$WorkAllocationCopyWithImpl<$Res>
    implements $WorkAllocationCopyWith<$Res> {
  _$WorkAllocationCopyWithImpl(this._self, this._then);

  final WorkAllocation _self;
  final $Res Function(WorkAllocation) _then;

/// Create a copy of WorkAllocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? documentLineId = null,Object? workLineId = null,Object? allocatedQuantity = null,}) {
  return _then(WorkAllocation(
documentLineId: null == documentLineId ? _self.documentLineId : documentLineId // ignore: cast_nullable_to_non_nullable
as String,workLineId: null == workLineId ? _self.workLineId : workLineId // ignore: cast_nullable_to_non_nullable
as String,allocatedQuantity: null == allocatedQuantity ? _self.allocatedQuantity : allocatedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkAllocation].
extension WorkAllocationPatterns on WorkAllocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkAllocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkAllocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkAllocation value)  $default,){
final _that = this;
switch (_that) {
case _WorkAllocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkAllocation value)?  $default,){
final _that = this;
switch (_that) {
case _WorkAllocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String documentLineId,  String workLineId,  PositiveDecimal allocatedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkAllocation() when $default != null:
return $default(_that.documentLineId,_that.workLineId,_that.allocatedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String documentLineId,  String workLineId,  PositiveDecimal allocatedQuantity)  $default,) {final _that = this;
switch (_that) {
case _WorkAllocation():
return $default(_that.documentLineId,_that.workLineId,_that.allocatedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String documentLineId,  String workLineId,  PositiveDecimal allocatedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _WorkAllocation() when $default != null:
return $default(_that.documentLineId,_that.workLineId,_that.allocatedQuantity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkAllocation implements WorkAllocation {
  const _WorkAllocation({required this.documentLineId, required this.workLineId, required this.allocatedQuantity});
  factory _WorkAllocation.fromJson(Map<String, dynamic> json) => _$WorkAllocationFromJson(json);

@override final  String documentLineId;
@override final  String workLineId;
@override final  PositiveDecimal allocatedQuantity;

/// Create a copy of WorkAllocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkAllocationCopyWith<_WorkAllocation> get copyWith => __$WorkAllocationCopyWithImpl<_WorkAllocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkAllocationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkAllocation&&(identical(other.documentLineId, documentLineId) || other.documentLineId == documentLineId)&&(identical(other.workLineId, workLineId) || other.workLineId == workLineId)&&(identical(other.allocatedQuantity, allocatedQuantity) || other.allocatedQuantity == allocatedQuantity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,documentLineId,workLineId,allocatedQuantity);
}

@override
String toString() {
    return 'WorkAllocation(documentLineId: $documentLineId, workLineId: $workLineId, allocatedQuantity: $allocatedQuantity)';
}


}

/// @nodoc
abstract mixin class _$WorkAllocationCopyWith<$Res> implements $WorkAllocationCopyWith<$Res> {
  factory _$WorkAllocationCopyWith(_WorkAllocation value, $Res Function(_WorkAllocation) _then) = __$WorkAllocationCopyWithImpl;
@override @useResult
$Res call({
 String documentLineId, String workLineId, PositiveDecimal allocatedQuantity
});




}
/// @nodoc
class __$WorkAllocationCopyWithImpl<$Res>
    implements _$WorkAllocationCopyWith<$Res> {
  __$WorkAllocationCopyWithImpl(this._self, this._then);

  final _WorkAllocation _self;
  final $Res Function(_WorkAllocation) _then;

/// Create a copy of WorkAllocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? documentLineId = null,Object? workLineId = null,Object? allocatedQuantity = null,}) {
  return _then(_WorkAllocation(
documentLineId: null == documentLineId ? _self.documentLineId : documentLineId // ignore: cast_nullable_to_non_nullable
as String,workLineId: null == workLineId ? _self.workLineId : workLineId // ignore: cast_nullable_to_non_nullable
as String,allocatedQuantity: null == allocatedQuantity ? _self.allocatedQuantity : allocatedQuantity // ignore: cast_nullable_to_non_nullable
as PositiveDecimal,
  ));
}


}

// dart format on
