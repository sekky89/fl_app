// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_reservations_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockReservationsViewState {

 int get ownerOrgId; bool get busy; bool get hasPendingUpdate; String? get error; String? get notice; NavigationIntent? get navigationIntent; String get quantity; List<LogisticsReservation> get reservations; int? get selectedReservationId;
/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockReservationsViewStateCopyWith<StockReservationsViewState> get copyWith => _$StockReservationsViewStateCopyWithImpl<StockReservationsViewState>(this as StockReservationsViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockReservationsViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockReservationsViewState&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.hasPendingUpdate, _this.hasPendingUpdate) || other.hasPendingUpdate == _this.hasPendingUpdate)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&const DeepCollectionEquality().equals(other.reservations, _this.reservations)&&(identical(other.selectedReservationId, _this.selectedReservationId) || other.selectedReservationId == _this.selectedReservationId));
}


@override
int get hashCode {
  final _this = this as StockReservationsViewState;
  return Object.hash(runtimeType,_this.ownerOrgId,_this.busy,_this.hasPendingUpdate,_this.error,_this.notice,_this.navigationIntent,_this.quantity,const DeepCollectionEquality().hash(_this.reservations),_this.selectedReservationId);
}

@override
String toString() {
  final _this = this as StockReservationsViewState;
  return 'StockReservationsViewState(ownerOrgId: ${_this.ownerOrgId}, busy: ${_this.busy}, hasPendingUpdate: ${_this.hasPendingUpdate}, error: ${_this.error}, notice: ${_this.notice}, navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, reservations: ${_this.reservations}, selectedReservationId: ${_this.selectedReservationId})';
}


}

/// @nodoc
abstract mixin class $StockReservationsViewStateCopyWith<$Res>  {
  factory $StockReservationsViewStateCopyWith(StockReservationsViewState value, $Res Function(StockReservationsViewState) _then) = _$StockReservationsViewStateCopyWithImpl;
@useResult
$Res call({
 int ownerOrgId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, String quantity, List<LogisticsReservation> reservations, int? selectedReservationId
});




}
/// @nodoc
class _$StockReservationsViewStateCopyWithImpl<$Res>
    implements $StockReservationsViewStateCopyWith<$Res> {
  _$StockReservationsViewStateCopyWithImpl(this._self, this._then);

  final StockReservationsViewState _self;
  final $Res Function(StockReservationsViewState) _then;

/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ownerOrgId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? reservations = null,Object? selectedReservationId = freezed,}) {
  return _then(StockReservationsViewState(
ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,reservations: null == reservations ? _self.reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,selectedReservationId: freezed == selectedReservationId ? _self.selectedReservationId : selectedReservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [StockReservationsViewState].
extension StockReservationsViewStatePatterns on StockReservationsViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockReservationsViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockReservationsViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockReservationsViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockReservationsViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockReservationsViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockReservationsViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int ownerOrgId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  String quantity,  List<LogisticsReservation> reservations,  int? selectedReservationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockReservationsViewState() when $default != null:
return $default(_that.ownerOrgId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.quantity,_that.reservations,_that.selectedReservationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int ownerOrgId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  String quantity,  List<LogisticsReservation> reservations,  int? selectedReservationId)  $default,) {final _that = this;
switch (_that) {
case _StockReservationsViewState():
return $default(_that.ownerOrgId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.quantity,_that.reservations,_that.selectedReservationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int ownerOrgId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  String quantity,  List<LogisticsReservation> reservations,  int? selectedReservationId)?  $default,) {final _that = this;
switch (_that) {
case _StockReservationsViewState() when $default != null:
return $default(_that.ownerOrgId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.quantity,_that.reservations,_that.selectedReservationId);case _:
  return null;

}
}

}

/// @nodoc


class _StockReservationsViewState extends StockReservationsViewState {
  const _StockReservationsViewState({required this.ownerOrgId, this.busy = false, this.hasPendingUpdate = false, this.error, this.notice, this.navigationIntent, this.quantity = '',  List<LogisticsReservation> reservations = const [], this.selectedReservationId}): _reservations = reservations,super._();


@override final  int ownerOrgId;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool hasPendingUpdate;
@override final  String? error;
@override final  String? notice;
@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
 final  List<LogisticsReservation> _reservations;
@override@JsonKey() List<LogisticsReservation> get reservations {
  if (_reservations is EqualUnmodifiableListView) return _reservations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reservations);
}

@override final  int? selectedReservationId;

/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockReservationsViewStateCopyWith<_StockReservationsViewState> get copyWith => __$StockReservationsViewStateCopyWithImpl<_StockReservationsViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockReservationsViewState&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.hasPendingUpdate, hasPendingUpdate) || other.hasPendingUpdate == hasPendingUpdate)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&const DeepCollectionEquality().equals(other.reservations, _reservations)&&(identical(other.selectedReservationId, selectedReservationId) || other.selectedReservationId == selectedReservationId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ownerOrgId,busy,hasPendingUpdate,error,notice,navigationIntent,quantity,const DeepCollectionEquality().hash(_reservations),selectedReservationId);
}

@override
String toString() {
    return 'StockReservationsViewState(ownerOrgId: $ownerOrgId, busy: $busy, hasPendingUpdate: $hasPendingUpdate, error: $error, notice: $notice, navigationIntent: $navigationIntent, quantity: $quantity, reservations: $reservations, selectedReservationId: $selectedReservationId)';
}


}

/// @nodoc
abstract mixin class _$StockReservationsViewStateCopyWith<$Res> implements $StockReservationsViewStateCopyWith<$Res> {
  factory _$StockReservationsViewStateCopyWith(_StockReservationsViewState value, $Res Function(_StockReservationsViewState) _then) = __$StockReservationsViewStateCopyWithImpl;
@override @useResult
$Res call({
 int ownerOrgId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, String quantity, List<LogisticsReservation> reservations, int? selectedReservationId
});




}
/// @nodoc
class __$StockReservationsViewStateCopyWithImpl<$Res>
    implements _$StockReservationsViewStateCopyWith<$Res> {
  __$StockReservationsViewStateCopyWithImpl(this._self, this._then);

  final _StockReservationsViewState _self;
  final $Res Function(_StockReservationsViewState) _then;

/// Create a copy of StockReservationsViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ownerOrgId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? quantity = null,Object? reservations = null,Object? selectedReservationId = freezed,}) {
  return _then(_StockReservationsViewState(
ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,reservations: null == reservations ? _self._reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,selectedReservationId: freezed == selectedReservationId ? _self.selectedReservationId : selectedReservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
