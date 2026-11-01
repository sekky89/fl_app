// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receiving_work_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReceivingWorkInput {

 int get partnerId; int get candidateId;
/// Create a copy of ReceivingWorkInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivingWorkInputCopyWith<ReceivingWorkInput> get copyWith => _$ReceivingWorkInputCopyWithImpl<ReceivingWorkInput>(this as ReceivingWorkInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReceivingWorkInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivingWorkInput&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId));
}


@override
int get hashCode {
  final _this = this as ReceivingWorkInput;
  return Object.hash(runtimeType,_this.partnerId,_this.candidateId);
}

@override
String toString() {
  final _this = this as ReceivingWorkInput;
  return 'ReceivingWorkInput(partnerId: ${_this.partnerId}, candidateId: ${_this.candidateId})';
}


}

/// @nodoc
abstract mixin class $ReceivingWorkInputCopyWith<$Res>  {
  factory $ReceivingWorkInputCopyWith(ReceivingWorkInput value, $Res Function(ReceivingWorkInput) _then) = _$ReceivingWorkInputCopyWithImpl;
@useResult
$Res call({
 int partnerId, int candidateId
});




}
/// @nodoc
class _$ReceivingWorkInputCopyWithImpl<$Res>
    implements $ReceivingWorkInputCopyWith<$Res> {
  _$ReceivingWorkInputCopyWithImpl(this._self, this._then);

  final ReceivingWorkInput _self;
  final $Res Function(ReceivingWorkInput) _then;

/// Create a copy of ReceivingWorkInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? candidateId = null,}) {
  return _then(ReceivingWorkInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReceivingWorkInput].
extension ReceivingWorkInputPatterns on ReceivingWorkInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceivingWorkInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceivingWorkInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceivingWorkInput value)  $default,){
final _that = this;
switch (_that) {
case _ReceivingWorkInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceivingWorkInput value)?  $default,){
final _that = this;
switch (_that) {
case _ReceivingWorkInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int partnerId,  int candidateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceivingWorkInput() when $default != null:
return $default(_that.partnerId,_that.candidateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int partnerId,  int candidateId)  $default,) {final _that = this;
switch (_that) {
case _ReceivingWorkInput():
return $default(_that.partnerId,_that.candidateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int partnerId,  int candidateId)?  $default,) {final _that = this;
switch (_that) {
case _ReceivingWorkInput() when $default != null:
return $default(_that.partnerId,_that.candidateId);case _:
  return null;

}
}

}

/// @nodoc


class _ReceivingWorkInput implements ReceivingWorkInput {
  const _ReceivingWorkInput({required this.partnerId, required this.candidateId});


@override final  int partnerId;
@override final  int candidateId;

/// Create a copy of ReceivingWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivingWorkInputCopyWith<_ReceivingWorkInput> get copyWith => __$ReceivingWorkInputCopyWithImpl<_ReceivingWorkInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceivingWorkInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,candidateId);
}

@override
String toString() {
    return 'ReceivingWorkInput(partnerId: $partnerId, candidateId: $candidateId)';
}


}

/// @nodoc
abstract mixin class _$ReceivingWorkInputCopyWith<$Res> implements $ReceivingWorkInputCopyWith<$Res> {
  factory _$ReceivingWorkInputCopyWith(_ReceivingWorkInput value, $Res Function(_ReceivingWorkInput) _then) = __$ReceivingWorkInputCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, int candidateId
});




}
/// @nodoc
class __$ReceivingWorkInputCopyWithImpl<$Res>
    implements _$ReceivingWorkInputCopyWith<$Res> {
  __$ReceivingWorkInputCopyWithImpl(this._self, this._then);

  final _ReceivingWorkInput _self;
  final $Res Function(_ReceivingWorkInput) _then;

/// Create a copy of ReceivingWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? candidateId = null,}) {
  return _then(_ReceivingWorkInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ReceivingWorkViewState {

 LogisticsMasters? get masters; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; bool get busy; bool get resultSaved; String? get error; NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; int? get destinationLocationId; bool get containerSorting;
/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivingWorkViewStateCopyWith<ReceivingWorkViewState> get copyWith => _$ReceivingWorkViewStateCopyWithImpl<ReceivingWorkViewState>(this as ReceivingWorkViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReceivingWorkViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivingWorkViewState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.resultSaved, _this.resultSaved) || other.resultSaved == _this.resultSaved)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting));
}


@override
int get hashCode {
  final _this = this as ReceivingWorkViewState;
  return Object.hash(runtimeType,_this.masters,_this.candidate,_this.order,_this.busy,_this.resultSaved,_this.error,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.destinationLocationId,_this.containerSorting);
}

