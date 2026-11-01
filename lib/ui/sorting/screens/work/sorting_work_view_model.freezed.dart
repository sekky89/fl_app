// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sorting_work_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SortingWorkInput {

 int get partnerId; int get candidateId; int get destinationOfficeId; bool get containerSorting;
/// Create a copy of SortingWorkInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingWorkInputCopyWith<SortingWorkInput> get copyWith => _$SortingWorkInputCopyWithImpl<SortingWorkInput>(this as SortingWorkInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SortingWorkInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingWorkInput&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting));
}


@override
int get hashCode {
  final _this = this as SortingWorkInput;
  return Object.hash(runtimeType,_this.partnerId,_this.candidateId,_this.destinationOfficeId,_this.containerSorting);
}

@override
String toString() {
  final _this = this as SortingWorkInput;
  return 'SortingWorkInput(partnerId: ${_this.partnerId}, candidateId: ${_this.candidateId}, destinationOfficeId: ${_this.destinationOfficeId}, containerSorting: ${_this.containerSorting})';
}


}

/// @nodoc
abstract mixin class $SortingWorkInputCopyWith<$Res>  {
  factory $SortingWorkInputCopyWith(SortingWorkInput value, $Res Function(SortingWorkInput) _then) = _$SortingWorkInputCopyWithImpl;
@useResult
$Res call({
 int partnerId, int candidateId, int destinationOfficeId, bool containerSorting
});




}
/// @nodoc
class _$SortingWorkInputCopyWithImpl<$Res>
    implements $SortingWorkInputCopyWith<$Res> {
  _$SortingWorkInputCopyWithImpl(this._self, this._then);

  final SortingWorkInput _self;
  final $Res Function(SortingWorkInput) _then;

/// Create a copy of SortingWorkInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? candidateId = null,Object? destinationOfficeId = null,Object? containerSorting = null,}) {
  return _then(SortingWorkInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,destinationOfficeId: null == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SortingWorkInput].
extension SortingWorkInputPatterns on SortingWorkInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SortingWorkInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SortingWorkInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SortingWorkInput value)  $default,){
final _that = this;
switch (_that) {
case _SortingWorkInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SortingWorkInput value)?  $default,){
final _that = this;
switch (_that) {
case _SortingWorkInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int partnerId,  int candidateId,  int destinationOfficeId,  bool containerSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SortingWorkInput() when $default != null:
return $default(_that.partnerId,_that.candidateId,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int partnerId,  int candidateId,  int destinationOfficeId,  bool containerSorting)  $default,) {final _that = this;
switch (_that) {
case _SortingWorkInput():
return $default(_that.partnerId,_that.candidateId,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int partnerId,  int candidateId,  int destinationOfficeId,  bool containerSorting)?  $default,) {final _that = this;
switch (_that) {
case _SortingWorkInput() when $default != null:
return $default(_that.partnerId,_that.candidateId,_that.destinationOfficeId,_that.containerSorting);case _:
  return null;

}
}

}

/// @nodoc


class _SortingWorkInput implements SortingWorkInput {
  const _SortingWorkInput({required this.partnerId, required this.candidateId, required this.destinationOfficeId, required this.containerSorting});


@override final  int partnerId;
@override final  int candidateId;
@override final  int destinationOfficeId;
@override final  bool containerSorting;

/// Create a copy of SortingWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortingWorkInputCopyWith<_SortingWorkInput> get copyWith => __$SortingWorkInputCopyWithImpl<_SortingWorkInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingWorkInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,candidateId,destinationOfficeId,containerSorting);
}

@override
String toString() {
    return 'SortingWorkInput(partnerId: $partnerId, candidateId: $candidateId, destinationOfficeId: $destinationOfficeId, containerSorting: $containerSorting)';
}


}

/// @nodoc
abstract mixin class _$SortingWorkInputCopyWith<$Res> implements $SortingWorkInputCopyWith<$Res> {
  factory _$SortingWorkInputCopyWith(_SortingWorkInput value, $Res Function(_SortingWorkInput) _then) = __$SortingWorkInputCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, int candidateId, int destinationOfficeId, bool containerSorting
});




}
/// @nodoc
class __$SortingWorkInputCopyWithImpl<$Res>
    implements _$SortingWorkInputCopyWith<$Res> {
  __$SortingWorkInputCopyWithImpl(this._self, this._then);

  final _SortingWorkInput _self;
  final $Res Function(_SortingWorkInput) _then;

/// Create a copy of SortingWorkInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? candidateId = null,Object? destinationOfficeId = null,Object? containerSorting = null,}) {
  return _then(_SortingWorkInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,destinationOfficeId: null == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$SortingWorkViewState {

 NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; String? get error; int? get sourceLocationId; int? get destinationLocationId; String get containerCode; LogisticsMasters? get masters; bool get busy; bool get resultSaved; List<LogisticsCandidate> get candidates; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; int? get partnerId; int? get destinationOfficeId; bool get containerSorting;
/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingWorkViewStateCopyWith<SortingWorkViewState> get copyWith => _$SortingWorkViewStateCopyWithImpl<SortingWorkViewState>(this as SortingWorkViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SortingWorkViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingWorkViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.containerCode, _this.containerCode) || other.containerCode == _this.containerCode)&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.resultSaved, _this.resultSaved) || other.resultSaved == _this.resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting));
}


