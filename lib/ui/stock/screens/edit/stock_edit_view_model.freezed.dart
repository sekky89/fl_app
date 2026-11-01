// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_edit_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockEditViewState {

 int get ownerOrgId; int get selectedStockId; bool get busy; bool get hasPendingUpdate; String? get error; String? get notice; NavigationIntent? get navigationIntent; String get quantity; List<LogisticsStock> get stocks; List<LogisticsCandidate> get candidates; int? get selectedCandidateId;
/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockEditViewStateCopyWith<StockEditViewState> get copyWith => _$StockEditViewStateCopyWithImpl<StockEditViewState>(this as StockEditViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockEditViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockEditViewState&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.selectedStockId, _this.selectedStockId) || other.selectedStockId == _this.selectedStockId)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.hasPendingUpdate, _this.hasPendingUpdate) || other.hasPendingUpdate == _this.hasPendingUpdate)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&const DeepCollectionEquality().equals(other.stocks, _this.stocks)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.selectedCandidateId, _this.selectedCandidateId) || other.selectedCandidateId == _this.selectedCandidateId));
}


@override
int get hashCode {
  final _this = this as StockEditViewState;
  return Object.hash(runtimeType,_this.ownerOrgId,_this.selectedStockId,_this.busy,_this.hasPendingUpdate,_this.error,_this.notice,_this.navigationIntent,_this.quantity,const DeepCollectionEquality().hash(_this.stocks),const DeepCollectionEquality().hash(_this.candidates),_this.selectedCandidateId);
}

@override
String toString() {
  final _this = this as StockEditViewState;
  return 'StockEditViewState(ownerOrgId: ${_this.ownerOrgId}, selectedStockId: ${_this.selectedStockId}, busy: ${_this.busy}, hasPendingUpdate: ${_this.hasPendingUpdate}, error: ${_this.error}, notice: ${_this.notice}, navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, stocks: ${_this.stocks}, candidates: ${_this.candidates}, selectedCandidateId: ${_this.selectedCandidateId})';
}


}

