// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'labeling_print_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LabelingPrintInput {

 int get partnerId; int get candidateId;
/// Create a copy of LabelingPrintInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelingPrintInputCopyWith<LabelingPrintInput> get copyWith => _$LabelingPrintInputCopyWithImpl<LabelingPrintInput>(this as LabelingPrintInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabelingPrintInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelingPrintInput&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId));
}


@override
int get hashCode {
  final _this = this as LabelingPrintInput;
  return Object.hash(runtimeType,_this.partnerId,_this.candidateId);
}

@override
String toString() {
  final _this = this as LabelingPrintInput;
  return 'LabelingPrintInput(partnerId: ${_this.partnerId}, candidateId: ${_this.candidateId})';
}


}

/// @nodoc
abstract mixin class $LabelingPrintInputCopyWith<$Res>  {
  factory $LabelingPrintInputCopyWith(LabelingPrintInput value, $Res Function(LabelingPrintInput) _then) = _$LabelingPrintInputCopyWithImpl;
@useResult
$Res call({
 int partnerId, int candidateId
});




}
/// @nodoc
class _$LabelingPrintInputCopyWithImpl<$Res>
    implements $LabelingPrintInputCopyWith<$Res> {
  _$LabelingPrintInputCopyWithImpl(this._self, this._then);

  final LabelingPrintInput _self;
  final $Res Function(LabelingPrintInput) _then;

/// Create a copy of LabelingPrintInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? partnerId = null,Object? candidateId = null,}) {
  return _then(LabelingPrintInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LabelingPrintInput].
extension LabelingPrintInputPatterns on LabelingPrintInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelingPrintInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelingPrintInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelingPrintInput value)  $default,){
final _that = this;
switch (_that) {
case _LabelingPrintInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelingPrintInput value)?  $default,){
final _that = this;
switch (_that) {
case _LabelingPrintInput() when $default != null:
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
case _LabelingPrintInput() when $default != null:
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
case _LabelingPrintInput():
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
case _LabelingPrintInput() when $default != null:
return $default(_that.partnerId,_that.candidateId);case _:
  return null;

}
}

}

/// @nodoc


class _LabelingPrintInput implements LabelingPrintInput {
  const _LabelingPrintInput({required this.partnerId, required this.candidateId});


@override final  int partnerId;
@override final  int candidateId;

/// Create a copy of LabelingPrintInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelingPrintInputCopyWith<_LabelingPrintInput> get copyWith => __$LabelingPrintInputCopyWithImpl<_LabelingPrintInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelingPrintInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,candidateId);
}

@override
String toString() {
    return 'LabelingPrintInput(partnerId: $partnerId, candidateId: $candidateId)';
}


}

/// @nodoc
abstract mixin class _$LabelingPrintInputCopyWith<$Res> implements $LabelingPrintInputCopyWith<$Res> {
  factory _$LabelingPrintInputCopyWith(_LabelingPrintInput value, $Res Function(_LabelingPrintInput) _then) = __$LabelingPrintInputCopyWithImpl;
@override @useResult
$Res call({
 int partnerId, int candidateId
});




}
/// @nodoc
class __$LabelingPrintInputCopyWithImpl<$Res>
    implements _$LabelingPrintInputCopyWith<$Res> {
  __$LabelingPrintInputCopyWithImpl(this._self, this._then);

  final _LabelingPrintInput _self;
  final $Res Function(_LabelingPrintInput) _then;

/// Create a copy of LabelingPrintInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? candidateId = null,}) {
  return _then(_LabelingPrintInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LabelingPrintViewState {

 NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; String? get error; int? get destinationOfficeId; String get copies; bool get printDialogOpened; LogisticsMasters? get masters; bool get busy; bool get resultSaved; List<LogisticsCandidate> get candidates; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; int? get partnerId;
/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelingPrintViewStateCopyWith<LabelingPrintViewState> get copyWith => _$LabelingPrintViewStateCopyWithImpl<LabelingPrintViewState>(this as LabelingPrintViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabelingPrintViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelingPrintViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&(identical(other.copies, _this.copies) || other.copies == _this.copies)&&(identical(other.printDialogOpened, _this.printDialogOpened) || other.printDialogOpened == _this.printDialogOpened)&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.resultSaved, _this.resultSaved) || other.resultSaved == _this.resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId));
}


@override
int get hashCode {
  final _this = this as LabelingPrintViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.error,_this.destinationOfficeId,_this.copies,_this.printDialogOpened,_this.masters,_this.busy,_this.resultSaved,const DeepCollectionEquality().hash(_this.candidates),_this.candidate,_this.order,_this.partnerId);
}

@override
String toString() {
  final _this = this as LabelingPrintViewState;
  return 'LabelingPrintViewState(navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, error: ${_this.error}, destinationOfficeId: ${_this.destinationOfficeId}, copies: ${_this.copies}, printDialogOpened: ${_this.printDialogOpened}, masters: ${_this.masters}, busy: ${_this.busy}, resultSaved: ${_this.resultSaved}, candidates: ${_this.candidates}, candidate: ${_this.candidate}, order: ${_this.order}, partnerId: ${_this.partnerId})';
}


}

