// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picking_work_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickingWorkInput {

 int get partnerId; int get officeId; int get candidateId;
/// Create a copy of PickingWorkInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickingWorkInputCopyWith<PickingWorkInput> get copyWith => _$PickingWorkInputCopyWithImpl<PickingWorkInput>(this as PickingWorkInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PickingWorkInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingWorkInput&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.officeId, _this.officeId) || other.officeId == _this.officeId)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId));
}


@override
int get hashCode {
  final _this = this as PickingWorkInput;
  return Object.hash(runtimeType,_this.partnerId,_this.officeId,_this.candidateId);
}

@override
String toString() {
  final _this = this as PickingWorkInput;
  return 'PickingWorkInput(partnerId: ${_this.partnerId}, officeId: ${_this.officeId}, candidateId: ${_this.candidateId})';
}


}

/// @nodoc
abstract mixin class $PickingWorkInputCopyWith<$Res>  {
  factory $PickingWorkInputCopyWith(PickingWorkInput value, $Res Function(PickingWorkInput) _then) = _$PickingWorkInputCopyWithImpl;
@useResult
$Res call({
 int partnerId, int officeId, int candidateId
});




}
/// @nodoc
class _$PickingWorkInputCopyWithImpl<$Res>
    implements $PickingWorkInputCopyWith<$Res> {
  _$PickingWorkInputCopyWithImpl(this._self, this._then);

  final PickingWorkInput _self;
  final $Res Function(PickingWorkInput) _then;

/// Create a copy of PickingWorkInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? officeId = null,Object? candidateId = null,}) {
  return _then(PickingWorkInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,officeId: null == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PickingWorkInput].
extension PickingWorkInputPatterns on PickingWorkInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickingWorkInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickingWorkInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickingWorkInput value)  $default,){
final _that = this;
switch (_that) {
case _PickingWorkInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickingWorkInput value)?  $default,){
final _that = this;
switch (_that) {
case _PickingWorkInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int partnerId,  int officeId,  int candidateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickingWorkInput() when $default != null:
return $default(_that.partnerId,_that.officeId,_that.candidateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int partnerId,  int officeId,  int candidateId)  $default,) {final _that = this;
switch (_that) {
case _PickingWorkInput():
return $default(_that.partnerId,_that.officeId,_that.candidateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int partnerId,  int officeId,  int candidateId)?  $default,) {final _that = this;
switch (_that) {
case _PickingWorkInput() when $default != null:
return $default(_that.partnerId,_that.officeId,_that.candidateId);case _:
  return null;

}
}

}

/// @nodoc


class _PickingWorkInput implements PickingWorkInput {
  const _PickingWorkInput({required this.partnerId, required this.officeId, required this.candidateId});


@override final  int partnerId;
@override final  int officeId;
@override final  int candidateId;

/// Create a copy of PickingWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickingWorkInputCopyWith<_PickingWorkInput> get copyWith => __$PickingWorkInputCopyWithImpl<_PickingWorkInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickingWorkInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.officeId, officeId) || other.officeId == officeId)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,officeId,candidateId);
}

@override
String toString() {
    return 'PickingWorkInput(partnerId: $partnerId, officeId: $officeId, candidateId: $candidateId)';
}


}

