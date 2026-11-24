// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_work_order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsWorkOrder {


/// Create a copy of LogisticsWorkOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkOrderCopyWith<LogisticsWorkOrder> get copyWith => _$LogisticsWorkOrderCopyWithImpl<LogisticsWorkOrder>(this as LogisticsWorkOrder, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkOrder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkOrder&&(identical(other.upstreamWorkOrderId, _this.upstreamWorkOrderId) || other.upstreamWorkOrderId == _this.upstreamWorkOrderId)&&(identical(other.workOrderId, _this.workOrderId) || other.workOrderId == _this.workOrderId)&&(identical(other.voucherDetailId, _this.voucherDetailId) || other.voucherDetailId == _this.voucherDetailId)&&(identical(other.sortingMethod, _this.sortingMethod) || other.sortingMethod == _this.sortingMethod)&&(identical(other.plannedQuantity, _this.plannedQuantity) || other.plannedQuantity == _this.plannedQuantity)&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkOrder;
  return Object.hash(runtimeType,_this.upstreamWorkOrderId,_this.workOrderId,_this.voucherDetailId,_this.sortingMethod,_this.plannedQuantity,_this.version,const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as LogisticsWorkOrder;
  return 'LogisticsWorkOrder(upstreamWorkOrderId: ${_this.upstreamWorkOrderId}, workOrderId: ${_this.workOrderId}, voucherDetailId: ${_this.voucherDetailId}, sortingMethod: ${_this.sortingMethod}, plannedQuantity: ${_this.plannedQuantity}, version: ${_this.version}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkOrderCopyWith<$Res>  {
  factory $LogisticsWorkOrderCopyWith(LogisticsWorkOrder value, $Res Function(LogisticsWorkOrder) _then) = _$LogisticsWorkOrderCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_upstreamWorkOrderId, toJson: LogisticsWorkOrder._write_upstreamWorkOrderId) int? upstreamWorkOrderId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_workOrderId, toJson: LogisticsWorkOrder._write_workOrderId) int workOrderId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_voucherDetailId, toJson: LogisticsWorkOrder._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_sortingMethod, toJson: LogisticsWorkOrder._write_sortingMethod) LogisticsWorkOrderSortingMethod? sortingMethod,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_plannedQuantity, toJson: LogisticsWorkOrder._write_plannedQuantity) int plannedQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_version, toJson: LogisticsWorkOrder._write_version) int version,@JsonKey(required: true, disallowNullValue: true) List<LogisticsWorkStep> steps
});




}
/// @nodoc
class _$LogisticsWorkOrderCopyWithImpl<$Res>
    implements $LogisticsWorkOrderCopyWith<$Res> {
  _$LogisticsWorkOrderCopyWithImpl(this._self, this._then);

  final LogisticsWorkOrder _self;
  final $Res Function(LogisticsWorkOrder) _then;

/// Create a copy of LogisticsWorkOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? upstreamWorkOrderId = freezed,Object? workOrderId = null,Object? voucherDetailId = null,Object? sortingMethod = freezed,Object? plannedQuantity = null,Object? version = null,Object? steps = null,}) {
  return _then(LogisticsWorkOrder(
upstreamWorkOrderId: freezed == upstreamWorkOrderId ? _self.upstreamWorkOrderId : upstreamWorkOrderId // ignore: cast_nullable_to_non_nullable
as int?,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int,voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,sortingMethod: freezed == sortingMethod ? _self.sortingMethod : sortingMethod // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrderSortingMethod?,plannedQuantity: null == plannedQuantity ? _self.plannedQuantity : plannedQuantity // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsWorkOrder].
extension LogisticsWorkOrderPatterns on LogisticsWorkOrder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsWorkOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsWorkOrder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsWorkOrder value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkOrder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsWorkOrder value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkOrder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_upstreamWorkOrderId, toJson: LogisticsWorkOrder._write_upstreamWorkOrderId)  int? upstreamWorkOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_workOrderId, toJson: LogisticsWorkOrder._write_workOrderId)  int workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_voucherDetailId, toJson: LogisticsWorkOrder._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, fromJson: LogisticsWorkOrder._read_sortingMethod, toJson: LogisticsWorkOrder._write_sortingMethod)  LogisticsWorkOrderSortingMethod? sortingMethod, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_plannedQuantity, toJson: LogisticsWorkOrder._write_plannedQuantity)  int plannedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_version, toJson: LogisticsWorkOrder._write_version)  int version, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsWorkStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkOrder() when $default != null:
return $default(_that.upstreamWorkOrderId,_that.workOrderId,_that.voucherDetailId,_that.sortingMethod,_that.plannedQuantity,_that.version,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_upstreamWorkOrderId, toJson: LogisticsWorkOrder._write_upstreamWorkOrderId)  int? upstreamWorkOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_workOrderId, toJson: LogisticsWorkOrder._write_workOrderId)  int workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_voucherDetailId, toJson: LogisticsWorkOrder._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, fromJson: LogisticsWorkOrder._read_sortingMethod, toJson: LogisticsWorkOrder._write_sortingMethod)  LogisticsWorkOrderSortingMethod? sortingMethod, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_plannedQuantity, toJson: LogisticsWorkOrder._write_plannedQuantity)  int plannedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_version, toJson: LogisticsWorkOrder._write_version)  int version, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsWorkStep> steps)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkOrder():
return $default(_that.upstreamWorkOrderId,_that.workOrderId,_that.voucherDetailId,_that.sortingMethod,_that.plannedQuantity,_that.version,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_upstreamWorkOrderId, toJson: LogisticsWorkOrder._write_upstreamWorkOrderId)  int? upstreamWorkOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_workOrderId, toJson: LogisticsWorkOrder._write_workOrderId)  int workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_voucherDetailId, toJson: LogisticsWorkOrder._write_voucherDetailId)  int voucherDetailId, @JsonKey(required: true, fromJson: LogisticsWorkOrder._read_sortingMethod, toJson: LogisticsWorkOrder._write_sortingMethod)  LogisticsWorkOrderSortingMethod? sortingMethod, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_plannedQuantity, toJson: LogisticsWorkOrder._write_plannedQuantity)  int plannedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_version, toJson: LogisticsWorkOrder._write_version)  int version, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsWorkStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkOrder() when $default != null:
return $default(_that.upstreamWorkOrderId,_that.workOrderId,_that.voucherDetailId,_that.sortingMethod,_that.plannedQuantity,_that.version,_that.steps);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkOrder extends LogisticsWorkOrder {
  const _LogisticsWorkOrder({@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_upstreamWorkOrderId, toJson: LogisticsWorkOrder._write_upstreamWorkOrderId) required this.upstreamWorkOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_workOrderId, toJson: LogisticsWorkOrder._write_workOrderId) required this.workOrderId, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_voucherDetailId, toJson: LogisticsWorkOrder._write_voucherDetailId) required this.voucherDetailId, @JsonKey(required: true, fromJson: LogisticsWorkOrder._read_sortingMethod, toJson: LogisticsWorkOrder._write_sortingMethod) required this.sortingMethod, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_plannedQuantity, toJson: LogisticsWorkOrder._write_plannedQuantity) required this.plannedQuantity, @JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_version, toJson: LogisticsWorkOrder._write_version) required this.version, @JsonKey(required: true, disallowNullValue: true) required  List<LogisticsWorkStep> steps}): _steps = steps,super(upstreamWorkOrderId: upstreamWorkOrderId, workOrderId: workOrderId, voucherDetailId: voucherDetailId, sortingMethod: sortingMethod, plannedQuantity: plannedQuantity, version: version, steps: steps);
  

