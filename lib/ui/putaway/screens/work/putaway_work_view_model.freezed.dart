// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'putaway_work_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PutawayWorkInput {

 int get candidateId; int get sourceLocationId; int get destinationLocationId;
/// Create a copy of PutawayWorkInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PutawayWorkInputCopyWith<PutawayWorkInput> get copyWith => _$PutawayWorkInputCopyWithImpl<PutawayWorkInput>(this as PutawayWorkInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PutawayWorkInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PutawayWorkInput&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId));
}


@override
int get hashCode {
  final _this = this as PutawayWorkInput;
  return Object.hash(runtimeType,_this.candidateId,_this.sourceLocationId,_this.destinationLocationId);
}

@override
String toString() {
  final _this = this as PutawayWorkInput;
  return 'PutawayWorkInput(candidateId: ${_this.candidateId}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId})';
}


}

/// @nodoc
abstract mixin class $PutawayWorkInputCopyWith<$Res>  {
  factory $PutawayWorkInputCopyWith(PutawayWorkInput value, $Res Function(PutawayWorkInput) _then) = _$PutawayWorkInputCopyWithImpl;
@useResult
$Res call({
 int candidateId, int sourceLocationId, int destinationLocationId
});




}
/// @nodoc
class _$PutawayWorkInputCopyWithImpl<$Res>
    implements $PutawayWorkInputCopyWith<$Res> {
  _$PutawayWorkInputCopyWithImpl(this._self, this._then);

  final PutawayWorkInput _self;
  final $Res Function(PutawayWorkInput) _then;

/// Create a copy of PutawayWorkInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? candidateId = null,Object? sourceLocationId = null,Object? destinationLocationId = null,}) {
  return _then(PutawayWorkInput(
candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,sourceLocationId: null == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int,destinationLocationId: null == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PutawayWorkInput].
extension PutawayWorkInputPatterns on PutawayWorkInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PutawayWorkInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PutawayWorkInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PutawayWorkInput value)  $default,){
final _that = this;
switch (_that) {
case _PutawayWorkInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PutawayWorkInput value)?  $default,){
final _that = this;
switch (_that) {
case _PutawayWorkInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int candidateId,  int sourceLocationId,  int destinationLocationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PutawayWorkInput() when $default != null:
return $default(_that.candidateId,_that.sourceLocationId,_that.destinationLocationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int candidateId,  int sourceLocationId,  int destinationLocationId)  $default,) {final _that = this;
switch (_that) {
case _PutawayWorkInput():
return $default(_that.candidateId,_that.sourceLocationId,_that.destinationLocationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int candidateId,  int sourceLocationId,  int destinationLocationId)?  $default,) {final _that = this;
switch (_that) {
case _PutawayWorkInput() when $default != null:
return $default(_that.candidateId,_that.sourceLocationId,_that.destinationLocationId);case _:
  return null;

}
}

}

/// @nodoc


class _PutawayWorkInput implements PutawayWorkInput {
  const _PutawayWorkInput({required this.candidateId, required this.sourceLocationId, required this.destinationLocationId});


@override final  int candidateId;
@override final  int sourceLocationId;
@override final  int destinationLocationId;

/// Create a copy of PutawayWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PutawayWorkInputCopyWith<_PutawayWorkInput> get copyWith => __$PutawayWorkInputCopyWithImpl<_PutawayWorkInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PutawayWorkInput&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,candidateId,sourceLocationId,destinationLocationId);
}

@override
String toString() {
    return 'PutawayWorkInput(candidateId: $candidateId, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId)';
}


}

