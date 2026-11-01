// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsMaster {

 int get id; String get label; int? get orgId;
/// Create a copy of LogisticsMaster
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsMasterCopyWith<LogisticsMaster> get copyWith => _$LogisticsMasterCopyWithImpl<LogisticsMaster>(this as LogisticsMaster, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsMaster;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsMaster&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId));
}


@override
int get hashCode {
  final _this = this as LogisticsMaster;
  return Object.hash(runtimeType,_this.id,_this.label,_this.orgId);
}

@override
String toString() {
  final _this = this as LogisticsMaster;
  return 'LogisticsMaster(id: ${_this.id}, label: ${_this.label}, orgId: ${_this.orgId})';
}


}

/// @nodoc
abstract mixin class $LogisticsMasterCopyWith<$Res>  {
  factory $LogisticsMasterCopyWith(LogisticsMaster value, $Res Function(LogisticsMaster) _then) = _$LogisticsMasterCopyWithImpl;
@useResult
$Res call({
 int id, String label, int? orgId
});




}
/// @nodoc
class _$LogisticsMasterCopyWithImpl<$Res>
    implements $LogisticsMasterCopyWith<$Res> {
  _$LogisticsMasterCopyWithImpl(this._self, this._then);

  final LogisticsMaster _self;
  final $Res Function(LogisticsMaster) _then;

/// Create a copy of LogisticsMaster
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? orgId = freezed,}) {
  return _then(LogisticsMaster(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,orgId: freezed == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsMaster].
extension LogisticsMasterPatterns on LogisticsMaster {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsMaster value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsMaster() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsMaster value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsMaster():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsMaster value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsMaster() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String label,  int? orgId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsMaster() when $default != null:
return $default(_that.id,_that.label,_that.orgId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String label,  int? orgId)  $default,) {final _that = this;
switch (_that) {
case _LogisticsMaster():
return $default(_that.id,_that.label,_that.orgId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String label,  int? orgId)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsMaster() when $default != null:
return $default(_that.id,_that.label,_that.orgId);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsMaster implements LogisticsMaster {
  const _LogisticsMaster({required this.id, required this.label, this.orgId});


@override final  int id;
@override final  String label;
@override final  int? orgId;

/// Create a copy of LogisticsMaster
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsMasterCopyWith<_LogisticsMaster> get copyWith => __$LogisticsMasterCopyWithImpl<_LogisticsMaster>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsMaster&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.orgId, orgId) || other.orgId == orgId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,label,orgId);
}

@override
String toString() {
    return 'LogisticsMaster(id: $id, label: $label, orgId: $orgId)';
}


}

/// @nodoc
abstract mixin class _$LogisticsMasterCopyWith<$Res> implements $LogisticsMasterCopyWith<$Res> {
  factory _$LogisticsMasterCopyWith(_LogisticsMaster value, $Res Function(_LogisticsMaster) _then) = __$LogisticsMasterCopyWithImpl;
@override @useResult
$Res call({
 int id, String label, int? orgId
});




}
/// @nodoc
class __$LogisticsMasterCopyWithImpl<$Res>
    implements _$LogisticsMasterCopyWith<$Res> {
  __$LogisticsMasterCopyWithImpl(this._self, this._then);

  final _LogisticsMaster _self;
  final $Res Function(_LogisticsMaster) _then;

/// Create a copy of LogisticsMaster
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? orgId = freezed,}) {
  return _then(_LogisticsMaster(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,orgId: freezed == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$LogisticsMasters {

 List<LogisticsMaster> get organizations; List<LogisticsMaster> get offices; List<LogisticsMaster> get items; List<LogisticsMaster> get locations; List<LogisticsMaster> get lots; List<LogisticsMaster> get stockStatuses;
/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<LogisticsMasters> get copyWith => _$LogisticsMastersCopyWithImpl<LogisticsMasters>(this as LogisticsMasters, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsMasters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsMasters&&const DeepCollectionEquality().equals(other.organizations, _this.organizations)&&const DeepCollectionEquality().equals(other.offices, _this.offices)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.locations, _this.locations)&&const DeepCollectionEquality().equals(other.lots, _this.lots)&&const DeepCollectionEquality().equals(other.stockStatuses, _this.stockStatuses));
}


@override
int get hashCode {
  final _this = this as LogisticsMasters;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.organizations),const DeepCollectionEquality().hash(_this.offices),const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.locations),const DeepCollectionEquality().hash(_this.lots),const DeepCollectionEquality().hash(_this.stockStatuses));
}

@override
String toString() {
  final _this = this as LogisticsMasters;
  return 'LogisticsMasters(organizations: ${_this.organizations}, offices: ${_this.offices}, items: ${_this.items}, locations: ${_this.locations}, lots: ${_this.lots}, stockStatuses: ${_this.stockStatuses})';
}


}

/// @nodoc
abstract mixin class $LogisticsMastersCopyWith<$Res>  {
  factory $LogisticsMastersCopyWith(LogisticsMasters value, $Res Function(LogisticsMasters) _then) = _$LogisticsMastersCopyWithImpl;
@useResult
$Res call({
 List<LogisticsMaster> organizations, List<LogisticsMaster> offices, List<LogisticsMaster> items, List<LogisticsMaster> locations, List<LogisticsMaster> lots, List<LogisticsMaster> stockStatuses
});




}
/// @nodoc
class _$LogisticsMastersCopyWithImpl<$Res>
    implements $LogisticsMastersCopyWith<$Res> {
  _$LogisticsMastersCopyWithImpl(this._self, this._then);

  final LogisticsMasters _self;
  final $Res Function(LogisticsMasters) _then;

/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? organizations = null,Object? offices = null,Object? items = null,Object? locations = null,Object? lots = null,Object? stockStatuses = null,}) {
  return _then(LogisticsMasters(
organizations: null == organizations ? _self.organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,offices: null == offices ? _self.offices : offices // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,lots: null == lots ? _self.lots : lots // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,stockStatuses: null == stockStatuses ? _self.stockStatuses : stockStatuses // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsMasters].
extension LogisticsMastersPatterns on LogisticsMasters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsMasters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsMasters value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsMasters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsMasters value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LogisticsMaster> organizations,  List<LogisticsMaster> offices,  List<LogisticsMaster> items,  List<LogisticsMaster> locations,  List<LogisticsMaster> lots,  List<LogisticsMaster> stockStatuses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
return $default(_that.organizations,_that.offices,_that.items,_that.locations,_that.lots,_that.stockStatuses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LogisticsMaster> organizations,  List<LogisticsMaster> offices,  List<LogisticsMaster> items,  List<LogisticsMaster> locations,  List<LogisticsMaster> lots,  List<LogisticsMaster> stockStatuses)  $default,) {final _that = this;
switch (_that) {
case _LogisticsMasters():
return $default(_that.organizations,_that.offices,_that.items,_that.locations,_that.lots,_that.stockStatuses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LogisticsMaster> organizations,  List<LogisticsMaster> offices,  List<LogisticsMaster> items,  List<LogisticsMaster> locations,  List<LogisticsMaster> lots,  List<LogisticsMaster> stockStatuses)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
return $default(_that.organizations,_that.offices,_that.items,_that.locations,_that.lots,_that.stockStatuses);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsMasters implements LogisticsMasters {
  const _LogisticsMasters({ List<LogisticsMaster> organizations = const [],  List<LogisticsMaster> offices = const [],  List<LogisticsMaster> items = const [],  List<LogisticsMaster> locations = const [],  List<LogisticsMaster> lots = const [],  List<LogisticsMaster> stockStatuses = const []}): _organizations = organizations,_offices = offices,_items = items,_locations = locations,_lots = lots,_stockStatuses = stockStatuses;


 final  List<LogisticsMaster> _organizations;
@override@JsonKey() List<LogisticsMaster> get organizations {
  if (_organizations is EqualUnmodifiableListView) return _organizations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_organizations);
}

 final  List<LogisticsMaster> _offices;
@override@JsonKey() List<LogisticsMaster> get offices {
  if (_offices is EqualUnmodifiableListView) return _offices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offices);
}

 final  List<LogisticsMaster> _items;
@override@JsonKey() List<LogisticsMaster> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<LogisticsMaster> _locations;
@override@JsonKey() List<LogisticsMaster> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}

 final  List<LogisticsMaster> _lots;
@override@JsonKey() List<LogisticsMaster> get lots {
  if (_lots is EqualUnmodifiableListView) return _lots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lots);
}

 final  List<LogisticsMaster> _stockStatuses;
@override@JsonKey() List<LogisticsMaster> get stockStatuses {
  if (_stockStatuses is EqualUnmodifiableListView) return _stockStatuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stockStatuses);
}


/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsMastersCopyWith<_LogisticsMasters> get copyWith => __$LogisticsMastersCopyWithImpl<_LogisticsMasters>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsMasters&&const DeepCollectionEquality().equals(other.organizations, _organizations)&&const DeepCollectionEquality().equals(other.offices, _offices)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.locations, _locations)&&const DeepCollectionEquality().equals(other.lots, _lots)&&const DeepCollectionEquality().equals(other.stockStatuses, _stockStatuses));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_organizations),const DeepCollectionEquality().hash(_offices),const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_locations),const DeepCollectionEquality().hash(_lots),const DeepCollectionEquality().hash(_stockStatuses));
}

@override
String toString() {
    return 'LogisticsMasters(organizations: $organizations, offices: $offices, items: $items, locations: $locations, lots: $lots, stockStatuses: $stockStatuses)';
}


}

/// @nodoc
abstract mixin class _$LogisticsMastersCopyWith<$Res> implements $LogisticsMastersCopyWith<$Res> {
  factory _$LogisticsMastersCopyWith(_LogisticsMasters value, $Res Function(_LogisticsMasters) _then) = __$LogisticsMastersCopyWithImpl;
@override @useResult
$Res call({
 List<LogisticsMaster> organizations, List<LogisticsMaster> offices, List<LogisticsMaster> items, List<LogisticsMaster> locations, List<LogisticsMaster> lots, List<LogisticsMaster> stockStatuses
});




}
/// @nodoc
class __$LogisticsMastersCopyWithImpl<$Res>
    implements _$LogisticsMastersCopyWith<$Res> {
  __$LogisticsMastersCopyWithImpl(this._self, this._then);

  final _LogisticsMasters _self;
  final $Res Function(_LogisticsMasters) _then;

/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? organizations = null,Object? offices = null,Object? items = null,Object? locations = null,Object? lots = null,Object? stockStatuses = null,}) {
  return _then(_LogisticsMasters(
organizations: null == organizations ? _self._organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,offices: null == offices ? _self._offices : offices // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,lots: null == lots ? _self._lots : lots // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,stockStatuses: null == stockStatuses ? _self._stockStatuses : stockStatuses // ignore: cast_nullable_to_non_nullable
as List<LogisticsMaster>,
  ));
}


}