@override
String toString() {
  final _this = this as ReceivingWorkViewState;
  return 'ReceivingWorkViewState(masters: ${_this.masters}, candidate: ${_this.candidate}, order: ${_this.order}, busy: ${_this.busy}, resultSaved: ${_this.resultSaved}, error: ${_this.error}, navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, destinationLocationId: ${_this.destinationLocationId}, containerSorting: ${_this.containerSorting})';
}


}

/// @nodoc
abstract mixin class $ReceivingWorkViewStateCopyWith<$Res>  {
  factory $ReceivingWorkViewStateCopyWith(ReceivingWorkViewState value, $Res Function(ReceivingWorkViewState) _then) = _$ReceivingWorkViewStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, LogisticsCandidate? candidate, LogisticsWorkOrder? order, bool busy, bool resultSaved, String? error, NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, int? destinationLocationId, bool containerSorting
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$ReceivingWorkViewStateCopyWithImpl<$Res>
    implements $ReceivingWorkViewStateCopyWith<$Res> {
  _$ReceivingWorkViewStateCopyWithImpl(this._self, this._then);

  final ReceivingWorkViewState _self;
  final $Res Function(ReceivingWorkViewState) _then;

/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? candidate = freezed,Object? order = freezed,Object? busy = null,Object? resultSaved = null,Object? error = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? destinationLocationId = freezed,Object? containerSorting = null,}) {
  return _then(ReceivingWorkViewState(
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
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ReceivingWorkViewState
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
}/// Create a copy of ReceivingWorkViewState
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
}/// Create a copy of ReceivingWorkViewState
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


/// Adds pattern-matching-related methods to [ReceivingWorkViewState].
extension ReceivingWorkViewStatePatterns on ReceivingWorkViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceivingWorkViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceivingWorkViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceivingWorkViewState value)  $default,){
final _that = this;
switch (_that) {
case _ReceivingWorkViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceivingWorkViewState value)?  $default,){
final _that = this;
switch (_that) {
case _ReceivingWorkViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? destinationLocationId,  bool containerSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceivingWorkViewState() when $default != null:
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.destinationLocationId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? destinationLocationId,  bool containerSorting)  $default,) {final _that = this;
switch (_that) {
case _ReceivingWorkViewState():
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.destinationLocationId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? destinationLocationId,  bool containerSorting)?  $default,) {final _that = this;
switch (_that) {
case _ReceivingWorkViewState() when $default != null:
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.destinationLocationId,_that.containerSorting);case _:
  return null;

}
}

}

/// @nodoc


class _ReceivingWorkViewState extends ReceivingWorkViewState {
  const _ReceivingWorkViewState({this.masters, this.candidate, this.order, this.busy = false, this.resultSaved = false, this.error, this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.destinationLocationId, this.containerSorting = false}): super._();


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
@override final  int? destinationLocationId;
@override@JsonKey() final  bool containerSorting;

/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivingWorkViewStateCopyWith<_ReceivingWorkViewState> get copyWith => __$ReceivingWorkViewStateCopyWithImpl<_ReceivingWorkViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceivingWorkViewState&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.resultSaved, resultSaved) || other.resultSaved == resultSaved)&&(identical(other.error, error) || other.error == error)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,candidate,order,busy,resultSaved,error,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId,destinationLocationId,containerSorting);
}

@override
String toString() {
    return 'ReceivingWorkViewState(masters: $masters, candidate: $candidate, order: $order, busy: $busy, resultSaved: $resultSaved, error: $error, navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, destinationLocationId: $destinationLocationId, containerSorting: $containerSorting)';
}


}

/// @nodoc
abstract mixin class _$ReceivingWorkViewStateCopyWith<$Res> implements $ReceivingWorkViewStateCopyWith<$Res> {
  factory _$ReceivingWorkViewStateCopyWith(_ReceivingWorkViewState value, $Res Function(_ReceivingWorkViewState) _then) = __$ReceivingWorkViewStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, LogisticsCandidate? candidate, LogisticsWorkOrder? order, bool busy, bool resultSaved, String? error, NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, int? destinationLocationId, bool containerSorting
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$ReceivingWorkViewStateCopyWithImpl<$Res>
    implements _$ReceivingWorkViewStateCopyWith<$Res> {
  __$ReceivingWorkViewStateCopyWithImpl(this._self, this._then);

  final _ReceivingWorkViewState _self;
  final $Res Function(_ReceivingWorkViewState) _then;

/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? candidate = freezed,Object? order = freezed,Object? busy = null,Object? resultSaved = null,Object? error = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? destinationLocationId = freezed,Object? containerSorting = null,}) {
  return _then(_ReceivingWorkViewState(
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
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ReceivingWorkViewState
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
}/// Create a copy of ReceivingWorkViewState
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
}/// Create a copy of ReceivingWorkViewState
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
