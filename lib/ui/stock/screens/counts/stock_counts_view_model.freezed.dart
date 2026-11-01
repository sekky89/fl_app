// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_counts_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockCountsViewState {

 int get ownerOrgId; bool get busy; bool get hasPendingUpdate; String? get error; String? get notice; NavigationIntent? get navigationIntent; StockCountState? get countSnapshot; String get quantity; List<LogisticsCount> get counts;
/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockCountsViewStateCopyWith<StockCountsViewState> get copyWith => _$StockCountsViewStateCopyWithImpl<StockCountsViewState>(this as StockCountsViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockCountsViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockCountsViewState&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.hasPendingUpdate, _this.hasPendingUpdate) || other.hasPendingUpdate == _this.hasPendingUpdate)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.countSnapshot, _this.countSnapshot) || other.countSnapshot == _this.countSnapshot)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&const DeepCollectionEquality().equals(other.counts, _this.counts));
}


@override
int get hashCode {
  final _this = this as StockCountsViewState;
  return Object.hash(runtimeType,_this.ownerOrgId,_this.busy,_this.hasPendingUpdate,_this.error,_this.notice,_this.navigationIntent,_this.countSnapshot,_this.quantity,const DeepCollectionEquality().hash(_this.counts));
}

@override
String toString() {
  final _this = this as StockCountsViewState;
  return 'StockCountsViewState(ownerOrgId: ${_this.ownerOrgId}, busy: ${_this.busy}, hasPendingUpdate: ${_this.hasPendingUpdate}, error: ${_this.error}, notice: ${_this.notice}, navigationIntent: ${_this.navigationIntent}, countSnapshot: ${_this.countSnapshot}, quantity: ${_this.quantity}, counts: ${_this.counts})';
}


}

/// @nodoc
abstract mixin class $StockCountsViewStateCopyWith<$Res>  {
  factory $StockCountsViewStateCopyWith(StockCountsViewState value, $Res Function(StockCountsViewState) _then) = _$StockCountsViewStateCopyWithImpl;
@useResult
$Res call({
 int ownerOrgId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, StockCountState? countSnapshot, String quantity, List<LogisticsCount> counts
});


$StockCountStateCopyWith<$Res>? get countSnapshot;

}
/// @nodoc
class _$StockCountsViewStateCopyWithImpl<$Res>
    implements $StockCountsViewStateCopyWith<$Res> {
  _$StockCountsViewStateCopyWithImpl(this._self, this._then);

  final StockCountsViewState _self;
  final $Res Function(StockCountsViewState) _then;

/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ownerOrgId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? countSnapshot = freezed,Object? quantity = null,Object? counts = null,}) {
  return _then(StockCountsViewState(
ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,countSnapshot: freezed == countSnapshot ? _self.countSnapshot : countSnapshot // ignore: cast_nullable_to_non_nullable
as StockCountState?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as List<LogisticsCount>,
  ));
}
/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockCountStateCopyWith<$Res>? get countSnapshot {
    if (_self.countSnapshot == null) {
    return null;
  }

  return $StockCountStateCopyWith<$Res>(_self.countSnapshot!, (value) {
    return _then(_self.copyWith(countSnapshot: value));
  });
}
}


/// Adds pattern-matching-related methods to [StockCountsViewState].
extension StockCountsViewStatePatterns on StockCountsViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockCountsViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockCountsViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockCountsViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockCountsViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int ownerOrgId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  StockCountState? countSnapshot,  String quantity,  List<LogisticsCount> counts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
return $default(_that.ownerOrgId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.countSnapshot,_that.quantity,_that.counts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int ownerOrgId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  StockCountState? countSnapshot,  String quantity,  List<LogisticsCount> counts)  $default,) {final _that = this;
switch (_that) {
case _StockCountsViewState():
return $default(_that.ownerOrgId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.countSnapshot,_that.quantity,_that.counts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int ownerOrgId,  bool busy,  bool hasPendingUpdate,  String? error,  String? notice,  NavigationIntent? navigationIntent,  StockCountState? countSnapshot,  String quantity,  List<LogisticsCount> counts)?  $default,) {final _that = this;
switch (_that) {
case _StockCountsViewState() when $default != null:
return $default(_that.ownerOrgId,_that.busy,_that.hasPendingUpdate,_that.error,_that.notice,_that.navigationIntent,_that.countSnapshot,_that.quantity,_that.counts);case _:
  return null;

}
}

}

