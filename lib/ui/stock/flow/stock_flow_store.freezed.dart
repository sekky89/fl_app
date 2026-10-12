// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_flow_store.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockFlowState {

 LogisticsMasters? get masters; bool get busy; String? get error; String? get notice; int? get ownerOrgId; List<LogisticsStock> get stocks; List<LogisticsReservation> get reservations; List<LogisticsCount> get counts; int? get selectedStockId; int? get selectedCountId; int? get selectedReservationId; List<LogisticsCandidate> get candidates; int? get selectedCandidateId;
/// Create a copy of StockFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockFlowStateCopyWith<StockFlowState> get copyWith => _$StockFlowStateCopyWithImpl<StockFlowState>(this as StockFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockFlowState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&const DeepCollectionEquality().equals(other.stocks, _this.stocks)&&const DeepCollectionEquality().equals(other.reservations, _this.reservations)&&const DeepCollectionEquality().equals(other.counts, _this.counts)&&(identical(other.selectedStockId, _this.selectedStockId) || other.selectedStockId == _this.selectedStockId)&&(identical(other.selectedCountId, _this.selectedCountId) || other.selectedCountId == _this.selectedCountId)&&(identical(other.selectedReservationId, _this.selectedReservationId) || other.selectedReservationId == _this.selectedReservationId)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.selectedCandidateId, _this.selectedCandidateId) || other.selectedCandidateId == _this.selectedCandidateId));
}


@override
int get hashCode {
  final _this = this as StockFlowState;
  return Object.hash(runtimeType,_this.masters,_this.busy,_this.error,_this.notice,_this.ownerOrgId,const DeepCollectionEquality().hash(_this.stocks),const DeepCollectionEquality().hash(_this.reservations),const DeepCollectionEquality().hash(_this.counts),_this.selectedStockId,_this.selectedCountId,_this.selectedReservationId,const DeepCollectionEquality().hash(_this.candidates),_this.selectedCandidateId);
}

@override
String toString() {
  final _this = this as StockFlowState;
  return 'StockFlowState(masters: ${_this.masters}, busy: ${_this.busy}, error: ${_this.error}, notice: ${_this.notice}, ownerOrgId: ${_this.ownerOrgId}, stocks: ${_this.stocks}, reservations: ${_this.reservations}, counts: ${_this.counts}, selectedStockId: ${_this.selectedStockId}, selectedCountId: ${_this.selectedCountId}, selectedReservationId: ${_this.selectedReservationId}, candidates: ${_this.candidates}, selectedCandidateId: ${_this.selectedCandidateId})';
}


}

/// @nodoc
abstract mixin class $StockFlowStateCopyWith<$Res>  {
  factory $StockFlowStateCopyWith(StockFlowState value, $Res Function(StockFlowState) _then) = _$StockFlowStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, bool busy, String? error, String? notice, int? ownerOrgId, List<LogisticsStock> stocks, List<LogisticsReservation> reservations, List<LogisticsCount> counts, int? selectedStockId, int? selectedCountId, int? selectedReservationId, List<LogisticsCandidate> candidates, int? selectedCandidateId
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$StockFlowStateCopyWithImpl<$Res>
    implements $StockFlowStateCopyWith<$Res> {
  _$StockFlowStateCopyWithImpl(this._self, this._then);

  final StockFlowState _self;
  final $Res Function(StockFlowState) _then;

/// Create a copy of StockFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? ownerOrgId = freezed,Object? stocks = null,Object? reservations = null,Object? counts = null,Object? selectedStockId = freezed,Object? selectedCountId = freezed,Object? selectedReservationId = freezed,Object? candidates = null,Object? selectedCandidateId = freezed,}) {
  return _then(StockFlowState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self.reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as List<LogisticsCount>,selectedStockId: freezed == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int?,selectedCountId: freezed == selectedCountId ? _self.selectedCountId : selectedCountId // ignore: cast_nullable_to_non_nullable
as int?,selectedReservationId: freezed == selectedReservationId ? _self.selectedReservationId : selectedReservationId // ignore: cast_nullable_to_non_nullable
as int?,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,selectedCandidateId: freezed == selectedCandidateId ? _self.selectedCandidateId : selectedCandidateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of StockFlowState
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
}
}


/// Adds pattern-matching-related methods to [StockFlowState].
extension StockFlowStatePatterns on StockFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StockFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StockFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? ownerOrgId,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  List<LogisticsCount> counts,  int? selectedStockId,  int? selectedCountId,  int? selectedReservationId,  List<LogisticsCandidate> candidates,  int? selectedCandidateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockFlowState() when $default != null:
return $default(_that.masters,_that.busy,_that.error,_that.notice,_that.ownerOrgId,_that.stocks,_that.reservations,_that.counts,_that.selectedStockId,_that.selectedCountId,_that.selectedReservationId,_that.candidates,_that.selectedCandidateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? ownerOrgId,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  List<LogisticsCount> counts,  int? selectedStockId,  int? selectedCountId,  int? selectedReservationId,  List<LogisticsCandidate> candidates,  int? selectedCandidateId)  $default,) {final _that = this;
switch (_that) {
case _StockFlowState():
return $default(_that.masters,_that.busy,_that.error,_that.notice,_that.ownerOrgId,_that.stocks,_that.reservations,_that.counts,_that.selectedStockId,_that.selectedCountId,_that.selectedReservationId,_that.candidates,_that.selectedCandidateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? ownerOrgId,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  List<LogisticsCount> counts,  int? selectedStockId,  int? selectedCountId,  int? selectedReservationId,  List<LogisticsCandidate> candidates,  int? selectedCandidateId)?  $default,) {final _that = this;
switch (_that) {
case _StockFlowState() when $default != null:
return $default(_that.masters,_that.busy,_that.error,_that.notice,_that.ownerOrgId,_that.stocks,_that.reservations,_that.counts,_that.selectedStockId,_that.selectedCountId,_that.selectedReservationId,_that.candidates,_that.selectedCandidateId);case _:
  return null;

}
}

}