/// @nodoc
mixin _$LogisticsCandidate {

 int get id; int get voucherId; String get voucherNumber; int get itemVariantId; String get itemLabel; num get quantity; int? get workOrderId; int? get deliveryToOfficeId; int? get deliveryFromOfficeId; String get voucherType; String get stockType;
/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCandidateCopyWith<LogisticsCandidate> get copyWith => _$LogisticsCandidateCopyWithImpl<LogisticsCandidate>(this as LogisticsCandidate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCandidate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCandidate&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.voucherId, _this.voucherId) || other.voucherId == _this.voucherId)&&(identical(other.voucherNumber, _this.voucherNumber) || other.voucherNumber == _this.voucherNumber)&&(identical(other.itemVariantId, _this.itemVariantId) || other.itemVariantId == _this.itemVariantId)&&(identical(other.itemLabel, _this.itemLabel) || other.itemLabel == _this.itemLabel)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.workOrderId, _this.workOrderId) || other.workOrderId == _this.workOrderId)&&(identical(other.deliveryToOfficeId, _this.deliveryToOfficeId) || other.deliveryToOfficeId == _this.deliveryToOfficeId)&&(identical(other.deliveryFromOfficeId, _this.deliveryFromOfficeId) || other.deliveryFromOfficeId == _this.deliveryFromOfficeId)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&(identical(other.stockType, _this.stockType) || other.stockType == _this.stockType));
}


@override
int get hashCode {
  final _this = this as LogisticsCandidate;
  return Object.hash(runtimeType,_this.id,_this.voucherId,_this.voucherNumber,_this.itemVariantId,_this.itemLabel,_this.quantity,_this.workOrderId,_this.deliveryToOfficeId,_this.deliveryFromOfficeId,_this.voucherType,_this.stockType);
}

@override
String toString() {
  final _this = this as LogisticsCandidate;
  return 'LogisticsCandidate(id: ${_this.id}, voucherId: ${_this.voucherId}, voucherNumber: ${_this.voucherNumber}, itemVariantId: ${_this.itemVariantId}, itemLabel: ${_this.itemLabel}, quantity: ${_this.quantity}, workOrderId: ${_this.workOrderId}, deliveryToOfficeId: ${_this.deliveryToOfficeId}, deliveryFromOfficeId: ${_this.deliveryFromOfficeId}, voucherType: ${_this.voucherType}, stockType: ${_this.stockType})';
}


}

/// @nodoc
abstract mixin class $LogisticsCandidateCopyWith<$Res>  {
  factory $LogisticsCandidateCopyWith(LogisticsCandidate value, $Res Function(LogisticsCandidate) _then) = _$LogisticsCandidateCopyWithImpl;
@useResult
$Res call({
 int id, int voucherId, String voucherNumber, int itemVariantId, String itemLabel, num quantity, int? workOrderId, int? deliveryToOfficeId, int? deliveryFromOfficeId, String voucherType, String stockType
});




}
/// @nodoc
class _$LogisticsCandidateCopyWithImpl<$Res>
    implements $LogisticsCandidateCopyWith<$Res> {
  _$LogisticsCandidateCopyWithImpl(this._self, this._then);

  final LogisticsCandidate _self;
  final $Res Function(LogisticsCandidate) _then;

/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? voucherId = null,Object? voucherNumber = null,Object? itemVariantId = null,Object? itemLabel = null,Object? quantity = null,Object? workOrderId = freezed,Object? deliveryToOfficeId = freezed,Object? deliveryFromOfficeId = freezed,Object? voucherType = null,Object? stockType = null,}) {
  return _then(LogisticsCandidate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as int,voucherNumber: null == voucherNumber ? _self.voucherNumber : voucherNumber // ignore: cast_nullable_to_non_nullable
as String,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,itemLabel: null == itemLabel ? _self.itemLabel : itemLabel // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,workOrderId: freezed == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,deliveryFromOfficeId: freezed == deliveryFromOfficeId ? _self.deliveryFromOfficeId : deliveryFromOfficeId // ignore: cast_nullable_to_non_nullable
as int?,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,stockType: null == stockType ? _self.stockType : stockType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCandidate].
extension LogisticsCandidatePatterns on LogisticsCandidate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCandidate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCandidate value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCandidate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCandidate value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int voucherId,  String voucherNumber,  int itemVariantId,  String itemLabel,  num quantity,  int? workOrderId,  int? deliveryToOfficeId,  int? deliveryFromOfficeId,  String voucherType,  String stockType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
return $default(_that.id,_that.voucherId,_that.voucherNumber,_that.itemVariantId,_that.itemLabel,_that.quantity,_that.workOrderId,_that.deliveryToOfficeId,_that.deliveryFromOfficeId,_that.voucherType,_that.stockType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int voucherId,  String voucherNumber,  int itemVariantId,  String itemLabel,  num quantity,  int? workOrderId,  int? deliveryToOfficeId,  int? deliveryFromOfficeId,  String voucherType,  String stockType)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCandidate():
return $default(_that.id,_that.voucherId,_that.voucherNumber,_that.itemVariantId,_that.itemLabel,_that.quantity,_that.workOrderId,_that.deliveryToOfficeId,_that.deliveryFromOfficeId,_that.voucherType,_that.stockType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int voucherId,  String voucherNumber,  int itemVariantId,  String itemLabel,  num quantity,  int? workOrderId,  int? deliveryToOfficeId,  int? deliveryFromOfficeId,  String voucherType,  String stockType)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCandidate() when $default != null:
return $default(_that.id,_that.voucherId,_that.voucherNumber,_that.itemVariantId,_that.itemLabel,_that.quantity,_that.workOrderId,_that.deliveryToOfficeId,_that.deliveryFromOfficeId,_that.voucherType,_that.stockType);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCandidate extends LogisticsCandidate {
  const _LogisticsCandidate({required this.id, required this.voucherId, required this.voucherNumber, required this.itemVariantId, required this.itemLabel, required this.quantity, this.workOrderId, this.deliveryToOfficeId, this.deliveryFromOfficeId, this.voucherType = '', this.stockType = ''}): super._();


@override final  int id;
@override final  int voucherId;
@override final  String voucherNumber;
@override final  int itemVariantId;
@override final  String itemLabel;
@override final  num quantity;
@override final  int? workOrderId;
@override final  int? deliveryToOfficeId;
@override final  int? deliveryFromOfficeId;
@override@JsonKey() final  String voucherType;
@override@JsonKey() final  String stockType;

/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCandidateCopyWith<_LogisticsCandidate> get copyWith => __$LogisticsCandidateCopyWithImpl<_LogisticsCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCandidate&&(identical(other.id, id) || other.id == id)&&(identical(other.voucherId, voucherId) || other.voucherId == voucherId)&&(identical(other.voucherNumber, voucherNumber) || other.voucherNumber == voucherNumber)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId)&&(identical(other.itemLabel, itemLabel) || other.itemLabel == itemLabel)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.workOrderId, workOrderId) || other.workOrderId == workOrderId)&&(identical(other.deliveryToOfficeId, deliveryToOfficeId) || other.deliveryToOfficeId == deliveryToOfficeId)&&(identical(other.deliveryFromOfficeId, deliveryFromOfficeId) || other.deliveryFromOfficeId == deliveryFromOfficeId)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.stockType, stockType) || other.stockType == stockType));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,voucherId,voucherNumber,itemVariantId,itemLabel,quantity,workOrderId,deliveryToOfficeId,deliveryFromOfficeId,voucherType,stockType);
}

@override
String toString() {
    return 'LogisticsCandidate(id: $id, voucherId: $voucherId, voucherNumber: $voucherNumber, itemVariantId: $itemVariantId, itemLabel: $itemLabel, quantity: $quantity, workOrderId: $workOrderId, deliveryToOfficeId: $deliveryToOfficeId, deliveryFromOfficeId: $deliveryFromOfficeId, voucherType: $voucherType, stockType: $stockType)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCandidateCopyWith<$Res> implements $LogisticsCandidateCopyWith<$Res> {
  factory _$LogisticsCandidateCopyWith(_LogisticsCandidate value, $Res Function(_LogisticsCandidate) _then) = __$LogisticsCandidateCopyWithImpl;
@override @useResult
$Res call({
 int id, int voucherId, String voucherNumber, int itemVariantId, String itemLabel, num quantity, int? workOrderId, int? deliveryToOfficeId, int? deliveryFromOfficeId, String voucherType, String stockType
});




}
/// @nodoc
class __$LogisticsCandidateCopyWithImpl<$Res>
    implements _$LogisticsCandidateCopyWith<$Res> {
  __$LogisticsCandidateCopyWithImpl(this._self, this._then);

  final _LogisticsCandidate _self;
  final $Res Function(_LogisticsCandidate) _then;

/// Create a copy of LogisticsCandidate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? voucherId = null,Object? voucherNumber = null,Object? itemVariantId = null,Object? itemLabel = null,Object? quantity = null,Object? workOrderId = freezed,Object? deliveryToOfficeId = freezed,Object? deliveryFromOfficeId = freezed,Object? voucherType = null,Object? stockType = null,}) {
  return _then(_LogisticsCandidate(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,voucherId: null == voucherId ? _self.voucherId : voucherId // ignore: cast_nullable_to_non_nullable
as int,voucherNumber: null == voucherNumber ? _self.voucherNumber : voucherNumber // ignore: cast_nullable_to_non_nullable
as String,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,itemLabel: null == itemLabel ? _self.itemLabel : itemLabel // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,workOrderId: freezed == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,deliveryFromOfficeId: freezed == deliveryFromOfficeId ? _self.deliveryFromOfficeId : deliveryFromOfficeId // ignore: cast_nullable_to_non_nullable
as int?,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,stockType: null == stockType ? _self.stockType : stockType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$LogisticsWorkStep {

 String get kind; num get completedQuantity;
/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkStepCopyWith<LogisticsWorkStep> get copyWith => _$LogisticsWorkStepCopyWithImpl<LogisticsWorkStep>(this as LogisticsWorkStep, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkStep&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.completedQuantity, _this.completedQuantity) || other.completedQuantity == _this.completedQuantity));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkStep;
  return Object.hash(runtimeType,_this.kind,_this.completedQuantity);
}

@override
String toString() {
  final _this = this as LogisticsWorkStep;
  return 'LogisticsWorkStep(kind: ${_this.kind}, completedQuantity: ${_this.completedQuantity})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkStepCopyWith<$Res>  {
  factory $LogisticsWorkStepCopyWith(LogisticsWorkStep value, $Res Function(LogisticsWorkStep) _then) = _$LogisticsWorkStepCopyWithImpl;
@useResult
$Res call({
 String kind, num completedQuantity
});




}
/// @nodoc
class _$LogisticsWorkStepCopyWithImpl<$Res>
    implements $LogisticsWorkStepCopyWith<$Res> {
  _$LogisticsWorkStepCopyWithImpl(this._self, this._then);

  final LogisticsWorkStep _self;
  final $Res Function(LogisticsWorkStep) _then;

/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? completedQuantity = null,}) {
  return _then(LogisticsWorkStep(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,completedQuantity: null == completedQuantity ? _self.completedQuantity : completedQuantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsWorkStep].
extension LogisticsWorkStepPatterns on LogisticsWorkStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsWorkStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsWorkStep value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsWorkStep value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  num completedQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
return $default(_that.kind,_that.completedQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  num completedQuantity)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkStep():
return $default(_that.kind,_that.completedQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  num completedQuantity)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkStep() when $default != null:
return $default(_that.kind,_that.completedQuantity);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkStep implements LogisticsWorkStep {
  const _LogisticsWorkStep({required this.kind, required this.completedQuantity});


@override final  String kind;
@override final  num completedQuantity;

/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsWorkStepCopyWith<_LogisticsWorkStep> get copyWith => __$LogisticsWorkStepCopyWithImpl<_LogisticsWorkStep>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkStep&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.completedQuantity, completedQuantity) || other.completedQuantity == completedQuantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,completedQuantity);
}

