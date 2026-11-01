// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shipping_inspection_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShippingInspectionInput {

 int get partnerId; int get destinationOfficeId;
/// Create a copy of ShippingInspectionInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShippingInspectionInputCopyWith<ShippingInspectionInput> get copyWith => _$ShippingInspectionInputCopyWithImpl<ShippingInspectionInput>(this as ShippingInspectionInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShippingInspectionInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShippingInspectionInput&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId));
}


@override
int get hashCode {
  final _this = this as ShippingInspectionInput;
  return Object.hash(runtimeType,_this.partnerId,_this.destinationOfficeId);
}

@override
String toString() {
  final _this = this as ShippingInspectionInput;
  return 'ShippingInspectionInput(partnerId: ${_this.partnerId}, destinationOfficeId: ${_this.destinationOfficeId})';
}


}

/// @nodoc
abstract mixin class $ShippingInspectionInputCopyWith<$Res>  {
  factory $ShippingInspectionInputCopyWith(ShippingInspectionInput value, $Res Function(ShippingInspectionInput) _then) = _$ShippingInspectionInputCopyWithImpl;
@useResult
$Res call({
 int partnerId, int destinationOfficeId
});




}
/// @nodoc
class _$ShippingInspectionInputCopyWithImpl<$Res>
    implements $ShippingInspectionInputCopyWith<$Res> {
  _$ShippingInspectionInputCopyWithImpl(this._self, this._then);

  final ShippingInspectionInput _self;
  final $Res Function(ShippingInspectionInput) _then;

/// Create a copy of ShippingInspectionInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? destinationOfficeId = null,}) {
  return _then(ShippingInspectionInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,destinationOfficeId: null == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShippingInspectionInput].
extension ShippingInspectionInputPatterns on ShippingInspectionInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShippingInspectionInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShippingInspectionInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShippingInspectionInput value)  $default,){
final _that = this;
switch (_that) {
case _ShippingInspectionInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShippingInspectionInput value)?  $default,){
final _that = this;
switch (_that) {
case _ShippingInspectionInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int partnerId,  int destinationOfficeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShippingInspectionInput() when $default != null:
return $default(_that.partnerId,_that.destinationOfficeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int partnerId,  int destinationOfficeId)  $default,) {final _that = this;
switch (_that) {
case _ShippingInspectionInput():
return $default(_that.partnerId,_that.destinationOfficeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int partnerId,  int destinationOfficeId)?  $default,) {final _that = this;
switch (_that) {
case _ShippingInspectionInput() when $default != null:
return $default(_that.partnerId,_that.destinationOfficeId);case _:
  return null;

}
}

}

/// @nodoc


class _ShippingInspectionInput implements ShippingInspectionInput {
  const _ShippingInspectionInput({required this.partnerId, required this.destinationOfficeId});


@override final  int partnerId;
@override final  int destinationOfficeId;

/// Create a copy of ShippingInspectionInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShippingInspectionInputCopyWith<_ShippingInspectionInput> get copyWith => __$ShippingInspectionInputCopyWithImpl<_ShippingInspectionInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShippingInspectionInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,destinationOfficeId);
}

@override
String toString() {
    return 'ShippingInspectionInput(partnerId: $partnerId, destinationOfficeId: $destinationOfficeId)';
}


}