/// @nodoc
abstract mixin class _$PickingWorkInputCopyWith<$Res> implements $PickingWorkInputCopyWith<$Res> {
  factory _$PickingWorkInputCopyWith(_PickingWorkInput value, $Res Function(_PickingWorkInput) _then) = __$PickingWorkInputCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, int officeId, int candidateId
});




}
/// @nodoc
class __$PickingWorkInputCopyWithImpl<$Res>
    implements _$PickingWorkInputCopyWith<$Res> {
  __$PickingWorkInputCopyWithImpl(this._self, this._then);

  final _PickingWorkInput _self;
  final $Res Function(_PickingWorkInput) _then;

/// Create a copy of PickingWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? officeId = null,Object? candidateId = null,}) {
  return _then(_PickingWorkInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,officeId: null == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PickingWorkViewState {

 LogisticsMasters? get masters; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; bool get busy; bool get resultSaved; String? get error; NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; int? get sourceLocationId; int? get destinationLocationId; int? get reservationId; bool get allocationBusy; List<LogisticsStock> get stocks; List<LogisticsReservation> get reservations;
/// Create a copy of PickingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickingWorkViewStateCopyWith<PickingWorkViewState> get copyWith => _$PickingWorkViewStateCopyWithImpl<PickingWorkViewState>(this as PickingWorkViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PickingWorkViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingWorkViewState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.resultSaved, _this.resultSaved) || other.resultSaved == _this.resultSaved)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.reservationId, _this.reservationId) || other.reservationId == _this.reservationId)&&(identical(other.allocationBusy, _this.allocationBusy) || other.allocationBusy == _this.allocationBusy)&&const DeepCollectionEquality().equals(other.stocks, _this.stocks)&&const DeepCollectionEquality().equals(other.reservations, _this.reservations));
}


@override
int get hashCode {
  final _this = this as PickingWorkViewState;
  return Object.hash(runtimeType,_this.masters,_this.candidate,_this.order,_this.busy,_this.resultSaved,_this.error,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.sourceLocationId,_this.destinationLocationId,_this.reservationId,_this.allocationBusy,const DeepCollectionEquality().hash(_this.stocks),const DeepCollectionEquality().hash(_this.reservations));
}

@override
String toString() {
  final _this = this as PickingWorkViewState;
  return 'PickingWorkViewState(masters: ${_this.masters}, candidate: ${_this.candidate}, order: ${_this.order}, busy: ${_this.busy}, resultSaved: ${_this.resultSaved}, error: ${_this.error}, navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, reservationId: ${_this.reservationId}, allocationBusy: ${_this.allocationBusy}, stocks: ${_this.stocks}, reservations: ${_this.reservations})';
}


}

/// @nodoc
abstract mixin class $PickingWorkViewStateCopyWith<$Res>  {
  factory $PickingWorkViewStateCopyWith(PickingWorkViewState value, $Res Function(PickingWorkViewState) _then) = _$PickingWorkViewStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, LogisticsCandidate? candidate, LogisticsWorkOrder? order, bool busy, bool resultSaved, String? error, NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, int? sourceLocationId, int? destinationLocationId, int? reservationId, bool allocationBusy, List<LogisticsStock> stocks, List<LogisticsReservation> reservations
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$PickingWorkViewStateCopyWithImpl<$Res>
    implements $PickingWorkViewStateCopyWith<$Res> {
  _$PickingWorkViewStateCopyWithImpl(this._self, this._then);

  final PickingWorkViewState _self;
  final $Res Function(PickingWorkViewState) _then;

/// Create a copy of PickingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? candidate = freezed,Object? order = freezed,Object? busy = null,Object? resultSaved = null,Object? error = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? reservationId = freezed,Object? allocationBusy = null,Object? stocks = null,Object? reservations = null,}) {
  return _then(PickingWorkViewState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,allocationBusy: null == allocationBusy ? _self.allocationBusy : allocationBusy // ignore: cast_nullable_to_non_nullable
as bool,stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self.reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,
  ));
}
/// Create a copy of PickingWorkViewState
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
}/// Create a copy of PickingWorkViewState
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
}/// Create a copy of PickingWorkViewState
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


/// Adds pattern-matching-related methods to [PickingWorkViewState].
extension PickingWorkViewStatePatterns on PickingWorkViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickingWorkViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickingWorkViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickingWorkViewState value)  $default,){
final _that = this;
switch (_that) {
case _PickingWorkViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickingWorkViewState value)?  $default,){
final _that = this;
switch (_that) {
case _PickingWorkViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  int? reservationId,  bool allocationBusy,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickingWorkViewState() when $default != null:
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.reservationId,_that.allocationBusy,_that.stocks,_that.reservations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  int? reservationId,  bool allocationBusy,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations)  $default,) {final _that = this;
switch (_that) {
case _PickingWorkViewState():
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.reservationId,_that.allocationBusy,_that.stocks,_that.reservations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  int? reservationId,  bool allocationBusy,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations)?  $default,) {final _that = this;
switch (_that) {
case _PickingWorkViewState() when $default != null:
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.reservationId,_that.allocationBusy,_that.stocks,_that.reservations);case _:
  return null;

}
}

}