@override@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_upstreamWorkOrderId, toJson: LogisticsWorkOrder._write_upstreamWorkOrderId) final  int? upstreamWorkOrderId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_workOrderId, toJson: LogisticsWorkOrder._write_workOrderId) final  int workOrderId;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_voucherDetailId, toJson: LogisticsWorkOrder._write_voucherDetailId) final  int voucherDetailId;
@override@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_sortingMethod, toJson: LogisticsWorkOrder._write_sortingMethod) final  LogisticsWorkOrderSortingMethod? sortingMethod;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_plannedQuantity, toJson: LogisticsWorkOrder._write_plannedQuantity) final  int plannedQuantity;
@override@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_version, toJson: LogisticsWorkOrder._write_version) final  int version;
 final  List<LogisticsWorkStep> _steps;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsWorkStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of LogisticsWorkOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsWorkOrderCopyWith<_LogisticsWorkOrder> get copyWith => __$LogisticsWorkOrderCopyWithImpl<_LogisticsWorkOrder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkOrder&&(identical(other.upstreamWorkOrderId, upstreamWorkOrderId) || other.upstreamWorkOrderId == upstreamWorkOrderId)&&(identical(other.workOrderId, workOrderId) || other.workOrderId == workOrderId)&&(identical(other.voucherDetailId, voucherDetailId) || other.voucherDetailId == voucherDetailId)&&(identical(other.sortingMethod, sortingMethod) || other.sortingMethod == sortingMethod)&&(identical(other.plannedQuantity, plannedQuantity) || other.plannedQuantity == plannedQuantity)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.steps, _steps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,upstreamWorkOrderId,workOrderId,voucherDetailId,sortingMethod,plannedQuantity,version,const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'LogisticsWorkOrder(upstreamWorkOrderId: $upstreamWorkOrderId, workOrderId: $workOrderId, voucherDetailId: $voucherDetailId, sortingMethod: $sortingMethod, plannedQuantity: $plannedQuantity, version: $version, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkOrderCopyWith<$Res> implements $LogisticsWorkOrderCopyWith<$Res> {
  factory _$LogisticsWorkOrderCopyWith(_LogisticsWorkOrder value, $Res Function(_LogisticsWorkOrder) _then) = __$LogisticsWorkOrderCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_upstreamWorkOrderId, toJson: LogisticsWorkOrder._write_upstreamWorkOrderId) int? upstreamWorkOrderId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_workOrderId, toJson: LogisticsWorkOrder._write_workOrderId) int workOrderId,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_voucherDetailId, toJson: LogisticsWorkOrder._write_voucherDetailId) int voucherDetailId,@JsonKey(required: true, fromJson: LogisticsWorkOrder._read_sortingMethod, toJson: LogisticsWorkOrder._write_sortingMethod) LogisticsWorkOrderSortingMethod? sortingMethod,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_plannedQuantity, toJson: LogisticsWorkOrder._write_plannedQuantity) int plannedQuantity,@JsonKey(required: true, disallowNullValue: true, fromJson: LogisticsWorkOrder._read_version, toJson: LogisticsWorkOrder._write_version) int version,@JsonKey(required: true, disallowNullValue: true) List<LogisticsWorkStep> steps
});




}
/// @nodoc
class __$LogisticsWorkOrderCopyWithImpl<$Res>
    implements _$LogisticsWorkOrderCopyWith<$Res> {
  __$LogisticsWorkOrderCopyWithImpl(this._self, this._then);

  final _LogisticsWorkOrder _self;
  final $Res Function(_LogisticsWorkOrder) _then;

/// Create a copy of LogisticsWorkOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? upstreamWorkOrderId = freezed,Object? workOrderId = null,Object? voucherDetailId = null,Object? sortingMethod = freezed,Object? plannedQuantity = null,Object? version = null,Object? steps = null,}) {
  return _then(_LogisticsWorkOrder(
upstreamWorkOrderId: freezed == upstreamWorkOrderId ? _self.upstreamWorkOrderId : upstreamWorkOrderId // ignore: cast_nullable_to_non_nullable
as int?,workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int,voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,sortingMethod: freezed == sortingMethod ? _self.sortingMethod : sortingMethod // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrderSortingMethod?,plannedQuantity: null == plannedQuantity ? _self.plannedQuantity : plannedQuantity // ignore: cast_nullable_to_non_nullable
as int,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkStep>,
  ));
}


}

// dart format on