/// @nodoc
abstract mixin class _$ShippingInspectionInputCopyWith<$Res> implements $ShippingInspectionInputCopyWith<$Res> {
  factory _$ShippingInspectionInputCopyWith(_ShippingInspectionInput value, $Res Function(_ShippingInspectionInput) _then) = __$ShippingInspectionInputCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, int destinationOfficeId
});




}
/// @nodoc
class __$ShippingInspectionInputCopyWithImpl<$Res>
    implements _$ShippingInspectionInputCopyWith<$Res> {
  __$ShippingInspectionInputCopyWithImpl(this._self, this._then);

  final _ShippingInspectionInput _self;
  final $Res Function(_ShippingInspectionInput) _then;

/// Create a copy of ShippingInspectionInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? destinationOfficeId = null,}) {
  return _then(_ShippingInspectionInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,destinationOfficeId: null == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ShippingInspectionViewState {

 NavigationIntent? get navigationIntent; String get search; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; String? get error; int? get sourceLocationId; int? get upstreamOrderId; bool get shipmentConfirmed; bool get confirmationRequired; int? get reservationId; bool get allocationBusy; List<LogisticsStock> get stocks; List<LogisticsReservation> get reservations; LogisticsMasters? get masters; bool get busy; bool get resultSaved; List<LogisticsCandidate> get candidates; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; int? get partnerId; int? get destinationOfficeId; List<LogisticsWorkOrder> get upstreamOrders;
/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShippingInspectionViewStateCopyWith<ShippingInspectionViewState> get copyWith => _$ShippingInspectionViewStateCopyWithImpl<ShippingInspectionViewState>(this as ShippingInspectionViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShippingInspectionViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShippingInspectionViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.upstreamOrderId, _this.upstreamOrderId) || other.upstreamOrderId == _this.upstreamOrderId)&&(identical(other.shipmentConfirmed, _this.shipmentConfirmed) || other.shipmentConfirmed == _this.shipmentConfirmed)&&(identical(other.confirmationRequired, _this.confirmationRequired) || other.confirmationRequired == _this.confirmationRequired)&&(identical(other.reservationId, _this.reservationId) || other.reservationId == _this.reservationId)&&(identical(other.allocationBusy, _this.allocationBusy) || other.allocationBusy == _this.allocationBusy)&&const DeepCollectionEquality().equals(other.stocks, _this.stocks)&&const DeepCollectionEquality().equals(other.reservations, _this.reservations)&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.resultSaved, _this.resultSaved) || other.resultSaved == _this.resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&const DeepCollectionEquality().equals(other.upstreamOrders, _this.upstreamOrders));
}


@override
int get hashCode {
  final _this = this as ShippingInspectionViewState;
  return Object.hashAll([runtimeType,_this.navigationIntent,_this.search,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.error,_this.sourceLocationId,_this.upstreamOrderId,_this.shipmentConfirmed,_this.confirmationRequired,_this.reservationId,_this.allocationBusy,const DeepCollectionEquality().hash(_this.stocks),const DeepCollectionEquality().hash(_this.reservations),_this.masters,_this.busy,_this.resultSaved,const DeepCollectionEquality().hash(_this.candidates),_this.candidate,_this.order,_this.partnerId,_this.destinationOfficeId,const DeepCollectionEquality().hash(_this.upstreamOrders)]);
}

@override
String toString() {
  final _this = this as ShippingInspectionViewState;
  return 'ShippingInspectionViewState(navigationIntent: ${_this.navigationIntent}, search: ${_this.search}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, error: ${_this.error}, sourceLocationId: ${_this.sourceLocationId}, upstreamOrderId: ${_this.upstreamOrderId}, shipmentConfirmed: ${_this.shipmentConfirmed}, confirmationRequired: ${_this.confirmationRequired}, reservationId: ${_this.reservationId}, allocationBusy: ${_this.allocationBusy}, stocks: ${_this.stocks}, reservations: ${_this.reservations}, masters: ${_this.masters}, busy: ${_this.busy}, resultSaved: ${_this.resultSaved}, candidates: ${_this.candidates}, candidate: ${_this.candidate}, order: ${_this.order}, partnerId: ${_this.partnerId}, destinationOfficeId: ${_this.destinationOfficeId}, upstreamOrders: ${_this.upstreamOrders})';
}


}