/// @nodoc
abstract mixin class _$PutawayWorkInputCopyWith<$Res> implements $PutawayWorkInputCopyWith<$Res> {
  factory _$PutawayWorkInputCopyWith(_PutawayWorkInput value, $Res Function(_PutawayWorkInput) _then) = __$PutawayWorkInputCopyWithImpl;
@override @useResult
$Res call({
 int candidateId, int sourceLocationId, int destinationLocationId
});




}
/// @nodoc
class __$PutawayWorkInputCopyWithImpl<$Res>
    implements _$PutawayWorkInputCopyWith<$Res> {
  __$PutawayWorkInputCopyWithImpl(this._self, this._then);

  final _PutawayWorkInput _self;
  final $Res Function(_PutawayWorkInput) _then;

/// Create a copy of PutawayWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? candidateId = null,Object? sourceLocationId = null,Object? destinationLocationId = null,}) {
  return _then(_PutawayWorkInput(
candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,sourceLocationId: null == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int,destinationLocationId: null == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PutawayWorkViewState {

 LogisticsMasters? get masters; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; bool get busy; bool get resultSaved; String? get error; int? get sourceLocationId; int? get destinationLocationId; NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId;
/// Create a copy of PutawayWorkViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PutawayWorkViewStateCopyWith<PutawayWorkViewState> get copyWith => _$PutawayWorkViewStateCopyWithImpl<PutawayWorkViewState>(this as PutawayWorkViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PutawayWorkViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PutawayWorkViewState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.resultSaved, _this.resultSaved) || other.resultSaved == _this.resultSaved)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId));
}


@override
int get hashCode {
  final _this = this as PutawayWorkViewState;
  return Object.hash(runtimeType,_this.masters,_this.candidate,_this.order,_this.busy,_this.resultSaved,_this.error,_this.sourceLocationId,_this.destinationLocationId,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId);
}

@override
String toString() {
  final _this = this as PutawayWorkViewState;
  return 'PutawayWorkViewState(masters: ${_this.masters}, candidate: ${_this.candidate}, order: ${_this.order}, busy: ${_this.busy}, resultSaved: ${_this.resultSaved}, error: ${_this.error}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId})';
}


}

/// @nodoc
abstract mixin class $PutawayWorkViewStateCopyWith<$Res>  {
  factory $PutawayWorkViewStateCopyWith(PutawayWorkViewState value, $Res Function(PutawayWorkViewState) _then) = _$PutawayWorkViewStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, LogisticsCandidate? candidate, LogisticsWorkOrder? order, bool busy, bool resultSaved, String? error, int? sourceLocationId, int? destinationLocationId, NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$PutawayWorkViewStateCopyWithImpl<$Res>
    implements $PutawayWorkViewStateCopyWith<$Res> {
  _$PutawayWorkViewStateCopyWithImpl(this._self, this._then);

  final PutawayWorkViewState _self;
  final $Res Function(PutawayWorkViewState) _then;

/// Create a copy of PutawayWorkViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? candidate = freezed,Object? order = freezed,Object? busy = null,Object? resultSaved = null,Object? error = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,}) {
  return _then(PutawayWorkViewState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of PutawayWorkViewState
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
}/// Create a copy of PutawayWorkViewState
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
}/// Create a copy of PutawayWorkViewState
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


/// Adds pattern-matching-related methods to [PutawayWorkViewState].
extension PutawayWorkViewStatePatterns on PutawayWorkViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PutawayWorkViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PutawayWorkViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PutawayWorkViewState value)  $default,){
final _that = this;
switch (_that) {
case _PutawayWorkViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PutawayWorkViewState value)?  $default,){
final _that = this;
switch (_that) {
case _PutawayWorkViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  int? sourceLocationId,  int? destinationLocationId,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PutawayWorkViewState() when $default != null:
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  int? sourceLocationId,  int? destinationLocationId,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId)  $default,) {final _that = this;
switch (_that) {
case _PutawayWorkViewState():
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsMasters? masters,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  bool busy,  bool resultSaved,  String? error,  int? sourceLocationId,  int? destinationLocationId,  NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId)?  $default,) {final _that = this;
switch (_that) {
case _PutawayWorkViewState() when $default != null:
return $default(_that.masters,_that.candidate,_that.order,_that.busy,_that.resultSaved,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId);case _:
  return null;

}
}

}

/// @nodoc


class _PutawayWorkViewState extends PutawayWorkViewState {
  const _PutawayWorkViewState({this.masters, this.candidate, this.order, this.busy = false, this.resultSaved = false, this.error, this.sourceLocationId, this.destinationLocationId, this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId}): super._();


@override final  LogisticsMasters? masters;
@override final  LogisticsCandidate? candidate;
@override final  LogisticsWorkOrder? order;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool resultSaved;
@override final  String? error;
@override final  int? sourceLocationId;
@override final  int? destinationLocationId;
@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;

/// Create a copy of PutawayWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PutawayWorkViewStateCopyWith<_PutawayWorkViewState> get copyWith => __$PutawayWorkViewStateCopyWithImpl<_PutawayWorkViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PutawayWorkViewState&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.resultSaved, resultSaved) || other.resultSaved == resultSaved)&&(identical(other.error, error) || other.error == error)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,candidate,order,busy,resultSaved,error,sourceLocationId,destinationLocationId,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId);
}

@override
String toString() {
    return 'PutawayWorkViewState(masters: $masters, candidate: $candidate, order: $order, busy: $busy, resultSaved: $resultSaved, error: $error, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId)';
}


}

/// @nodoc
abstract mixin class _$PutawayWorkViewStateCopyWith<$Res> implements $PutawayWorkViewStateCopyWith<$Res> {
  factory _$PutawayWorkViewStateCopyWith(_PutawayWorkViewState value, $Res Function(_PutawayWorkViewState) _then) = __$PutawayWorkViewStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, LogisticsCandidate? candidate, LogisticsWorkOrder? order, bool busy, bool resultSaved, String? error, int? sourceLocationId, int? destinationLocationId, NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$PutawayWorkViewStateCopyWithImpl<$Res>
    implements _$PutawayWorkViewStateCopyWith<$Res> {
  __$PutawayWorkViewStateCopyWithImpl(this._self, this._then);

  final _PutawayWorkViewState _self;
  final $Res Function(_PutawayWorkViewState) _then;

/// Create a copy of PutawayWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? candidate = freezed,Object? order = freezed,Object? busy = null,Object? resultSaved = null,Object? error = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,}) {
  return _then(_PutawayWorkViewState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of PutawayWorkViewState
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
}/// Create a copy of PutawayWorkViewState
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
}/// Create a copy of PutawayWorkViewState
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