@override
String toString() {
    return 'LogisticsWorkStep(kind: $kind, completedQuantity: $completedQuantity)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkStepCopyWith<$Res> implements $LogisticsWorkStepCopyWith<$Res> {
  factory _$LogisticsWorkStepCopyWith(_LogisticsWorkStep value, $Res Function(_LogisticsWorkStep) _then) = __$LogisticsWorkStepCopyWithImpl;
@override @useResult
$Res call({
 String kind, num completedQuantity
});




}
/// @nodoc
class __$LogisticsWorkStepCopyWithImpl<$Res>
    implements _$LogisticsWorkStepCopyWith<$Res> {
  __$LogisticsWorkStepCopyWithImpl(this._self, this._then);

  final _LogisticsWorkStep _self;
  final $Res Function(_LogisticsWorkStep) _then;

/// Create a copy of LogisticsWorkStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? completedQuantity = null,}) {
  return _then(_LogisticsWorkStep(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,completedQuantity: null == completedQuantity ? _self.completedQuantity : completedQuantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

/// @nodoc
mixin _$LogisticsWorkOrder {

 int get id; num get quantity; int get version; List<LogisticsWorkStep> get steps;
/// Create a copy of LogisticsWorkOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkOrderCopyWith<LogisticsWorkOrder> get copyWith => _$LogisticsWorkOrderCopyWithImpl<LogisticsWorkOrder>(this as LogisticsWorkOrder, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkOrder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkOrder&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkOrder;
  return Object.hash(runtimeType,_this.id,_this.quantity,_this.version,const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as LogisticsWorkOrder;
  return 'LogisticsWorkOrder(id: ${_this.id}, quantity: ${_this.quantity}, version: ${_this.version}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkOrderCopyWith<$Res>  {
  factory $LogisticsWorkOrderCopyWith(LogisticsWorkOrder value, $Res Function(LogisticsWorkOrder) _then) = _$LogisticsWorkOrderCopyWithImpl;
@useResult
$Res call({
 int id, num quantity, int version, List<LogisticsWorkStep> steps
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? quantity = null,Object? version = null,Object? steps = null,}) {
  return _then(LogisticsWorkOrder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  num quantity,  int version,  List<LogisticsWorkStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkOrder() when $default != null:
return $default(_that.id,_that.quantity,_that.version,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  num quantity,  int version,  List<LogisticsWorkStep> steps)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkOrder():
return $default(_that.id,_that.quantity,_that.version,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  num quantity,  int version,  List<LogisticsWorkStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkOrder() when $default != null:
return $default(_that.id,_that.quantity,_that.version,_that.steps);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkOrder implements LogisticsWorkOrder {
  const _LogisticsWorkOrder({required this.id, required this.quantity, required this.version,  List<LogisticsWorkStep> steps = const []}): _steps = steps;


@override final  int id;
@override final  num quantity;
@override final  int version;
 final  List<LogisticsWorkStep> _steps;
@override@JsonKey() List<LogisticsWorkStep> get steps {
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkOrder&&(identical(other.id, id) || other.id == id)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.steps, _steps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,quantity,version,const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'LogisticsWorkOrder(id: $id, quantity: $quantity, version: $version, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkOrderCopyWith<$Res> implements $LogisticsWorkOrderCopyWith<$Res> {
  factory _$LogisticsWorkOrderCopyWith(_LogisticsWorkOrder value, $Res Function(_LogisticsWorkOrder) _then) = __$LogisticsWorkOrderCopyWithImpl;
@override @useResult
$Res call({
 int id, num quantity, int version, List<LogisticsWorkStep> steps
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? quantity = null,Object? version = null,Object? steps = null,}) {
  return _then(_LogisticsWorkOrder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkStep>,
  ));
}


}

/// @nodoc
mixin _$LogisticsStock {

 int get id; int get ownerOrgId; int get itemVariantId; int get locationId; int get lotId; int get stockStatusId; num get quantity; num get reservedQuantity; num get availableQuantity;
/// Create a copy of LogisticsStock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsStockCopyWith<LogisticsStock> get copyWith => _$LogisticsStockCopyWithImpl<LogisticsStock>(this as LogisticsStock, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsStock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsStock&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.itemVariantId, _this.itemVariantId) || other.itemVariantId == _this.itemVariantId)&&(identical(other.locationId, _this.locationId) || other.locationId == _this.locationId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.reservedQuantity, _this.reservedQuantity) || other.reservedQuantity == _this.reservedQuantity)&&(identical(other.availableQuantity, _this.availableQuantity) || other.availableQuantity == _this.availableQuantity));
}


@override
int get hashCode {
  final _this = this as LogisticsStock;
  return Object.hash(runtimeType,_this.id,_this.ownerOrgId,_this.itemVariantId,_this.locationId,_this.lotId,_this.stockStatusId,_this.quantity,_this.reservedQuantity,_this.availableQuantity);
}

@override
String toString() {
  final _this = this as LogisticsStock;
  return 'LogisticsStock(id: ${_this.id}, ownerOrgId: ${_this.ownerOrgId}, itemVariantId: ${_this.itemVariantId}, locationId: ${_this.locationId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, quantity: ${_this.quantity}, reservedQuantity: ${_this.reservedQuantity}, availableQuantity: ${_this.availableQuantity})';
}


}

/// @nodoc
abstract mixin class $LogisticsStockCopyWith<$Res>  {
  factory $LogisticsStockCopyWith(LogisticsStock value, $Res Function(LogisticsStock) _then) = _$LogisticsStockCopyWithImpl;
@useResult
$Res call({
 int id, int ownerOrgId, int itemVariantId, int locationId, int lotId, int stockStatusId, num quantity, num reservedQuantity, num availableQuantity
});




}
/// @nodoc
class _$LogisticsStockCopyWithImpl<$Res>
    implements $LogisticsStockCopyWith<$Res> {
  _$LogisticsStockCopyWithImpl(this._self, this._then);

  final LogisticsStock _self;
  final $Res Function(LogisticsStock) _then;

/// Create a copy of LogisticsStock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerOrgId = null,Object? itemVariantId = null,Object? locationId = null,Object? lotId = null,Object? stockStatusId = null,Object? quantity = null,Object? reservedQuantity = null,Object? availableQuantity = null,}) {
  return _then(LogisticsStock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,reservedQuantity: null == reservedQuantity ? _self.reservedQuantity : reservedQuantity // ignore: cast_nullable_to_non_nullable
as num,availableQuantity: null == availableQuantity ? _self.availableQuantity : availableQuantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsStock].
extension LogisticsStockPatterns on LogisticsStock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsStock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsStock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsStock value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsStock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsStock value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsStock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int ownerOrgId,  int itemVariantId,  int locationId,  int lotId,  int stockStatusId,  num quantity,  num reservedQuantity,  num availableQuantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsStock() when $default != null:
return $default(_that.id,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId,_that.quantity,_that.reservedQuantity,_that.availableQuantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int ownerOrgId,  int itemVariantId,  int locationId,  int lotId,  int stockStatusId,  num quantity,  num reservedQuantity,  num availableQuantity)  $default,) {final _that = this;
switch (_that) {
case _LogisticsStock():
return $default(_that.id,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId,_that.quantity,_that.reservedQuantity,_that.availableQuantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int ownerOrgId,  int itemVariantId,  int locationId,  int lotId,  int stockStatusId,  num quantity,  num reservedQuantity,  num availableQuantity)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsStock() when $default != null:
return $default(_that.id,_that.ownerOrgId,_that.itemVariantId,_that.locationId,_that.lotId,_that.stockStatusId,_that.quantity,_that.reservedQuantity,_that.availableQuantity);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsStock implements LogisticsStock {
  const _LogisticsStock({required this.id, required this.ownerOrgId, required this.itemVariantId, required this.locationId, required this.lotId, required this.stockStatusId, required this.quantity, required this.reservedQuantity, required this.availableQuantity});


@override final  int id;
@override final  int ownerOrgId;
@override final  int itemVariantId;
@override final  int locationId;
@override final  int lotId;
@override final  int stockStatusId;
@override final  num quantity;
@override final  num reservedQuantity;
@override final  num availableQuantity;

/// Create a copy of LogisticsStock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsStockCopyWith<_LogisticsStock> get copyWith => __$LogisticsStockCopyWithImpl<_LogisticsStock>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsStock&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.itemVariantId, itemVariantId) || other.itemVariantId == itemVariantId)&&(identical(other.locationId, locationId) || other.locationId == locationId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.reservedQuantity, reservedQuantity) || other.reservedQuantity == reservedQuantity)&&(identical(other.availableQuantity, availableQuantity) || other.availableQuantity == availableQuantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,ownerOrgId,itemVariantId,locationId,lotId,stockStatusId,quantity,reservedQuantity,availableQuantity);
}

@override
String toString() {
    return 'LogisticsStock(id: $id, ownerOrgId: $ownerOrgId, itemVariantId: $itemVariantId, locationId: $locationId, lotId: $lotId, stockStatusId: $stockStatusId, quantity: $quantity, reservedQuantity: $reservedQuantity, availableQuantity: $availableQuantity)';
}


}

/// @nodoc
abstract mixin class _$LogisticsStockCopyWith<$Res> implements $LogisticsStockCopyWith<$Res> {
  factory _$LogisticsStockCopyWith(_LogisticsStock value, $Res Function(_LogisticsStock) _then) = __$LogisticsStockCopyWithImpl;
@override @useResult
$Res call({
 int id, int ownerOrgId, int itemVariantId, int locationId, int lotId, int stockStatusId, num quantity, num reservedQuantity, num availableQuantity
});




}
/// @nodoc
class __$LogisticsStockCopyWithImpl<$Res>
    implements _$LogisticsStockCopyWith<$Res> {
  __$LogisticsStockCopyWithImpl(this._self, this._then);

  final _LogisticsStock _self;
  final $Res Function(_LogisticsStock) _then;

/// Create a copy of LogisticsStock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerOrgId = null,Object? itemVariantId = null,Object? locationId = null,Object? lotId = null,Object? stockStatusId = null,Object? quantity = null,Object? reservedQuantity = null,Object? availableQuantity = null,}) {
  return _then(_LogisticsStock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,itemVariantId: null == itemVariantId ? _self.itemVariantId : itemVariantId // ignore: cast_nullable_to_non_nullable
as int,locationId: null == locationId ? _self.locationId : locationId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,reservedQuantity: null == reservedQuantity ? _self.reservedQuantity : reservedQuantity // ignore: cast_nullable_to_non_nullable
as num,availableQuantity: null == availableQuantity ? _self.availableQuantity : availableQuantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

/// @nodoc
mixin _$LogisticsReservationAllocation {

 int get stockBalanceId; num get quantity;
/// Create a copy of LogisticsReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsReservationAllocationCopyWith<LogisticsReservationAllocation> get copyWith => _$LogisticsReservationAllocationCopyWithImpl<LogisticsReservationAllocation>(this as LogisticsReservationAllocation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsReservationAllocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsReservationAllocation&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as LogisticsReservationAllocation;
  return Object.hash(runtimeType,_this.stockBalanceId,_this.quantity);
}

@override
String toString() {
  final _this = this as LogisticsReservationAllocation;
  return 'LogisticsReservationAllocation(stockBalanceId: ${_this.stockBalanceId}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $LogisticsReservationAllocationCopyWith<$Res>  {
  factory $LogisticsReservationAllocationCopyWith(LogisticsReservationAllocation value, $Res Function(LogisticsReservationAllocation) _then) = _$LogisticsReservationAllocationCopyWithImpl;
@useResult
$Res call({
 int stockBalanceId, num quantity
});




}
/// @nodoc
class _$LogisticsReservationAllocationCopyWithImpl<$Res>
    implements $LogisticsReservationAllocationCopyWith<$Res> {
  _$LogisticsReservationAllocationCopyWithImpl(this._self, this._then);

  final LogisticsReservationAllocation _self;
  final $Res Function(LogisticsReservationAllocation) _then;

/// Create a copy of LogisticsReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stockBalanceId = null,Object? quantity = null,}) {
  return _then(LogisticsReservationAllocation(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsReservationAllocation].
extension LogisticsReservationAllocationPatterns on LogisticsReservationAllocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsReservationAllocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsReservationAllocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsReservationAllocation value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsReservationAllocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsReservationAllocation value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsReservationAllocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int stockBalanceId,  num quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsReservationAllocation() when $default != null:
return $default(_that.stockBalanceId,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int stockBalanceId,  num quantity)  $default,) {final _that = this;
switch (_that) {
case _LogisticsReservationAllocation():
return $default(_that.stockBalanceId,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int stockBalanceId,  num quantity)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsReservationAllocation() when $default != null:
return $default(_that.stockBalanceId,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsReservationAllocation implements LogisticsReservationAllocation {
  const _LogisticsReservationAllocation({required this.stockBalanceId, required this.quantity});


@override final  int stockBalanceId;
@override final  num quantity;

/// Create a copy of LogisticsReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsReservationAllocationCopyWith<_LogisticsReservationAllocation> get copyWith => __$LogisticsReservationAllocationCopyWithImpl<_LogisticsReservationAllocation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsReservationAllocation&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stockBalanceId,quantity);
}

@override
String toString() {
    return 'LogisticsReservationAllocation(stockBalanceId: $stockBalanceId, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$LogisticsReservationAllocationCopyWith<$Res> implements $LogisticsReservationAllocationCopyWith<$Res> {
  factory _$LogisticsReservationAllocationCopyWith(_LogisticsReservationAllocation value, $Res Function(_LogisticsReservationAllocation) _then) = __$LogisticsReservationAllocationCopyWithImpl;
@override @useResult
$Res call({
 int stockBalanceId, num quantity
});




}
/// @nodoc
class __$LogisticsReservationAllocationCopyWithImpl<$Res>
    implements _$LogisticsReservationAllocationCopyWith<$Res> {
  __$LogisticsReservationAllocationCopyWithImpl(this._self, this._then);

  final _LogisticsReservationAllocation _self;
  final $Res Function(_LogisticsReservationAllocation) _then;

/// Create a copy of LogisticsReservationAllocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stockBalanceId = null,Object? quantity = null,}) {
  return _then(_LogisticsReservationAllocation(
stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,
  ));
}


}

/// @nodoc
mixin _$LogisticsReservation {

 int get id; int get stockBalanceId; int get voucherDetailId; num get quantity; num get consumedQuantity; bool get released; int get version; List<LogisticsReservationAllocation> get allocations;
/// Create a copy of LogisticsReservation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsReservationCopyWith<LogisticsReservation> get copyWith => _$LogisticsReservationCopyWithImpl<LogisticsReservation>(this as LogisticsReservation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsReservation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsReservation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.voucherDetailId, _this.voucherDetailId) || other.voucherDetailId == _this.voucherDetailId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.consumedQuantity, _this.consumedQuantity) || other.consumedQuantity == _this.consumedQuantity)&&(identical(other.released, _this.released) || other.released == _this.released)&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.allocations, _this.allocations));
}


@override
int get hashCode {
  final _this = this as LogisticsReservation;
  return Object.hash(runtimeType,_this.id,_this.stockBalanceId,_this.voucherDetailId,_this.quantity,_this.consumedQuantity,_this.released,_this.version,const DeepCollectionEquality().hash(_this.allocations));
}

@override
String toString() {
  final _this = this as LogisticsReservation;
  return 'LogisticsReservation(id: ${_this.id}, stockBalanceId: ${_this.stockBalanceId}, voucherDetailId: ${_this.voucherDetailId}, quantity: ${_this.quantity}, consumedQuantity: ${_this.consumedQuantity}, released: ${_this.released}, version: ${_this.version}, allocations: ${_this.allocations})';
}


}

/// @nodoc
abstract mixin class $LogisticsReservationCopyWith<$Res>  {
  factory $LogisticsReservationCopyWith(LogisticsReservation value, $Res Function(LogisticsReservation) _then) = _$LogisticsReservationCopyWithImpl;
@useResult
$Res call({
 int id, int stockBalanceId, int voucherDetailId, num quantity, num consumedQuantity, bool released, int version, List<LogisticsReservationAllocation> allocations
});




}
/// @nodoc
class _$LogisticsReservationCopyWithImpl<$Res>
    implements $LogisticsReservationCopyWith<$Res> {
  _$LogisticsReservationCopyWithImpl(this._self, this._then);

  final LogisticsReservation _self;
  final $Res Function(LogisticsReservation) _then;

/// Create a copy of LogisticsReservation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stockBalanceId = null,Object? voucherDetailId = null,Object? quantity = null,Object? consumedQuantity = null,Object? released = null,Object? version = null,Object? allocations = null,}) {
  return _then(LogisticsReservation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,consumedQuantity: null == consumedQuantity ? _self.consumedQuantity : consumedQuantity // ignore: cast_nullable_to_non_nullable
as num,released: null == released ? _self.released : released // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,allocations: null == allocations ? _self.allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservationAllocation>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsReservation].
extension LogisticsReservationPatterns on LogisticsReservation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsReservation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsReservation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsReservation value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsReservation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsReservation value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsReservation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int stockBalanceId,  int voucherDetailId,  num quantity,  num consumedQuantity,  bool released,  int version,  List<LogisticsReservationAllocation> allocations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsReservation() when $default != null:
return $default(_that.id,_that.stockBalanceId,_that.voucherDetailId,_that.quantity,_that.consumedQuantity,_that.released,_that.version,_that.allocations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int stockBalanceId,  int voucherDetailId,  num quantity,  num consumedQuantity,  bool released,  int version,  List<LogisticsReservationAllocation> allocations)  $default,) {final _that = this;
switch (_that) {
case _LogisticsReservation():
return $default(_that.id,_that.stockBalanceId,_that.voucherDetailId,_that.quantity,_that.consumedQuantity,_that.released,_that.version,_that.allocations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int stockBalanceId,  int voucherDetailId,  num quantity,  num consumedQuantity,  bool released,  int version,  List<LogisticsReservationAllocation> allocations)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsReservation() when $default != null:
return $default(_that.id,_that.stockBalanceId,_that.voucherDetailId,_that.quantity,_that.consumedQuantity,_that.released,_that.version,_that.allocations);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsReservation implements LogisticsReservation {
  const _LogisticsReservation({required this.id, required this.stockBalanceId, required this.voucherDetailId, required this.quantity, required this.consumedQuantity, required this.released, required this.version,  List<LogisticsReservationAllocation> allocations = const []}): _allocations = allocations;


@override final  int id;
@override final  int stockBalanceId;
@override final  int voucherDetailId;
@override final  num quantity;
@override final  num consumedQuantity;
@override final  bool released;
@override final  int version;
 final  List<LogisticsReservationAllocation> _allocations;
@override@JsonKey() List<LogisticsReservationAllocation> get allocations {
  if (_allocations is EqualUnmodifiableListView) return _allocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allocations);
}


/// Create a copy of LogisticsReservation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsReservationCopyWith<_LogisticsReservation> get copyWith => __$LogisticsReservationCopyWithImpl<_LogisticsReservation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsReservation&&(identical(other.id, id) || other.id == id)&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.voucherDetailId, voucherDetailId) || other.voucherDetailId == voucherDetailId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.consumedQuantity, consumedQuantity) || other.consumedQuantity == consumedQuantity)&&(identical(other.released, released) || other.released == released)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.allocations, _allocations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,stockBalanceId,voucherDetailId,quantity,consumedQuantity,released,version,const DeepCollectionEquality().hash(_allocations));
}

@override
String toString() {
    return 'LogisticsReservation(id: $id, stockBalanceId: $stockBalanceId, voucherDetailId: $voucherDetailId, quantity: $quantity, consumedQuantity: $consumedQuantity, released: $released, version: $version, allocations: $allocations)';
}


}

/// @nodoc
abstract mixin class _$LogisticsReservationCopyWith<$Res> implements $LogisticsReservationCopyWith<$Res> {
  factory _$LogisticsReservationCopyWith(_LogisticsReservation value, $Res Function(_LogisticsReservation) _then) = __$LogisticsReservationCopyWithImpl;
@override @useResult
$Res call({
 int id, int stockBalanceId, int voucherDetailId, num quantity, num consumedQuantity, bool released, int version, List<LogisticsReservationAllocation> allocations
});




}
/// @nodoc
class __$LogisticsReservationCopyWithImpl<$Res>
    implements _$LogisticsReservationCopyWith<$Res> {
  __$LogisticsReservationCopyWithImpl(this._self, this._then);

  final _LogisticsReservation _self;
  final $Res Function(_LogisticsReservation) _then;

/// Create a copy of LogisticsReservation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stockBalanceId = null,Object? voucherDetailId = null,Object? quantity = null,Object? consumedQuantity = null,Object? released = null,Object? version = null,Object? allocations = null,}) {
  return _then(_LogisticsReservation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,voucherDetailId: null == voucherDetailId ? _self.voucherDetailId : voucherDetailId // ignore: cast_nullable_to_non_nullable
as int,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,consumedQuantity: null == consumedQuantity ? _self.consumedQuantity : consumedQuantity // ignore: cast_nullable_to_non_nullable
as num,released: null == released ? _self.released : released // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,allocations: null == allocations ? _self._allocations : allocations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservationAllocation>,
  ));
}


}

/// @nodoc
mixin _$LogisticsAllocations {

 List<LogisticsStock> get stocks; List<LogisticsReservation> get reservations;
/// Create a copy of LogisticsAllocations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsAllocationsCopyWith<LogisticsAllocations> get copyWith => _$LogisticsAllocationsCopyWithImpl<LogisticsAllocations>(this as LogisticsAllocations, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsAllocations;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsAllocations&&const DeepCollectionEquality().equals(other.stocks, _this.stocks)&&const DeepCollectionEquality().equals(other.reservations, _this.reservations));
}


@override
int get hashCode {
  final _this = this as LogisticsAllocations;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.stocks),const DeepCollectionEquality().hash(_this.reservations));
}

@override
String toString() {
  final _this = this as LogisticsAllocations;
  return 'LogisticsAllocations(stocks: ${_this.stocks}, reservations: ${_this.reservations})';
}


}

/// @nodoc
abstract mixin class $LogisticsAllocationsCopyWith<$Res>  {
  factory $LogisticsAllocationsCopyWith(LogisticsAllocations value, $Res Function(LogisticsAllocations) _then) = _$LogisticsAllocationsCopyWithImpl;
@useResult
$Res call({
 List<LogisticsStock> stocks, List<LogisticsReservation> reservations
});




}
/// @nodoc
class _$LogisticsAllocationsCopyWithImpl<$Res>
    implements $LogisticsAllocationsCopyWith<$Res> {
  _$LogisticsAllocationsCopyWithImpl(this._self, this._then);

  final LogisticsAllocations _self;
  final $Res Function(LogisticsAllocations) _then;

/// Create a copy of LogisticsAllocations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stocks = null,Object? reservations = null,}) {
  return _then(LogisticsAllocations(
stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self.reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsAllocations].
extension LogisticsAllocationsPatterns on LogisticsAllocations {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsAllocations value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsAllocations() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsAllocations value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsAllocations():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsAllocations value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsAllocations() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LogisticsStock> stocks,  List<LogisticsReservation> reservations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsAllocations() when $default != null:
return $default(_that.stocks,_that.reservations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LogisticsStock> stocks,  List<LogisticsReservation> reservations)  $default,) {final _that = this;
switch (_that) {
case _LogisticsAllocations():
return $default(_that.stocks,_that.reservations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LogisticsStock> stocks,  List<LogisticsReservation> reservations)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsAllocations() when $default != null:
return $default(_that.stocks,_that.reservations);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsAllocations implements LogisticsAllocations {
  const _LogisticsAllocations({required  List<LogisticsStock> stocks, required  List<LogisticsReservation> reservations}): _stocks = stocks,_reservations = reservations;


 final  List<LogisticsStock> _stocks;
@override List<LogisticsStock> get stocks {
  if (_stocks is EqualUnmodifiableListView) return _stocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stocks);
}

 final  List<LogisticsReservation> _reservations;
@override List<LogisticsReservation> get reservations {
  if (_reservations is EqualUnmodifiableListView) return _reservations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reservations);
}


/// Create a copy of LogisticsAllocations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsAllocationsCopyWith<_LogisticsAllocations> get copyWith => __$LogisticsAllocationsCopyWithImpl<_LogisticsAllocations>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsAllocations&&const DeepCollectionEquality().equals(other.stocks, _stocks)&&const DeepCollectionEquality().equals(other.reservations, _reservations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_stocks),const DeepCollectionEquality().hash(_reservations));
}

@override
String toString() {
    return 'LogisticsAllocations(stocks: $stocks, reservations: $reservations)';
}


}

/// @nodoc
abstract mixin class _$LogisticsAllocationsCopyWith<$Res> implements $LogisticsAllocationsCopyWith<$Res> {
  factory _$LogisticsAllocationsCopyWith(_LogisticsAllocations value, $Res Function(_LogisticsAllocations) _then) = __$LogisticsAllocationsCopyWithImpl;
@override @useResult
$Res call({
 List<LogisticsStock> stocks, List<LogisticsReservation> reservations
});




}
/// @nodoc
class __$LogisticsAllocationsCopyWithImpl<$Res>
    implements _$LogisticsAllocationsCopyWith<$Res> {
  __$LogisticsAllocationsCopyWithImpl(this._self, this._then);

  final _LogisticsAllocations _self;
  final $Res Function(_LogisticsAllocations) _then;

/// Create a copy of LogisticsAllocations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stocks = null,Object? reservations = null,}) {
  return _then(_LogisticsAllocations(
stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self._reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,
  ));
}


}

/// @nodoc
mixin _$LogisticsCount {

 int get id; int get stockBalanceId; num get baselineQuantity; int get version; num? get countedQuantity; String? get approvedAt;
/// Create a copy of LogisticsCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCountCopyWith<LogisticsCount> get copyWith => _$LogisticsCountCopyWithImpl<LogisticsCount>(this as LogisticsCount, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCount&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stockBalanceId, _this.stockBalanceId) || other.stockBalanceId == _this.stockBalanceId)&&(identical(other.baselineQuantity, _this.baselineQuantity) || other.baselineQuantity == _this.baselineQuantity)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.countedQuantity, _this.countedQuantity) || other.countedQuantity == _this.countedQuantity)&&(identical(other.approvedAt, _this.approvedAt) || other.approvedAt == _this.approvedAt));
}


@override
int get hashCode {
  final _this = this as LogisticsCount;
  return Object.hash(runtimeType,_this.id,_this.stockBalanceId,_this.baselineQuantity,_this.version,_this.countedQuantity,_this.approvedAt);
}

@override
String toString() {
  final _this = this as LogisticsCount;
  return 'LogisticsCount(id: ${_this.id}, stockBalanceId: ${_this.stockBalanceId}, baselineQuantity: ${_this.baselineQuantity}, version: ${_this.version}, countedQuantity: ${_this.countedQuantity}, approvedAt: ${_this.approvedAt})';
}


}

/// @nodoc
abstract mixin class $LogisticsCountCopyWith<$Res>  {
  factory $LogisticsCountCopyWith(LogisticsCount value, $Res Function(LogisticsCount) _then) = _$LogisticsCountCopyWithImpl;
@useResult
$Res call({
 int id, int stockBalanceId, num baselineQuantity, int version, num? countedQuantity, String? approvedAt
});




}
/// @nodoc
class _$LogisticsCountCopyWithImpl<$Res>
    implements $LogisticsCountCopyWith<$Res> {
  _$LogisticsCountCopyWithImpl(this._self, this._then);

  final LogisticsCount _self;
  final $Res Function(LogisticsCount) _then;

/// Create a copy of LogisticsCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stockBalanceId = null,Object? baselineQuantity = null,Object? version = null,Object? countedQuantity = freezed,Object? approvedAt = freezed,}) {
  return _then(LogisticsCount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,baselineQuantity: null == baselineQuantity ? _self.baselineQuantity : baselineQuantity // ignore: cast_nullable_to_non_nullable
as num,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,countedQuantity: freezed == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as num?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCount].
extension LogisticsCountPatterns on LogisticsCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCount value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCount value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int stockBalanceId,  num baselineQuantity,  int version,  num? countedQuantity,  String? approvedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCount() when $default != null:
return $default(_that.id,_that.stockBalanceId,_that.baselineQuantity,_that.version,_that.countedQuantity,_that.approvedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int stockBalanceId,  num baselineQuantity,  int version,  num? countedQuantity,  String? approvedAt)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCount():
return $default(_that.id,_that.stockBalanceId,_that.baselineQuantity,_that.version,_that.countedQuantity,_that.approvedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int stockBalanceId,  num baselineQuantity,  int version,  num? countedQuantity,  String? approvedAt)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCount() when $default != null:
return $default(_that.id,_that.stockBalanceId,_that.baselineQuantity,_that.version,_that.countedQuantity,_that.approvedAt);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCount implements LogisticsCount {
  const _LogisticsCount({required this.id, required this.stockBalanceId, required this.baselineQuantity, required this.version, this.countedQuantity, this.approvedAt});


@override final  int id;
@override final  int stockBalanceId;
@override final  num baselineQuantity;
@override final  int version;
@override final  num? countedQuantity;
@override final  String? approvedAt;

/// Create a copy of LogisticsCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCountCopyWith<_LogisticsCount> get copyWith => __$LogisticsCountCopyWithImpl<_LogisticsCount>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCount&&(identical(other.id, id) || other.id == id)&&(identical(other.stockBalanceId, stockBalanceId) || other.stockBalanceId == stockBalanceId)&&(identical(other.baselineQuantity, baselineQuantity) || other.baselineQuantity == baselineQuantity)&&(identical(other.version, version) || other.version == version)&&(identical(other.countedQuantity, countedQuantity) || other.countedQuantity == countedQuantity)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,stockBalanceId,baselineQuantity,version,countedQuantity,approvedAt);
}

@override
String toString() {
    return 'LogisticsCount(id: $id, stockBalanceId: $stockBalanceId, baselineQuantity: $baselineQuantity, version: $version, countedQuantity: $countedQuantity, approvedAt: $approvedAt)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCountCopyWith<$Res> implements $LogisticsCountCopyWith<$Res> {
  factory _$LogisticsCountCopyWith(_LogisticsCount value, $Res Function(_LogisticsCount) _then) = __$LogisticsCountCopyWithImpl;
@override @useResult
$Res call({
 int id, int stockBalanceId, num baselineQuantity, int version, num? countedQuantity, String? approvedAt
});




}
/// @nodoc
class __$LogisticsCountCopyWithImpl<$Res>
    implements _$LogisticsCountCopyWith<$Res> {
  __$LogisticsCountCopyWithImpl(this._self, this._then);

  final _LogisticsCount _self;
  final $Res Function(_LogisticsCount) _then;

/// Create a copy of LogisticsCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stockBalanceId = null,Object? baselineQuantity = null,Object? version = null,Object? countedQuantity = freezed,Object? approvedAt = freezed,}) {
  return _then(_LogisticsCount(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,stockBalanceId: null == stockBalanceId ? _self.stockBalanceId : stockBalanceId // ignore: cast_nullable_to_non_nullable
as int,baselineQuantity: null == baselineQuantity ? _self.baselineQuantity : baselineQuantity // ignore: cast_nullable_to_non_nullable
as num,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,countedQuantity: freezed == countedQuantity ? _self.countedQuantity : countedQuantity // ignore: cast_nullable_to_non_nullable
as num?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$LogisticsCsvColumn {

 int get number; String get field;
/// Create a copy of LogisticsCsvColumn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCsvColumnCopyWith<LogisticsCsvColumn> get copyWith => _$LogisticsCsvColumnCopyWithImpl<LogisticsCsvColumn>(this as LogisticsCsvColumn, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCsvColumn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCsvColumn&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.field, _this.field) || other.field == _this.field));
}


@override
int get hashCode {
  final _this = this as LogisticsCsvColumn;
  return Object.hash(runtimeType,_this.number,_this.field);
}

@override
String toString() {
  final _this = this as LogisticsCsvColumn;
  return 'LogisticsCsvColumn(number: ${_this.number}, field: ${_this.field})';
}


}

/// @nodoc
abstract mixin class $LogisticsCsvColumnCopyWith<$Res>  {
  factory $LogisticsCsvColumnCopyWith(LogisticsCsvColumn value, $Res Function(LogisticsCsvColumn) _then) = _$LogisticsCsvColumnCopyWithImpl;
@useResult
$Res call({
 int number, String field
});




}
/// @nodoc
class _$LogisticsCsvColumnCopyWithImpl<$Res>
    implements $LogisticsCsvColumnCopyWith<$Res> {
  _$LogisticsCsvColumnCopyWithImpl(this._self, this._then);

  final LogisticsCsvColumn _self;
  final $Res Function(LogisticsCsvColumn) _then;

/// Create a copy of LogisticsCsvColumn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? number = null,Object? field = null,}) {
  return _then(LogisticsCsvColumn(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCsvColumn].
extension LogisticsCsvColumnPatterns on LogisticsCsvColumn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCsvColumn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCsvColumn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCsvColumn value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvColumn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCsvColumn value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvColumn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int number,  String field)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCsvColumn() when $default != null:
return $default(_that.number,_that.field);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int number,  String field)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvColumn():
return $default(_that.number,_that.field);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int number,  String field)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvColumn() when $default != null:
return $default(_that.number,_that.field);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCsvColumn implements LogisticsCsvColumn {
  const _LogisticsCsvColumn({required this.number, required this.field});


@override final  int number;
@override final  String field;

/// Create a copy of LogisticsCsvColumn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCsvColumnCopyWith<_LogisticsCsvColumn> get copyWith => __$LogisticsCsvColumnCopyWithImpl<_LogisticsCsvColumn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCsvColumn&&(identical(other.number, number) || other.number == number)&&(identical(other.field, field) || other.field == field));
}


@override
int get hashCode {
    return Object.hash(runtimeType,number,field);
}

@override
String toString() {
    return 'LogisticsCsvColumn(number: $number, field: $field)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCsvColumnCopyWith<$Res> implements $LogisticsCsvColumnCopyWith<$Res> {
  factory _$LogisticsCsvColumnCopyWith(_LogisticsCsvColumn value, $Res Function(_LogisticsCsvColumn) _then) = __$LogisticsCsvColumnCopyWithImpl;
@override @useResult
$Res call({
 int number, String field
});




}
/// @nodoc
class __$LogisticsCsvColumnCopyWithImpl<$Res>
    implements _$LogisticsCsvColumnCopyWith<$Res> {
  __$LogisticsCsvColumnCopyWithImpl(this._self, this._then);

  final _LogisticsCsvColumn _self;
  final $Res Function(_LogisticsCsvColumn) _then;

/// Create a copy of LogisticsCsvColumn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? number = null,Object? field = null,}) {
  return _then(_LogisticsCsvColumn(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$LogisticsCsvMapping {

 String get voucherType; List<LogisticsCsvColumn> get columns;
/// Create a copy of LogisticsCsvMapping
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCsvMappingCopyWith<LogisticsCsvMapping> get copyWith => _$LogisticsCsvMappingCopyWithImpl<LogisticsCsvMapping>(this as LogisticsCsvMapping, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCsvMapping;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCsvMapping&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&const DeepCollectionEquality().equals(other.columns, _this.columns));
}


@override
int get hashCode {
  final _this = this as LogisticsCsvMapping;
  return Object.hash(runtimeType,_this.voucherType,const DeepCollectionEquality().hash(_this.columns));
}

@override
String toString() {
  final _this = this as LogisticsCsvMapping;
  return 'LogisticsCsvMapping(voucherType: ${_this.voucherType}, columns: ${_this.columns})';
}


}

/// @nodoc
abstract mixin class $LogisticsCsvMappingCopyWith<$Res>  {
  factory $LogisticsCsvMappingCopyWith(LogisticsCsvMapping value, $Res Function(LogisticsCsvMapping) _then) = _$LogisticsCsvMappingCopyWithImpl;
@useResult
$Res call({
 String voucherType, List<LogisticsCsvColumn> columns
});




}
/// @nodoc
class _$LogisticsCsvMappingCopyWithImpl<$Res>
    implements $LogisticsCsvMappingCopyWith<$Res> {
  _$LogisticsCsvMappingCopyWithImpl(this._self, this._then);

  final LogisticsCsvMapping _self;
  final $Res Function(LogisticsCsvMapping) _then;

/// Create a copy of LogisticsCsvMapping
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(LogisticsCsvMapping(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvColumn>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCsvMapping].
extension LogisticsCsvMappingPatterns on LogisticsCsvMapping {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCsvMapping value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCsvMapping() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCsvMapping value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvMapping():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCsvMapping value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvMapping() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String voucherType,  List<LogisticsCsvColumn> columns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCsvMapping() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String voucherType,  List<LogisticsCsvColumn> columns)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvMapping():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String voucherType,  List<LogisticsCsvColumn> columns)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvMapping() when $default != null:
return $default(_that.voucherType,_that.columns);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCsvMapping implements LogisticsCsvMapping {
  const _LogisticsCsvMapping({required this.voucherType, required  List<LogisticsCsvColumn> columns}): _columns = columns;


@override final  String voucherType;
 final  List<LogisticsCsvColumn> _columns;
@override List<LogisticsCsvColumn> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}


/// Create a copy of LogisticsCsvMapping
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCsvMappingCopyWith<_LogisticsCsvMapping> get copyWith => __$LogisticsCsvMappingCopyWithImpl<_LogisticsCsvMapping>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCsvMapping&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&const DeepCollectionEquality().equals(other.columns, _columns));
}


@override
int get hashCode {
    return Object.hash(runtimeType,voucherType,const DeepCollectionEquality().hash(_columns));
}

@override
String toString() {
    return 'LogisticsCsvMapping(voucherType: $voucherType, columns: $columns)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCsvMappingCopyWith<$Res> implements $LogisticsCsvMappingCopyWith<$Res> {
  factory _$LogisticsCsvMappingCopyWith(_LogisticsCsvMapping value, $Res Function(_LogisticsCsvMapping) _then) = __$LogisticsCsvMappingCopyWithImpl;
@override @useResult
$Res call({
 String voucherType, List<LogisticsCsvColumn> columns
});




}
/// @nodoc
class __$LogisticsCsvMappingCopyWithImpl<$Res>
    implements _$LogisticsCsvMappingCopyWith<$Res> {
  __$LogisticsCsvMappingCopyWithImpl(this._self, this._then);

  final _LogisticsCsvMapping _self;
  final $Res Function(_LogisticsCsvMapping) _then;

/// Create a copy of LogisticsCsvMapping
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(_LogisticsCsvMapping(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvColumn>,
  ));
}


}

/// @nodoc
mixin _$LogisticsCsvSetting {

 int get orgId; String get code; String get name; int get skipRecords; List<LogisticsCsvMapping> get mappings; int? get id; int? get officeId; int get version;
/// Create a copy of LogisticsCsvSetting
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCsvSettingCopyWith<LogisticsCsvSetting> get copyWith => _$LogisticsCsvSettingCopyWithImpl<LogisticsCsvSetting>(this as LogisticsCsvSetting, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCsvSetting;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCsvSetting&&(identical(other.orgId, _this.orgId) || other.orgId == _this.orgId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _this.mappings)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.officeId, _this.officeId) || other.officeId == _this.officeId)&&(identical(other.version, _this.version) || other.version == _this.version));
}


@override
int get hashCode {
  final _this = this as LogisticsCsvSetting;
  return Object.hash(runtimeType,_this.orgId,_this.code,_this.name,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappings),_this.id,_this.officeId,_this.version);
}

@override
String toString() {
  final _this = this as LogisticsCsvSetting;
  return 'LogisticsCsvSetting(orgId: ${_this.orgId}, code: ${_this.code}, name: ${_this.name}, skipRecords: ${_this.skipRecords}, mappings: ${_this.mappings}, id: ${_this.id}, officeId: ${_this.officeId}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $LogisticsCsvSettingCopyWith<$Res>  {
  factory $LogisticsCsvSettingCopyWith(LogisticsCsvSetting value, $Res Function(LogisticsCsvSetting) _then) = _$LogisticsCsvSettingCopyWithImpl;
@useResult
$Res call({
 int orgId, String code, String name, int skipRecords, List<LogisticsCsvMapping> mappings, int? id, int? officeId, int version
});




}
/// @nodoc
class _$LogisticsCsvSettingCopyWithImpl<$Res>
    implements $LogisticsCsvSettingCopyWith<$Res> {
  _$LogisticsCsvSettingCopyWithImpl(this._self, this._then);

  final LogisticsCsvSetting _self;
  final $Res Function(LogisticsCsvSetting) _then;

/// Create a copy of LogisticsCsvSetting
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orgId = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,Object? id = freezed,Object? officeId = freezed,Object? version = null,}) {
  return _then(LogisticsCsvSetting(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self.mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvMapping>,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCsvSetting].
extension LogisticsCsvSettingPatterns on LogisticsCsvSetting {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCsvSetting value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCsvSetting() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCsvSetting value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvSetting():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCsvSetting value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvSetting() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int orgId,  String code,  String name,  int skipRecords,  List<LogisticsCsvMapping> mappings,  int? id,  int? officeId,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCsvSetting() when $default != null:
return $default(_that.orgId,_that.code,_that.name,_that.skipRecords,_that.mappings,_that.id,_that.officeId,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int orgId,  String code,  String name,  int skipRecords,  List<LogisticsCsvMapping> mappings,  int? id,  int? officeId,  int version)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvSetting():
return $default(_that.orgId,_that.code,_that.name,_that.skipRecords,_that.mappings,_that.id,_that.officeId,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int orgId,  String code,  String name,  int skipRecords,  List<LogisticsCsvMapping> mappings,  int? id,  int? officeId,  int version)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvSetting() when $default != null:
return $default(_that.orgId,_that.code,_that.name,_that.skipRecords,_that.mappings,_that.id,_that.officeId,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCsvSetting implements LogisticsCsvSetting {
  const _LogisticsCsvSetting({required this.orgId, required this.code, required this.name, required this.skipRecords, required  List<LogisticsCsvMapping> mappings, this.id, this.officeId, this.version = 1}): _mappings = mappings;


@override final  int orgId;
@override final  String code;
@override final  String name;
@override final  int skipRecords;
 final  List<LogisticsCsvMapping> _mappings;
@override List<LogisticsCsvMapping> get mappings {
  if (_mappings is EqualUnmodifiableListView) return _mappings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mappings);
}

@override final  int? id;
@override final  int? officeId;
@override@JsonKey() final  int version;

/// Create a copy of LogisticsCsvSetting
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCsvSettingCopyWith<_LogisticsCsvSetting> get copyWith => __$LogisticsCsvSettingCopyWithImpl<_LogisticsCsvSetting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCsvSetting&&(identical(other.orgId, orgId) || other.orgId == orgId)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappings, _mappings)&&(identical(other.id, id) || other.id == id)&&(identical(other.officeId, officeId) || other.officeId == officeId)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,orgId,code,name,skipRecords,const DeepCollectionEquality().hash(_mappings),id,officeId,version);
}

@override
String toString() {
    return 'LogisticsCsvSetting(orgId: $orgId, code: $code, name: $name, skipRecords: $skipRecords, mappings: $mappings, id: $id, officeId: $officeId, version: $version)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCsvSettingCopyWith<$Res> implements $LogisticsCsvSettingCopyWith<$Res> {
  factory _$LogisticsCsvSettingCopyWith(_LogisticsCsvSetting value, $Res Function(_LogisticsCsvSetting) _then) = __$LogisticsCsvSettingCopyWithImpl;
@override @useResult
$Res call({
 int orgId, String code, String name, int skipRecords, List<LogisticsCsvMapping> mappings, int? id, int? officeId, int version
});




}
/// @nodoc
class __$LogisticsCsvSettingCopyWithImpl<$Res>
    implements _$LogisticsCsvSettingCopyWith<$Res> {
  __$LogisticsCsvSettingCopyWithImpl(this._self, this._then);

  final _LogisticsCsvSetting _self;
  final $Res Function(_LogisticsCsvSetting) _then;

/// Create a copy of LogisticsCsvSetting
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orgId = null,Object? code = null,Object? name = null,Object? skipRecords = null,Object? mappings = null,Object? id = freezed,Object? officeId = freezed,Object? version = null,}) {
  return _then(_LogisticsCsvSetting(
orgId: null == orgId ? _self.orgId : orgId // ignore: cast_nullable_to_non_nullable
as int,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as int,mappings: null == mappings ? _self._mappings : mappings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvMapping>,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LogisticsImportJob {

 int get id; String get state; String? get failureCode; int get processedRecordCount;
/// Create a copy of LogisticsImportJob
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsImportJobCopyWith<LogisticsImportJob> get copyWith => _$LogisticsImportJobCopyWithImpl<LogisticsImportJob>(this as LogisticsImportJob, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsImportJob;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsImportJob&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.failureCode, _this.failureCode) || other.failureCode == _this.failureCode)&&(identical(other.processedRecordCount, _this.processedRecordCount) || other.processedRecordCount == _this.processedRecordCount));
}


@override
int get hashCode {
  final _this = this as LogisticsImportJob;
  return Object.hash(runtimeType,_this.id,_this.state,_this.failureCode,_this.processedRecordCount);
}

@override
String toString() {
  final _this = this as LogisticsImportJob;
  return 'LogisticsImportJob(id: ${_this.id}, state: ${_this.state}, failureCode: ${_this.failureCode}, processedRecordCount: ${_this.processedRecordCount})';
}


}

/// @nodoc
abstract mixin class $LogisticsImportJobCopyWith<$Res>  {
  factory $LogisticsImportJobCopyWith(LogisticsImportJob value, $Res Function(LogisticsImportJob) _then) = _$LogisticsImportJobCopyWithImpl;
@useResult
$Res call({
 int id, String state, String? failureCode, int processedRecordCount
});




}
/// @nodoc
class _$LogisticsImportJobCopyWithImpl<$Res>
    implements $LogisticsImportJobCopyWith<$Res> {
  _$LogisticsImportJobCopyWithImpl(this._self, this._then);

  final LogisticsImportJob _self;
  final $Res Function(LogisticsImportJob) _then;

/// Create a copy of LogisticsImportJob
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? state = null,Object? failureCode = freezed,Object? processedRecordCount = null,}) {
  return _then(LogisticsImportJob(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,processedRecordCount: null == processedRecordCount ? _self.processedRecordCount : processedRecordCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsImportJob].
extension LogisticsImportJobPatterns on LogisticsImportJob {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsImportJob value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsImportJob() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsImportJob value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsImportJob():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsImportJob value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsImportJob() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String state,  String? failureCode,  int processedRecordCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsImportJob() when $default != null:
return $default(_that.id,_that.state,_that.failureCode,_that.processedRecordCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String state,  String? failureCode,  int processedRecordCount)  $default,) {final _that = this;
switch (_that) {
case _LogisticsImportJob():
return $default(_that.id,_that.state,_that.failureCode,_that.processedRecordCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String state,  String? failureCode,  int processedRecordCount)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsImportJob() when $default != null:
return $default(_that.id,_that.state,_that.failureCode,_that.processedRecordCount);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsImportJob implements LogisticsImportJob {
  const _LogisticsImportJob({required this.id, required this.state, this.failureCode, this.processedRecordCount = 0});


@override final  int id;
@override final  String state;
@override final  String? failureCode;
@override@JsonKey() final  int processedRecordCount;

/// Create a copy of LogisticsImportJob
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsImportJobCopyWith<_LogisticsImportJob> get copyWith => __$LogisticsImportJobCopyWithImpl<_LogisticsImportJob>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsImportJob&&(identical(other.id, id) || other.id == id)&&(identical(other.state, state) || other.state == state)&&(identical(other.failureCode, failureCode) || other.failureCode == failureCode)&&(identical(other.processedRecordCount, processedRecordCount) || other.processedRecordCount == processedRecordCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,state,failureCode,processedRecordCount);
}

@override
String toString() {
    return 'LogisticsImportJob(id: $id, state: $state, failureCode: $failureCode, processedRecordCount: $processedRecordCount)';
}


}

/// @nodoc
abstract mixin class _$LogisticsImportJobCopyWith<$Res> implements $LogisticsImportJobCopyWith<$Res> {
  factory _$LogisticsImportJobCopyWith(_LogisticsImportJob value, $Res Function(_LogisticsImportJob) _then) = __$LogisticsImportJobCopyWithImpl;
@override @useResult
$Res call({
 int id, String state, String? failureCode, int processedRecordCount
});




}
/// @nodoc
class __$LogisticsImportJobCopyWithImpl<$Res>
    implements _$LogisticsImportJobCopyWith<$Res> {
  __$LogisticsImportJobCopyWithImpl(this._self, this._then);

  final _LogisticsImportJob _self;
  final $Res Function(_LogisticsImportJob) _then;

/// Create a copy of LogisticsImportJob
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? state = null,Object? failureCode = freezed,Object? processedRecordCount = null,}) {
  return _then(_LogisticsImportJob(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,failureCode: freezed == failureCode ? _self.failureCode : failureCode // ignore: cast_nullable_to_non_nullable
as String?,processedRecordCount: null == processedRecordCount ? _self.processedRecordCount : processedRecordCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LogisticsCsvFile {

 String get name; List<int> get bytes;
/// Create a copy of LogisticsCsvFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCsvFileCopyWith<LogisticsCsvFile> get copyWith => _$LogisticsCsvFileCopyWithImpl<LogisticsCsvFile>(this as LogisticsCsvFile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCsvFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCsvFile&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.bytes, _this.bytes));
}


@override
int get hashCode {
  final _this = this as LogisticsCsvFile;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.bytes));
}

@override
String toString() {
  final _this = this as LogisticsCsvFile;
  return 'LogisticsCsvFile(name: ${_this.name}, bytes: ${_this.bytes})';
}


}

/// @nodoc
abstract mixin class $LogisticsCsvFileCopyWith<$Res>  {
  factory $LogisticsCsvFileCopyWith(LogisticsCsvFile value, $Res Function(LogisticsCsvFile) _then) = _$LogisticsCsvFileCopyWithImpl;
@useResult
$Res call({
 String name, List<int> bytes
});




}
/// @nodoc
class _$LogisticsCsvFileCopyWithImpl<$Res>
    implements $LogisticsCsvFileCopyWith<$Res> {
  _$LogisticsCsvFileCopyWithImpl(this._self, this._then);

  final LogisticsCsvFile _self;
  final $Res Function(LogisticsCsvFile) _then;

/// Create a copy of LogisticsCsvFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? bytes = null,}) {
  return _then(LogisticsCsvFile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCsvFile].
extension LogisticsCsvFilePatterns on LogisticsCsvFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCsvFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCsvFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCsvFile value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCsvFile value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCsvFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  List<int> bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCsvFile() when $default != null:
return $default(_that.name,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  List<int> bytes)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvFile():
return $default(_that.name,_that.bytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  List<int> bytes)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCsvFile() when $default != null:
return $default(_that.name,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCsvFile implements LogisticsCsvFile {
  const _LogisticsCsvFile({required this.name, required  List<int> bytes}): _bytes = bytes;


@override final  String name;
 final  List<int> _bytes;
@override List<int> get bytes {
  if (_bytes is EqualUnmodifiableListView) return _bytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bytes);
}


/// Create a copy of LogisticsCsvFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCsvFileCopyWith<_LogisticsCsvFile> get copyWith => __$LogisticsCsvFileCopyWithImpl<_LogisticsCsvFile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCsvFile&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.bytes, _bytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_bytes));
}

@override
String toString() {
    return 'LogisticsCsvFile(name: $name, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCsvFileCopyWith<$Res> implements $LogisticsCsvFileCopyWith<$Res> {
  factory _$LogisticsCsvFileCopyWith(_LogisticsCsvFile value, $Res Function(_LogisticsCsvFile) _then) = __$LogisticsCsvFileCopyWithImpl;
@override @useResult
$Res call({
 String name, List<int> bytes
});




}
/// @nodoc
class __$LogisticsCsvFileCopyWithImpl<$Res>
    implements _$LogisticsCsvFileCopyWith<$Res> {
  __$LogisticsCsvFileCopyWithImpl(this._self, this._then);

  final _LogisticsCsvFile _self;
  final $Res Function(_LogisticsCsvFile) _then;

/// Create a copy of LogisticsCsvFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? bytes = null,}) {
  return _then(_LogisticsCsvFile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

/// @nodoc
mixin _$LogisticsWorkCommand {

 int get workOrderId; String get kind; num get quantity; int get ownerOrgId; int get lotId; int get stockStatusId; int? get sourceLocationId; int? get destinationLocationId; int? get deliveryToOfficeId; String? get containerCode; int? get reservationId;
/// Create a copy of LogisticsWorkCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsWorkCommandCopyWith<LogisticsWorkCommand> get copyWith => _$LogisticsWorkCommandCopyWithImpl<LogisticsWorkCommand>(this as LogisticsWorkCommand, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsWorkCommand;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsWorkCommand&&(identical(other.workOrderId, _this.workOrderId) || other.workOrderId == _this.workOrderId)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.deliveryToOfficeId, _this.deliveryToOfficeId) || other.deliveryToOfficeId == _this.deliveryToOfficeId)&&(identical(other.containerCode, _this.containerCode) || other.containerCode == _this.containerCode)&&(identical(other.reservationId, _this.reservationId) || other.reservationId == _this.reservationId));
}


@override
int get hashCode {
  final _this = this as LogisticsWorkCommand;
  return Object.hash(runtimeType,_this.workOrderId,_this.kind,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.sourceLocationId,_this.destinationLocationId,_this.deliveryToOfficeId,_this.containerCode,_this.reservationId);
}

@override
String toString() {
  final _this = this as LogisticsWorkCommand;
  return 'LogisticsWorkCommand(workOrderId: ${_this.workOrderId}, kind: ${_this.kind}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, deliveryToOfficeId: ${_this.deliveryToOfficeId}, containerCode: ${_this.containerCode}, reservationId: ${_this.reservationId})';
}


}

/// @nodoc
abstract mixin class $LogisticsWorkCommandCopyWith<$Res>  {
  factory $LogisticsWorkCommandCopyWith(LogisticsWorkCommand value, $Res Function(LogisticsWorkCommand) _then) = _$LogisticsWorkCommandCopyWithImpl;
@useResult
$Res call({
 int workOrderId, String kind, num quantity, int ownerOrgId, int lotId, int stockStatusId, int? sourceLocationId, int? destinationLocationId, int? deliveryToOfficeId, String? containerCode, int? reservationId
});




}
/// @nodoc
class _$LogisticsWorkCommandCopyWithImpl<$Res>
    implements $LogisticsWorkCommandCopyWith<$Res> {
  _$LogisticsWorkCommandCopyWithImpl(this._self, this._then);

  final LogisticsWorkCommand _self;
  final $Res Function(LogisticsWorkCommand) _then;

/// Create a copy of LogisticsWorkCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workOrderId = null,Object? kind = null,Object? quantity = null,Object? ownerOrgId = null,Object? lotId = null,Object? stockStatusId = null,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? deliveryToOfficeId = freezed,Object? containerCode = freezed,Object? reservationId = freezed,}) {
  return _then(LogisticsWorkCommand(
workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerCode: freezed == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String?,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsWorkCommand].
extension LogisticsWorkCommandPatterns on LogisticsWorkCommand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsWorkCommand value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsWorkCommand() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsWorkCommand value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkCommand():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsWorkCommand value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsWorkCommand() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int workOrderId,  String kind,  num quantity,  int ownerOrgId,  int lotId,  int stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  int? deliveryToOfficeId,  String? containerCode,  int? reservationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsWorkCommand() when $default != null:
return $default(_that.workOrderId,_that.kind,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.deliveryToOfficeId,_that.containerCode,_that.reservationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int workOrderId,  String kind,  num quantity,  int ownerOrgId,  int lotId,  int stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  int? deliveryToOfficeId,  String? containerCode,  int? reservationId)  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkCommand():
return $default(_that.workOrderId,_that.kind,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.deliveryToOfficeId,_that.containerCode,_that.reservationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int workOrderId,  String kind,  num quantity,  int ownerOrgId,  int lotId,  int stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  int? deliveryToOfficeId,  String? containerCode,  int? reservationId)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsWorkCommand() when $default != null:
return $default(_that.workOrderId,_that.kind,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.deliveryToOfficeId,_that.containerCode,_that.reservationId);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsWorkCommand implements LogisticsWorkCommand {
  const _LogisticsWorkCommand({required this.workOrderId, required this.kind, required this.quantity, required this.ownerOrgId, required this.lotId, required this.stockStatusId, this.sourceLocationId, this.destinationLocationId, this.deliveryToOfficeId, this.containerCode, this.reservationId});


@override final  int workOrderId;
@override final  String kind;
@override final  num quantity;
@override final  int ownerOrgId;
@override final  int lotId;
@override final  int stockStatusId;
@override final  int? sourceLocationId;
@override final  int? destinationLocationId;
@override final  int? deliveryToOfficeId;
@override final  String? containerCode;
@override final  int? reservationId;

/// Create a copy of LogisticsWorkCommand
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsWorkCommandCopyWith<_LogisticsWorkCommand> get copyWith => __$LogisticsWorkCommandCopyWithImpl<_LogisticsWorkCommand>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsWorkCommand&&(identical(other.workOrderId, workOrderId) || other.workOrderId == workOrderId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.deliveryToOfficeId, deliveryToOfficeId) || other.deliveryToOfficeId == deliveryToOfficeId)&&(identical(other.containerCode, containerCode) || other.containerCode == containerCode)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workOrderId,kind,quantity,ownerOrgId,lotId,stockStatusId,sourceLocationId,destinationLocationId,deliveryToOfficeId,containerCode,reservationId);
}

@override
String toString() {
    return 'LogisticsWorkCommand(workOrderId: $workOrderId, kind: $kind, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, deliveryToOfficeId: $deliveryToOfficeId, containerCode: $containerCode, reservationId: $reservationId)';
}


}

/// @nodoc
abstract mixin class _$LogisticsWorkCommandCopyWith<$Res> implements $LogisticsWorkCommandCopyWith<$Res> {
  factory _$LogisticsWorkCommandCopyWith(_LogisticsWorkCommand value, $Res Function(_LogisticsWorkCommand) _then) = __$LogisticsWorkCommandCopyWithImpl;
@override @useResult
$Res call({
 int workOrderId, String kind, num quantity, int ownerOrgId, int lotId, int stockStatusId, int? sourceLocationId, int? destinationLocationId, int? deliveryToOfficeId, String? containerCode, int? reservationId
});




}
/// @nodoc
class __$LogisticsWorkCommandCopyWithImpl<$Res>
    implements _$LogisticsWorkCommandCopyWith<$Res> {
  __$LogisticsWorkCommandCopyWithImpl(this._self, this._then);

  final _LogisticsWorkCommand _self;
  final $Res Function(_LogisticsWorkCommand) _then;

/// Create a copy of LogisticsWorkCommand
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workOrderId = null,Object? kind = null,Object? quantity = null,Object? ownerOrgId = null,Object? lotId = null,Object? stockStatusId = null,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? deliveryToOfficeId = freezed,Object? containerCode = freezed,Object? reservationId = freezed,}) {
  return _then(_LogisticsWorkCommand(
workOrderId: null == workOrderId ? _self.workOrderId : workOrderId // ignore: cast_nullable_to_non_nullable
as int,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,lotId: null == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int,stockStatusId: null == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,deliveryToOfficeId: freezed == deliveryToOfficeId ? _self.deliveryToOfficeId : deliveryToOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerCode: freezed == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String?,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