/// @nodoc
abstract mixin class $ShippingInspectionViewStateCopyWith<$Res>  {
  factory $ShippingInspectionViewStateCopyWith(ShippingInspectionViewState value, $Res Function(ShippingInspectionViewState) _then) = _$ShippingInspectionViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String search, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? sourceLocationId, int? upstreamOrderId, bool shipmentConfirmed, bool confirmationRequired, int? reservationId, bool allocationBusy, List<LogisticsStock> stocks, List<LogisticsReservation> reservations, LogisticsMasters? masters, bool busy, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId, int? destinationOfficeId, List<LogisticsWorkOrder> upstreamOrders
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$ShippingInspectionViewStateCopyWithImpl<$Res>
    implements $ShippingInspectionViewStateCopyWith<$Res> {
  _$ShippingInspectionViewStateCopyWithImpl(this._self, this._then);

  final ShippingInspectionViewState _self;
  final $Res Function(ShippingInspectionViewState) _then;

/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? search = null,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? sourceLocationId = freezed,Object? upstreamOrderId = freezed,Object? shipmentConfirmed = null,Object? confirmationRequired = null,Object? reservationId = freezed,Object? allocationBusy = null,Object? stocks = null,Object? reservations = null,Object? masters = freezed,Object? busy = null,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,Object? destinationOfficeId = freezed,Object? upstreamOrders = null,}) {
  return _then(ShippingInspectionViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,upstreamOrderId: freezed == upstreamOrderId ? _self.upstreamOrderId : upstreamOrderId // ignore: cast_nullable_to_non_nullable
as int?,shipmentConfirmed: null == shipmentConfirmed ? _self.shipmentConfirmed : shipmentConfirmed // ignore: cast_nullable_to_non_nullable
as bool,confirmationRequired: null == confirmationRequired ? _self.confirmationRequired : confirmationRequired // ignore: cast_nullable_to_non_nullable
as bool,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,allocationBusy: null == allocationBusy ? _self.allocationBusy : allocationBusy // ignore: cast_nullable_to_non_nullable
as bool,stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self.reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,upstreamOrders: null == upstreamOrders ? _self.upstreamOrders : upstreamOrders // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkOrder>,
  ));
}
/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<$Res>? get masters {
    if (_self.masters == null) {
    return null;
  }

  return $LogisticsMastersCopyWith<$Res>(_self.masters!, (value) {
    return _then(_self.copyWith(masters: value));
  });
}/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCandidateCopyWith<$Res>? get candidate {
    if (_self.candidate == null) {
    return null;
  }

  return $LogisticsCandidateCopyWith<$Res>(_self.candidate!, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsWorkOrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $LogisticsWorkOrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}


/// Adds pattern-matching-related methods to [ShippingInspectionViewState].
extension ShippingInspectionViewStatePatterns on ShippingInspectionViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShippingInspectionViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShippingInspectionViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShippingInspectionViewState value)  $default,){
final _that = this;
switch (_that) {
case _ShippingInspectionViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShippingInspectionViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ShippingInspectionViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String search,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? upstreamOrderId,  bool shipmentConfirmed,  bool confirmationRequired,  int? reservationId,  bool allocationBusy,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  List<LogisticsWorkOrder> upstreamOrders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShippingInspectionViewState() when $default != null:
return $default(_that.navigationIntent,_that.search,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.upstreamOrderId,_that.shipmentConfirmed,_that.confirmationRequired,_that.reservationId,_that.allocationBusy,_that.stocks,_that.reservations,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.upstreamOrders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String search,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? upstreamOrderId,  bool shipmentConfirmed,  bool confirmationRequired,  int? reservationId,  bool allocationBusy,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  List<LogisticsWorkOrder> upstreamOrders)  $default,) {final _that = this;
switch (_that) {
case _ShippingInspectionViewState():
return $default(_that.navigationIntent,_that.search,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.upstreamOrderId,_that.shipmentConfirmed,_that.confirmationRequired,_that.reservationId,_that.allocationBusy,_that.stocks,_that.reservations,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.upstreamOrders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String search,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? upstreamOrderId,  bool shipmentConfirmed,  bool confirmationRequired,  int? reservationId,  bool allocationBusy,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  List<LogisticsWorkOrder> upstreamOrders)?  $default,) {final _that = this;
switch (_that) {
case _ShippingInspectionViewState() when $default != null:
return $default(_that.navigationIntent,_that.search,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.upstreamOrderId,_that.shipmentConfirmed,_that.confirmationRequired,_that.reservationId,_that.allocationBusy,_that.stocks,_that.reservations,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.upstreamOrders);case _:
  return null;

}
}

}

/// @nodoc


class _ShippingInspectionViewState extends ShippingInspectionViewState {
  const _ShippingInspectionViewState({this.navigationIntent, this.search = '', this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.error, this.sourceLocationId, this.upstreamOrderId, this.shipmentConfirmed = false, this.confirmationRequired = false, this.reservationId, this.allocationBusy = false,  List<LogisticsStock> stocks = const [],  List<LogisticsReservation> reservations = const [], this.masters, this.busy = false, this.resultSaved = false,  List<LogisticsCandidate> candidates = const [], this.candidate, this.order, this.partnerId, this.destinationOfficeId,  List<LogisticsWorkOrder> upstreamOrders = const []}): _stocks = stocks,_reservations = reservations,_candidates = candidates,_upstreamOrders = upstreamOrders,super._();


@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String search;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  String? error;
@override final  int? sourceLocationId;
@override final  int? upstreamOrderId;
@override@JsonKey() final  bool shipmentConfirmed;
@override@JsonKey() final  bool confirmationRequired;
@override final  int? reservationId;
@override@JsonKey() final  bool allocationBusy;
 final  List<LogisticsStock> _stocks;
@override@JsonKey() List<LogisticsStock> get stocks {
  if (_stocks is EqualUnmodifiableListView) return _stocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stocks);
}