@override
int get hashCode {
  final _this = this as SortingWorkViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.error,_this.sourceLocationId,_this.destinationLocationId,_this.containerCode,_this.masters,_this.busy,_this.resultSaved,const DeepCollectionEquality().hash(_this.candidates),_this.candidate,_this.order,_this.partnerId,_this.destinationOfficeId,_this.containerSorting);
}

@override
String toString() {
  final _this = this as SortingWorkViewState;
  return 'SortingWorkViewState(navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, error: ${_this.error}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, containerCode: ${_this.containerCode}, masters: ${_this.masters}, busy: ${_this.busy}, resultSaved: ${_this.resultSaved}, candidates: ${_this.candidates}, candidate: ${_this.candidate}, order: ${_this.order}, partnerId: ${_this.partnerId}, destinationOfficeId: ${_this.destinationOfficeId}, containerSorting: ${_this.containerSorting})';
}


}

/// @nodoc
abstract mixin class $SortingWorkViewStateCopyWith<$Res>  {
  factory $SortingWorkViewStateCopyWith(SortingWorkViewState value, $Res Function(SortingWorkViewState) _then) = _$SortingWorkViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? sourceLocationId, int? destinationLocationId, String containerCode, LogisticsMasters? masters, bool busy, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId, int? destinationOfficeId, bool containerSorting
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$SortingWorkViewStateCopyWithImpl<$Res>
    implements $SortingWorkViewStateCopyWith<$Res> {
  _$SortingWorkViewStateCopyWithImpl(this._self, this._then);

  final SortingWorkViewState _self;
  final $Res Function(SortingWorkViewState) _then;

/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? containerCode = null,Object? masters = freezed,Object? busy = null,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(SortingWorkViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,containerCode: null == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SortingWorkViewState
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
}/// Create a copy of SortingWorkViewState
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
}/// Create a copy of SortingWorkViewState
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


/// Adds pattern-matching-related methods to [SortingWorkViewState].
extension SortingWorkViewStatePatterns on SortingWorkViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SortingWorkViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SortingWorkViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SortingWorkViewState value)  $default,){
final _that = this;
switch (_that) {
case _SortingWorkViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SortingWorkViewState value)?  $default,){
final _that = this;
switch (_that) {
case _SortingWorkViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? destinationLocationId,  String containerCode,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  bool containerSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SortingWorkViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.containerCode,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? destinationLocationId,  String containerCode,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  bool containerSorting)  $default,) {final _that = this;
switch (_that) {
case _SortingWorkViewState():
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.containerCode,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? destinationLocationId,  String containerCode,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId,  int? destinationOfficeId,  bool containerSorting)?  $default,) {final _that = this;
switch (_that) {
case _SortingWorkViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.containerCode,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId,_that.destinationOfficeId,_that.containerSorting);case _:
  return null;

}
}

}

/// @nodoc


class _SortingWorkViewState extends SortingWorkViewState {
  const _SortingWorkViewState({this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.error, this.sourceLocationId, this.destinationLocationId, this.containerCode = '', this.masters, this.busy = false, this.resultSaved = false,  List<LogisticsCandidate> candidates = const [], this.candidate, this.order, this.partnerId, this.destinationOfficeId, this.containerSorting = false}): _candidates = candidates,super._();


@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  String? error;
@override final  int? sourceLocationId;
@override final  int? destinationLocationId;
@override@JsonKey() final  String containerCode;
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
@override@JsonKey() final  bool containerSorting;

/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortingWorkViewStateCopyWith<_SortingWorkViewState> get copyWith => __$SortingWorkViewStateCopyWithImpl<_SortingWorkViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingWorkViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.error, error) || other.error == error)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.containerCode, containerCode) || other.containerCode == containerCode)&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.resultSaved, resultSaved) || other.resultSaved == resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId,error,sourceLocationId,destinationLocationId,containerCode,masters,busy,resultSaved,const DeepCollectionEquality().hash(_candidates),candidate,order,partnerId,destinationOfficeId,containerSorting);
}

@override
String toString() {
    return 'SortingWorkViewState(navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, error: $error, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, containerCode: $containerCode, masters: $masters, busy: $busy, resultSaved: $resultSaved, candidates: $candidates, candidate: $candidate, order: $order, partnerId: $partnerId, destinationOfficeId: $destinationOfficeId, containerSorting: $containerSorting)';
}


}

/// @nodoc
abstract mixin class _$SortingWorkViewStateCopyWith<$Res> implements $SortingWorkViewStateCopyWith<$Res> {
  factory _$SortingWorkViewStateCopyWith(_SortingWorkViewState value, $Res Function(_SortingWorkViewState) _then) = __$SortingWorkViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? sourceLocationId, int? destinationLocationId, String containerCode, LogisticsMasters? masters, bool busy, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId, int? destinationOfficeId, bool containerSorting
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$SortingWorkViewStateCopyWithImpl<$Res>
    implements _$SortingWorkViewStateCopyWith<$Res> {
  __$SortingWorkViewStateCopyWithImpl(this._self, this._then);

  final _SortingWorkViewState _self;
  final $Res Function(_SortingWorkViewState) _then;

/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? containerCode = null,Object? masters = freezed,Object? busy = null,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,Object? destinationOfficeId = freezed,Object? containerSorting = null,}) {
  return _then(_SortingWorkViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,containerCode: null == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SortingWorkViewState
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
}/// Create a copy of SortingWorkViewState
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
}/// Create a copy of SortingWorkViewState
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
