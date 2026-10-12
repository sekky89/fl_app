// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sorting_flow_store.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SortingFlowState {

 LogisticsMasters? get masters; bool get busy; String? get error; bool get resultSaved; List<LogisticsCandidate> get candidates; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; int? get partnerId; int? get destinationOfficeId; bool get containerSorting;
/// Create a copy of SortingFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingFlowStateCopyWith<SortingFlowState> get copyWith => _$SortingFlowStateCopyWithImpl<SortingFlowState>(this as SortingFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SortingFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingFlowState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.resultSaved, _this.resultSaved) || other.resultSaved == _this.resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting));
}


@override
int get hashCode {
  final _this = this as SortingFlowState;
  return Object.hash(runtimeType,_this.masters,_this.busy,_this.error,_this.resultSaved,const DeepCollectionEquality().hash(_this.candidates),_this.candidate,_this.order,_this.partnerId,_this.destinationOfficeId,_this.containerSorting);
}

@override
String toString() {
  final _this = this as SortingFlowState;
  return 'SortingFlowState(masters: ${_this.masters}, busy: ${_this.busy}, error: ${_this.error}, resultSaved: ${_this.resultSaved}, candidates: ${_this.candidates}, candidate: ${_this.candidate}, order: ${_this.order}, partnerId: ${_this.partnerId}, destinationOfficeId: ${_this.destinationOfficeId}, containerSorting: ${_this.containerSorting})';
}


}

/// @nodoc
abstract mixin class $SortingFlowStateCopyWith<$Res>  {
  factory $SortingFlowStateCopyWith(SortingFlowState value, $Res Function(SortingFlowState) _then) = _$SortingFlowStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, bool busy, String? error, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId, int? destinationOfficeId, bool containerSorting
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$SortingFlowStateCopyWithImpl<$Res>
    implements $SortingFlowStateCopyWith<$Res> {
  _$SortingFlowStateCopyWithImpl(this._self, this._then);

  final SortingFlowState _self;
  final $Res Function(SortingFlowState) _then;

/// Create a copy of SortingFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(SortingFlowState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SortingFlowState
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
}/// Create a copy of SortingFlowState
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
}/// Create a copy of SortingFlowState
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


/// Adds pattern-matching-related methods to [SortingFlowState].
extension SortingFlowStatePatterns on SortingFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SortingFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SortingFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SortingFlowState value)  $default,){
final _that = this;
switch (_that) {
case _SortingFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SortingFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _SortingFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  bool busy,  String? error,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  bool containerSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SortingFlowState() when $default != null:
return $default(_that.masters,_that.busy,_that.error,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  bool busy,  String? error,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  bool containerSorting)  $default,) {final _that = this;
switch (_that) {
case _SortingFlowState():
return $default(_that.masters,_that.busy,_that.error,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsMasters? masters,  bool busy,  String? error,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  bool containerSorting)?  $default,) {final _that = this;
switch (_that) {
case _SortingFlowState() when $default != null:
return $default(_that.masters,_that.busy,_that.error,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.containerSorting);case _:
  return null;

}
}

}

/// @nodoc


class _SortingFlowState extends SortingFlowState {
  const _SortingFlowState({this.masters, this.busy = false, this.error, this.resultSaved = false,  List<LogisticsCandidate> candidates = const [], this.candidate, this.order, this.partnerId, this.destinationOfficeId, this.containerSorting = false}): _candidates = candidates,super._();
  

@override final  LogisticsMasters? masters;
@override@JsonKey() final  bool busy;
@override final  String? error;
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
@override@JsonKey() final  bool containerSorting;

/// Create a copy of SortingFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortingFlowStateCopyWith<_SortingFlowState> get copyWith => __$SortingFlowStateCopyWithImpl<_SortingFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingFlowState&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.resultSaved, resultSaved) || other.resultSaved == resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,busy,error,resultSaved,const DeepCollectionEquality().hash(_candidates),candidate,order,partnerId,destinationOfficeId,containerSorting);
}

@override
String toString() {
    return 'SortingFlowState(masters: $masters, busy: $busy, error: $error, resultSaved: $resultSaved, candidates: $candidates, candidate: $candidate, order: $order, partnerId: $partnerId, destinationOfficeId: $destinationOfficeId, containerSorting: $containerSorting)';
}


}

/// @nodoc
abstract mixin class _$SortingFlowStateCopyWith<$Res> implements $SortingFlowStateCopyWith<$Res> {
  factory _$SortingFlowStateCopyWith(_SortingFlowState value, $Res Function(_SortingFlowState) _then) = __$SortingFlowStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, bool busy, String? error, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId, int? destinationOfficeId, bool containerSorting
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$SortingFlowStateCopyWithImpl<$Res>
    implements _$SortingFlowStateCopyWith<$Res> {
  __$SortingFlowStateCopyWithImpl(this._self, this._then);

  final _SortingFlowState _self;
  final $Res Function(_SortingFlowState) _then;

/// Create a copy of SortingFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(_SortingFlowState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SortingFlowState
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
}/// Create a copy of SortingFlowState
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
}/// Create a copy of SortingFlowState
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