/// @nodoc


class _StockFlowState extends StockFlowState {
  const _StockFlowState({this.masters, this.busy = false, this.error, this.notice, this.ownerOrgId,  List<LogisticsStock> stocks = const [],  List<LogisticsReservation> reservations = const [],  List<LogisticsCount> counts = const [], this.selectedStockId, this.selectedCountId, this.selectedReservationId,  List<LogisticsCandidate> candidates = const [], this.selectedCandidateId}): _stocks = stocks,_reservations = reservations,_counts = counts,_candidates = candidates,super._();
  

@override final  LogisticsMasters? masters;
@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  String? notice;
@override final  int? ownerOrgId;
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

 final  List<LogisticsCount> _counts;
@override@JsonKey() List<LogisticsCount> get counts {
  if (_counts is EqualUnmodifiableListView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_counts);
}

@override final  int? selectedStockId;
@override final  int? selectedCountId;
@override final  int? selectedReservationId;
 final  List<LogisticsCandidate> _candidates;
@override@JsonKey() List<LogisticsCandidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override final  int? selectedCandidateId;

/// Create a copy of StockFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockFlowStateCopyWith<_StockFlowState> get copyWith => __$StockFlowStateCopyWithImpl<_StockFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockFlowState&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&const DeepCollectionEquality().equals(other.stocks, _stocks)&&const DeepCollectionEquality().equals(other.reservations, _reservations)&&const DeepCollectionEquality().equals(other.counts, _counts)&&(identical(other.selectedStockId, selectedStockId) || other.selectedStockId == selectedStockId)&&(identical(other.selectedCountId, selectedCountId) || other.selectedCountId == selectedCountId)&&(identical(other.selectedReservationId, selectedReservationId) || other.selectedReservationId == selectedReservationId)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.selectedCandidateId, selectedCandidateId) || other.selectedCandidateId == selectedCandidateId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,busy,error,notice,ownerOrgId,const DeepCollectionEquality().hash(_stocks),const DeepCollectionEquality().hash(_reservations),const DeepCollectionEquality().hash(_counts),selectedStockId,selectedCountId,selectedReservationId,const DeepCollectionEquality().hash(_candidates),selectedCandidateId);
}

@override
String toString() {
    return 'StockFlowState(masters: $masters, busy: $busy, error: $error, notice: $notice, ownerOrgId: $ownerOrgId, stocks: $stocks, reservations: $reservations, counts: $counts, selectedStockId: $selectedStockId, selectedCountId: $selectedCountId, selectedReservationId: $selectedReservationId, candidates: $candidates, selectedCandidateId: $selectedCandidateId)';
}


}

/// @nodoc
abstract mixin class _$StockFlowStateCopyWith<$Res> implements $StockFlowStateCopyWith<$Res> {
  factory _$StockFlowStateCopyWith(_StockFlowState value, $Res Function(_StockFlowState) _then) = __$StockFlowStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, bool busy, String? error, String? notice, int? ownerOrgId, List<LogisticsStock> stocks, List<LogisticsReservation> reservations, List<LogisticsCount> counts, int? selectedStockId, int? selectedCountId, int? selectedReservationId, List<LogisticsCandidate> candidates, int? selectedCandidateId
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$StockFlowStateCopyWithImpl<$Res>
    implements _$StockFlowStateCopyWith<$Res> {
  __$StockFlowStateCopyWithImpl(this._self, this._then);

  final _StockFlowState _self;
  final $Res Function(_StockFlowState) _then;

/// Create a copy of StockFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? ownerOrgId = freezed,Object? stocks = null,Object? reservations = null,Object? counts = null,Object? selectedStockId = freezed,Object? selectedCountId = freezed,Object? selectedReservationId = freezed,Object? candidates = null,Object? selectedCandidateId = freezed,}) {
  return _then(_StockFlowState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self._reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as List<LogisticsCount>,selectedStockId: freezed == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int?,selectedCountId: freezed == selectedCountId ? _self.selectedCountId : selectedCountId // ignore: cast_nullable_to_non_nullable
as int?,selectedReservationId: freezed == selectedReservationId ? _self.selectedReservationId : selectedReservationId // ignore: cast_nullable_to_non_nullable
as int?,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,selectedCandidateId: freezed == selectedCandidateId ? _self.selectedCandidateId : selectedCandidateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of StockFlowState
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
}
}

// dart format on