 final  List<LogisticsReservation> _reservations;
@override@JsonKey() List<LogisticsReservation> get reservations {
  if (_reservations is EqualUnmodifiableListView) return _reservations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reservations);
}

@override final  LogisticsMasters? masters;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool resultSaved;
 final  List<LogisticsCandidate> _candidates;
@override@JsonKey() List<LogisticsCandidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override final  LogisticsCandidate? candidate;
@override final  LogisticsWorkOrder? order;
@override final  int? partnerId;
@override final  int? destinationOfficeId;
 final  List<LogisticsWorkOrder> _upstreamOrders;
@override@JsonKey() List<LogisticsWorkOrder> get upstreamOrders {
  if (_upstreamOrders is EqualUnmodifiableListView) return _upstreamOrders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upstreamOrders);
}


/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShippingInspectionViewStateCopyWith<_ShippingInspectionViewState> get copyWith => __$ShippingInspectionViewStateCopyWithImpl<_ShippingInspectionViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShippingInspectionViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.search, search) || other.search == search)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.error, error) || other.error == error)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.upstreamOrderId, upstreamOrderId) || other.upstreamOrderId == upstreamOrderId)&&(identical(other.shipmentConfirmed, shipmentConfirmed) || other.shipmentConfirmed == shipmentConfirmed)&&(identical(other.confirmationRequired, confirmationRequired) || other.confirmationRequired == confirmationRequired)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.allocationBusy, allocationBusy) || other.allocationBusy == allocationBusy)&&const DeepCollectionEquality().equals(other.stocks, _stocks)&&const DeepCollectionEquality().equals(other.reservations, _reservations)&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.resultSaved, resultSaved) || other.resultSaved == resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&const DeepCollectionEquality().equals(other.upstreamOrders, _upstreamOrders));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,navigationIntent,search,quantity,ownerOrgId,lotId,stockStatusId,error,sourceLocationId,upstreamOrderId,shipmentConfirmed,confirmationRequired,reservationId,allocationBusy,const DeepCollectionEquality().hash(_stocks),const DeepCollectionEquality().hash(_reservations),masters,busy,resultSaved,const DeepCollectionEquality().hash(_candidates),candidate,order,partnerId,destinationOfficeId,const DeepCollectionEquality().hash(_upstreamOrders)]);
}