/// @nodoc


class _StockCountsViewState extends StockCountsViewState {
  const _StockCountsViewState({required this.ownerOrgId, this.busy = false, this.hasPendingUpdate = false, this.error, this.notice, this.navigationIntent, this.countSnapshot, this.quantity = '',  List<LogisticsCount> counts = const []}): _counts = counts,super._();


@override final  int ownerOrgId;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool hasPendingUpdate;
@override final  String? error;
@override final  String? notice;
@override final  NavigationIntent? navigationIntent;
@override final  StockCountState? countSnapshot;
@override@JsonKey() final  String quantity;
 final  List<LogisticsCount> _counts;
@override@JsonKey() List<LogisticsCount> get counts {
  if (_counts is EqualUnmodifiableListView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_counts);
}


/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockCountsViewStateCopyWith<_StockCountsViewState> get copyWith => __$StockCountsViewStateCopyWithImpl<_StockCountsViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockCountsViewState&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.hasPendingUpdate, hasPendingUpdate) || other.hasPendingUpdate == hasPendingUpdate)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.countSnapshot, countSnapshot) || other.countSnapshot == countSnapshot)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&const DeepCollectionEquality().equals(other.counts, _counts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ownerOrgId,busy,hasPendingUpdate,error,notice,navigationIntent,countSnapshot,quantity,const DeepCollectionEquality().hash(_counts));
}

@override
String toString() {
    return 'StockCountsViewState(ownerOrgId: $ownerOrgId, busy: $busy, hasPendingUpdate: $hasPendingUpdate, error: $error, notice: $notice, navigationIntent: $navigationIntent, countSnapshot: $countSnapshot, quantity: $quantity, counts: $counts)';
}


}

/// @nodoc
abstract mixin class _$StockCountsViewStateCopyWith<$Res> implements $StockCountsViewStateCopyWith<$Res> {
  factory _$StockCountsViewStateCopyWith(_StockCountsViewState value, $Res Function(_StockCountsViewState) _then) = __$StockCountsViewStateCopyWithImpl;
@override @useResult
$Res call({
 int ownerOrgId, bool busy, bool hasPendingUpdate, String? error, String? notice, NavigationIntent? navigationIntent, StockCountState? countSnapshot, String quantity, List<LogisticsCount> counts
});


@override $StockCountStateCopyWith<$Res>? get countSnapshot;

}
/// @nodoc
class __$StockCountsViewStateCopyWithImpl<$Res>
    implements _$StockCountsViewStateCopyWith<$Res> {
  __$StockCountsViewStateCopyWithImpl(this._self, this._then);

  final _StockCountsViewState _self;
  final $Res Function(_StockCountsViewState) _then;

/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ownerOrgId = null,Object? busy = null,Object? hasPendingUpdate = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? countSnapshot = freezed,Object? quantity = null,Object? counts = null,}) {
  return _then(_StockCountsViewState(
ownerOrgId: null == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,hasPendingUpdate: null == hasPendingUpdate ? _self.hasPendingUpdate : hasPendingUpdate // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,countSnapshot: freezed == countSnapshot ? _self.countSnapshot : countSnapshot // ignore: cast_nullable_to_non_nullable
as StockCountState?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as List<LogisticsCount>,
  ));
}

/// Create a copy of StockCountsViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StockCountStateCopyWith<$Res>? get countSnapshot {
    if (_self.countSnapshot == null) {
    return null;
  }

  return $StockCountStateCopyWith<$Res>(_self.countSnapshot!, (value) {
    return _then(_self.copyWith(countSnapshot: value));
  });
}
}

// dart format on