/// @nodoc
abstract mixin class $StockEditViewStateCopyWith<$Res>  {
  factory $StockEditViewStateCopyWith(StockEditViewState value, $Res Function(StockEditViewState) _then) = _$StockEditViewStateCopyWithImpl;
@useResult
$Res call({
 int ownerOrgId, int selectedStockId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, String quantity, List<LogisticsStock> stocks, List<LogisticsCandidate> candidates, int? selectedCandidateId
});




}
/// @nodoc
class _$StockEditViewStateCopyWithImpl<$Res>
    implements $StockEditViewStateCopyWith<$Res> {
  _$StockEditViewStateCopyWithImpl(this._self, this._then);

  final StockEditViewState _self;
  final $Res Function(StockEditViewState) _then;

/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ownerOrgId = null,Object? selectedStockId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? stocks = null,Object? candidates = null,Object? selectedCandidateId = freezed,}) {
  return _then(StockEditViewState(
ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,selectedStockId: null == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,selectedCandidateId: freezed == selectedCandidateId ? _self.selectedCandidateId : selectedCandidateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockEditViewState].
extension StockEditViewStatePatterns on StockEditViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockEditViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockEditViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockEditViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockEditViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockEditViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockEditViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int ownerOrgId,  int selectedStockId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  String quantity,  List<LogisticsStock> stocks,  List<LogisticsCandidate> candidates,  int? selectedCandidateId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockEditViewState() when $default != null:
return $default(_that.ownerOrgId,_that.selectedStockId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.quantity,_that.stocks,_that.candidates,_that.selectedCandidateId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int ownerOrgId,  int selectedStockId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  String quantity,  List<LogisticsStock> stocks,  List<LogisticsCandidate> candidates,  int? selectedCandidateId)  $default,) {final _that = this;
switch (_that) {
case _StockEditViewState():
return $default(_that.ownerOrgId,_that.selectedStockId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.quantity,_that.stocks,_that.candidates,_that.selectedCandidateId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int ownerOrgId,  int selectedStockId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  String quantity,  List<LogisticsStock> stocks,  List<LogisticsCandidate> candidates,  int? selectedCandidateId)?  $default,) {final _that = this;
switch (_that) {
case _StockEditViewState() when $default != null:
return $default(_that.ownerOrgId,_that.selectedStockId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.quantity,_that.stocks,_that.candidates,_that.selectedCandidateId);case _:
  return null;

}
}

}

/// @nodoc


class _StockEditViewState extends StockEditViewState {
  const _StockEditViewState({required this.ownerOrgId, required this.selectedStockId, this.busy = false, this.hasPendingUpdate = false, this.error, this.notice, this.navigationIntent, this.quantity = '',  List<LogisticsStock> stocks = const [],  List<LogisticsCandidate> candidates = const [], this.selectedCandidateId}): _stocks = stocks,_candidates = candidates,super._();


@override final  int ownerOrgId;
@override final  int selectedStockId;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool hasPendingUpdate;
@override final  String? error;
@override final  String? notice;
@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
 final  List<LogisticsStock> _stocks;
@override@JsonKey() List<LogisticsStock> get stocks {
  if (_stocks is EqualUnmodifiableListView) return _stocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stocks);
}

 final  List<LogisticsCandidate> _candidates;
@override@JsonKey() List<LogisticsCandidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override final  int? selectedCandidateId;

/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockEditViewStateCopyWith<_StockEditViewState> get copyWith => __$StockEditViewStateCopyWithImpl<_StockEditViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockEditViewState&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.selectedStockId, selectedStockId) || other.selectedStockId == selectedStockId)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.hasPendingUpdate, hasPendingUpdate) || other.hasPendingUpdate == hasPendingUpdate)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&const DeepCollectionEquality().equals(other.stocks, _stocks)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.selectedCandidateId, selectedCandidateId) || other.selectedCandidateId == selectedCandidateId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ownerOrgId,selectedStockId,busy,hasPendingUpdate,error,notice,navigationIntent,quantity,const DeepCollectionEquality().hash(_stocks),const DeepCollectionEquality().hash(_candidates),selectedCandidateId);
}

@override
String toString() {
    return 'StockEditViewState(ownerOrgId: $ownerOrgId, selectedStockId: $selectedStockId, busy: $busy, hasPendingUpdate: $hasPendingUpdate, error: $error, notice: $notice, navigationIntent: $navigationIntent, quantity: $quantity, stocks: $stocks, candidates: $candidates, selectedCandidateId: $selectedCandidateId)';
}


}

/// @nodoc
abstract mixin class _$StockEditViewStateCopyWith<$Res> implements $StockEditViewStateCopyWith<$Res> {
  factory _$StockEditViewStateCopyWith(_StockEditViewState value, $Res Function(_StockEditViewState) _then) = __$StockEditViewStateCopyWithImpl;
@override @useResult
$Res call({
 int ownerOrgId, int selectedStockId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, String quantity, List<LogisticsStock> stocks, List<LogisticsCandidate> candidates, int? selectedCandidateId
});




}
/// @nodoc
class __$StockEditViewStateCopyWithImpl<$Res>
    implements _$StockEditViewStateCopyWith<$Res> {
  __$StockEditViewStateCopyWithImpl(this._self, this._then);

  final _StockEditViewState _self;
  final $Res Function(_StockEditViewState) _then;

/// Create a copy of StockEditViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ownerOrgId = null,Object? selectedStockId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? stocks = null,Object? candidates = null,Object? selectedCandidateId = freezed,}) {
  return _then(_StockEditViewState(
ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,selectedStockId: null == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,selectedCandidateId: freezed == selectedCandidateId ? _self.selectedCandidateId : selectedCandidateId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