/// @nodoc
abstract mixin class $LabelingPrintViewStateCopyWith<$Res>  {
  factory $LabelingPrintViewStateCopyWith(LabelingPrintViewState value, $Res Function(LabelingPrintViewState) _then) = _$LabelingPrintViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? destinationOfficeId, String copies, bool printDialogOpened, LogisticsMasters? masters, bool busy, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class _$LabelingPrintViewStateCopyWithImpl<$Res>
    implements $LabelingPrintViewStateCopyWith<$Res> {
  _$LabelingPrintViewStateCopyWithImpl(this._self, this._then);

  final LabelingPrintViewState _self;
  final $Res Function(LabelingPrintViewState) _then;

/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? destinationOfficeId = freezed,Object? copies = null,Object? printDialogOpened = null,Object? masters = freezed,Object? busy = null,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,}) {
  return _then(LabelingPrintViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,copies: null == copies ? _self.copies : copies // ignore: cast_nullable_to_non_nullable
as String,printDialogOpened: null == printDialogOpened ? _self.printDialogOpened : printDialogOpened // ignore: cast_nullable_to_non_nullable
as bool,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of LabelingPrintViewState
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
}/// Create a copy of LabelingPrintViewState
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
}/// Create a copy of LabelingPrintViewState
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


/// Adds pattern-matching-related methods to [LabelingPrintViewState].
extension LabelingPrintViewStatePatterns on LabelingPrintViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelingPrintViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelingPrintViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelingPrintViewState value)  $default,){
final _that = this;
switch (_that) {
case _LabelingPrintViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelingPrintViewState value)?  $default,){
final _that = this;
switch (_that) {
case _LabelingPrintViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationOfficeId,  String copies,  bool printDialogOpened,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabelingPrintViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationOfficeId,_that.copies,_that.printDialogOpened,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationOfficeId,  String copies,  bool printDialogOpened,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId)  $default,) {final _that = this;
switch (_that) {
case _LabelingPrintViewState():
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationOfficeId,_that.copies,_that.printDialogOpened,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationOfficeId,  String copies,  bool printDialogOpened,  LogisticsMasters? masters,  bool busy,  bool resultSaved,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  int? partnerId)?  $default,) {final _that = this;
switch (_that) {
case _LabelingPrintViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationOfficeId,_that.copies,_that.printDialogOpened,_that.masters,_that.busy,_that.resultSaved,_that.candidates,_that.candidate,_that.order,_that.partnerId);case _:
  return null;

}
}

}

/// @nodoc


class _LabelingPrintViewState extends LabelingPrintViewState {
  const _LabelingPrintViewState({this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.error, this.destinationOfficeId, this.copies = '1', this.printDialogOpened = false, this.masters, this.busy = false, this.resultSaved = false,  List<LogisticsCandidate> candidates = const [], this.candidate, this.order, this.partnerId}): _candidates = candidates,super._();


@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  String? error;
@override final  int? destinationOfficeId;
@override@JsonKey() final  String copies;
@override@JsonKey() final  bool printDialogOpened;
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

/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelingPrintViewStateCopyWith<_LabelingPrintViewState> get copyWith => __$LabelingPrintViewStateCopyWithImpl<_LabelingPrintViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelingPrintViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.error, error) || other.error == error)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&(identical(other.copies, copies) || other.copies == copies)&&(identical(other.printDialogOpened, printDialogOpened) || other.printDialogOpened == printDialogOpened)&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.resultSaved, resultSaved) || other.resultSaved == resultSaved)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId,error,destinationOfficeId,copies,printDialogOpened,masters,busy,resultSaved,const DeepCollectionEquality().hash(_candidates),candidate,order,partnerId);
}

@override
String toString() {
    return 'LabelingPrintViewState(navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, error: $error, destinationOfficeId: $destinationOfficeId, copies: $copies, printDialogOpened: $printDialogOpened, masters: $masters, busy: $busy, resultSaved: $resultSaved, candidates: $candidates, candidate: $candidate, order: $order, partnerId: $partnerId)';
}


}

/// @nodoc
abstract mixin class _$LabelingPrintViewStateCopyWith<$Res> implements $LabelingPrintViewStateCopyWith<$Res> {
  factory _$LabelingPrintViewStateCopyWith(_LabelingPrintViewState value, $Res Function(_LabelingPrintViewState) _then) = __$LabelingPrintViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? destinationOfficeId, String copies, bool printDialogOpened, LogisticsMasters? masters, bool busy, bool resultSaved, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, int? partnerId
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;

}
/// @nodoc
class __$LabelingPrintViewStateCopyWithImpl<$Res>
    implements _$LabelingPrintViewStateCopyWith<$Res> {
  __$LabelingPrintViewStateCopyWithImpl(this._self, this._then);

  final _LabelingPrintViewState _self;
  final $Res Function(_LabelingPrintViewState) _then;

/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? destinationOfficeId = freezed,Object? copies = null,Object? printDialogOpened = null,Object? masters = freezed,Object? busy = null,Object? resultSaved = null,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? partnerId = freezed,}) {
  return _then(_LabelingPrintViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,destinationOfficeId: freezed == destinationOfficeId ? _self.destinationOfficeId : destinationOfficeId // ignore: cast_nullable_to_non_nullable
as int?,copies: null == copies ? _self.copies : copies // ignore: cast_nullable_to_non_nullable
as String,printDialogOpened: null == printDialogOpened ? _self.printDialogOpened : printDialogOpened // ignore: cast_nullable_to_non_nullable
as bool,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,resultSaved: null == resultSaved ? _self.resultSaved : resultSaved // ignore: cast_nullable_to_non_nullable
as bool,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of LabelingPrintViewState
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
}/// Create a copy of LabelingPrintViewState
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
}/// Create a copy of LabelingPrintViewState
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