/// @nodoc


class _PickingWorkViewState extends PickingWorkViewState {
  const _PickingWorkViewState({this.masters, this.candidate, this.order, this.busy = false, this.resultSaved = false, this.error, this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.sourceLocationId, this.destinationLocationId, this.reservationId, this.allocationBusy = false,  List<LogisticsStock> stocks = const [],  List<LogisticsReservation> reservations = const []}): _stocks = stocks,_reservations = reservations,super._();


@override final  LogisticsMasters? masters;
@override final  LogisticsCandidate? candidate;
@override final  LogisticsWorkOrder? order;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool resultSaved;
@override final  String? error;
@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  int? sourceLocationId;
@override final  int? destinationLocationId;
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


/// Create a copy of PickingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickingWorkViewStateCopyWith<_PickingWorkViewState> get copyWith => __$PickingWorkViewStateCopyWithImpl<_PickingWorkViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickingWorkViewState&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.resultSaved, resultSaved) || other.resultSaved == resultSaved)&&(identical(other.error, error) || other.error == error)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.reservationId, reservationId) || other.reservationId == reservationId)&&(identical(other.allocationBusy, allocationBusy) || other.allocationBusy == allocationBusy)&&const DeepCollectionEquality().equals(other.stocks, _stocks)&&const DeepCollectionEquality().equals(other.reservations, _reservations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,candidate,order,busy,resultSaved,error,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId,sourceLocationId,destinationLocationId,reservationId,allocationBusy,const DeepCollectionEquality().hash(_stocks),const DeepCollectionEquality().hash(_reservations));
}

@override
String toString() {
    return 'PickingWorkViewState(masters: $masters, candidate: $candidate, order: $order, busy: $busy, resultSaved: $resultSaved, error: $error, navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, reservationId: $reservationId, allocationBusy: $allocationBusy, stocks: $stocks, reservations: $reservations)';
}


}

/// @nodoc
abstract mixin class _$PickingWorkViewStateCopyWith<$Res> implements $PickingWorkViewStateCopyWith<$Res> {
  factory _$PickingWorkViewStateCopyWith(_PickingWorkViewState value, $Res Function(_PickingWorkViewState) _then) = __$PickingWorkViewStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, LogisticsCandidate? candidate, LogisticsWorkOrder? order, bool busy, bool resultSaved, String? error, NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, int? sourceLocationId, int? destinationLocationId, int? reservationId, bool allocationBusy, List<LogisticsStock> stocks, List<LogisticsReservation> reservations
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$PickingWorkViewStateCopyWithImpl<$Res>
    implements _$PickingWorkViewStateCopyWith<$Res> {
  __$PickingWorkViewStateCopyWithImpl(this._self, this._then);

  final _PickingWorkViewState _self;
  final $Res Function(_PickingWorkViewState) _then;

/// Create a copy of PickingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? candidate = freezed,Object? order = freezed,Object? busy = null,Object? resultSaved = null,Object? error = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? reservationId = freezed,Object? allocationBusy = null,Object? stocks = null,Object? reservations = null,}) {
  return _then(_PickingWorkViewState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,reservationId: freezed == reservationId ? _self.reservationId : reservationId // ignore: cast_nullable_to_non_nullable
as int?,allocationBusy: null == allocationBusy ? _self.allocationBusy : allocationBusy // ignore: cast_nullable_to_non_nullable
as bool,stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self._reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,
  ));
}

/// Create a copy of PickingWorkViewState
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
}/// Create a copy of PickingWorkViewState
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
}/// Create a copy of PickingWorkViewState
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