@override
String toString() {
    return 'ShippingInspectionViewState(navigationIntent: $navigationIntent, search: $search, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, error: $error, sourceLocationId: $sourceLocationId, upstreamOrderId: $upstreamOrderId, shipmentConfirmed: $shipmentConfirmed, confirmationRequired: $confirmationRequired, reservationId: $reservationId, allocationBusy: $allocationBusy, stocks: $stocks, reservations: $reservations, masters: $masters, busy: $busy, resultSaved: $resultSaved, candidates: $candidates, candidate: $candidate, order: $order, partnerId: $partnerId, destinationOfficeId: $destinationOfficeId, upstreamOrders: $upstreamOrders)';
}


}

/// @nodoc
abstract mixin class _$ShippingInspectionViewStateCopyWith<$Res> implements $ShippingInspectionViewStateCopyWith<$Res> {
  factory _$ShippingInspectionViewStateCopyWith(_ShippingInspectionViewState value, $Res Function(_ShippingInspectionViewState) _then) = __$ShippingInspectionViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String search, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? sourceLocationId, int? upstreamOrderId, bool shipmentConfirmed, bool confirmationRequired, int? reservationId, bool allocationBusy, List<LogisticsStock> stocks, List<LogisticsReservation> reservations, LogisticsMasters? masters, bool busy, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId, int? destinationOfficeId, List<LogisticsWorkOrder> upstreamOrders
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$ShippingInspectionViewStateCopyWithImpl<$Res>
    implements _$ShippingInspectionViewStateCopyWith<$Res> {
  __$ShippingInspectionViewStateCopyWithImpl(this._self, this._then);

  final _ShippingInspectionViewState _self;
  final $Res Function(_ShippingInspectionViewState) _then;

/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? search = null,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? sourceLocationId = freezed,Object? upstreamOrderId = freezed,Object? shipmentConfirmed = null,Object? confirmationRequired = null,Object? reservationId = freezed,Object? allocationBusy = null,Object? stocks = null,Object? reservations = null,Object? masters = freezed,Object? busy = null,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,Object? destinationOfficeId = freezed,Object? upstreamOrders = null,}) {
  return _then(_ShippingInspectionViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,upstreamOrderId: freezed == upstreamOrderId ? _self.upstreamOrderId : upstreamOrderId // ignore: cast_nullable_to_non_nullable
as int?,shipmentConfirmed: null == shipmentConfirmed ? _self.shipmentConfirmed : shipmentConfirmed // ignore: cast_nullable_to_non_nullable
as bool,confirmationRequired: null == confirmationRequired ? _self.confirmationRequired : confirmationRequired // ignore: cast_nullable_to_non_nullable
as bool,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,allocationBusy: null == allocationBusy ? _self.allocationBusy : allocationBusy // ignore: cast_nullable_to_non_nullable
as bool,stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self._reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,upstreamOrders: null == upstreamOrders ? _self._upstreamOrders : upstreamOrders // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkOrder>,
  ));
}

/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<$Res>? get masters {
    if (_self.masters == null) {
    return null;
  }

  return $LogisticsMastersCopyWith<$Res>(_self.masters!, (value) {
    return _then(_self.copyWith(masters: value));
  });
}/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCandidateCopyWith<$Res>? get candidate {
    if (_self.candidate == null) {
    return null;
  }

  return $LogisticsCandidateCopyWith<$Res>(_self.candidate!, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}/// Create a copy of ShippingInspectionViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsWorkOrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $LogisticsWorkOrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}
}

// dart format on
