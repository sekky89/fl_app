// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_overview_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StockOverviewViewState {

 bool get busy; String? get error; String? get notice; NavigationIntent? get navigationIntent; LogisticsMasters? get masters; int? get ownerOrgId; int? get selectedStockId; List<LogisticsStock> get stocks;
/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StockOverviewViewStateCopyWith<StockOverviewViewState> get copyWith => _$StockOverviewViewStateCopyWithImpl<StockOverviewViewState>(this as StockOverviewViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StockOverviewViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StockOverviewViewState&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.selectedStockId, _this.selectedStockId) || other.selectedStockId == _this.selectedStockId)&&const DeepCollectionEquality().equals(other.stocks, _this.stocks));
}


@override
int get hashCode {
  final _this = this as StockOverviewViewState;
  return Object.hash(runtimeType,_this.busy,_this.error,_this.notice,_this.navigationIntent,_this.masters,_this.ownerOrgId,_this.selectedStockId,const DeepCollectionEquality().hash(_this.stocks));
}

@override
String toString() {
  final _this = this as StockOverviewViewState;
  return 'StockOverviewViewState(busy: ${_this.busy}, error: ${_this.error}, notice: ${_this.notice}, navigationIntent: ${_this.navigationIntent}, masters: ${_this.masters}, ownerOrgId: ${_this.ownerOrgId}, selectedStockId: ${_this.selectedStockId}, stocks: ${_this.stocks})';
}


}

/// @nodoc
abstract mixin class $StockOverviewViewStateCopyWith<$Res>  {
  factory $StockOverviewViewStateCopyWith(StockOverviewViewState value, $Res Function(StockOverviewViewState) _then) = _$StockOverviewViewStateCopyWithImpl;
@useResult
$Res call({
 bool busy, String? error, String? notice, NavigationIntent? navigationIntent, LogisticsMasters? masters, int? ownerOrgId, int? selectedStockId, List<LogisticsStock> stocks
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$StockOverviewViewStateCopyWithImpl<$Res>
    implements $StockOverviewViewStateCopyWith<$Res> {
  _$StockOverviewViewStateCopyWithImpl(this._self, this._then);

  final StockOverviewViewState _self;
  final $Res Function(StockOverviewViewState) _then;

/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? masters = freezed,Object? ownerOrgId = freezed,Object? selectedStockId = freezed,Object? stocks = null,}) {
  return _then(StockOverviewViewState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,selectedStockId: freezed == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int?,stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,
  ));
}
/// Create a copy of StockOverviewViewState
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


/// Adds pattern-matching-related methods to [StockOverviewViewState].
extension StockOverviewViewStatePatterns on StockOverviewViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StockOverviewViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StockOverviewViewState value)  $default,){
final _that = this;
switch (_that) {
case _StockOverviewViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StockOverviewViewState value)?  $default,){
final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  String? error,  String? notice,  NavigationIntent? navigationIntent,  LogisticsMasters? masters,  int? ownerOrgId,  int? selectedStockId,  List<LogisticsStock> stocks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
return $default(_that.busy,_that.error,_that.notice,_that.navigationIntent,_that.masters,_that.ownerOrgId,_that.selectedStockId,_that.stocks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  String? error,  String? notice,  NavigationIntent? navigationIntent,  LogisticsMasters? masters,  int? ownerOrgId,  int? selectedStockId,  List<LogisticsStock> stocks)  $default,) {final _that = this;
switch (_that) {
case _StockOverviewViewState():
return $default(_that.busy,_that.error,_that.notice,_that.navigationIntent,_that.masters,_that.ownerOrgId,_that.selectedStockId,_that.stocks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  String? error,  String? notice,  NavigationIntent? navigationIntent,  LogisticsMasters? masters,  int? ownerOrgId,  int? selectedStockId,  List<LogisticsStock> stocks)?  $default,) {final _that = this;
switch (_that) {
case _StockOverviewViewState() when $default != null:
return $default(_that.busy,_that.error,_that.notice,_that.navigationIntent,_that.masters,_that.ownerOrgId,_that.selectedStockId,_that.stocks);case _:
  return null;

}
}

}

/// @nodoc


class _StockOverviewViewState extends StockOverviewViewState {
  const _StockOverviewViewState({this.busy = false, this.error, this.notice, this.navigationIntent, this.masters, this.ownerOrgId, this.selectedStockId,  List<LogisticsStock> stocks = const []}): _stocks = stocks,super._();


@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  String? notice;
@override final  NavigationIntent? navigationIntent;
@override final  LogisticsMasters? masters;
@override final  int? ownerOrgId;
@override final  int? selectedStockId;
 final  List<LogisticsStock> _stocks;
@override@JsonKey() List<LogisticsStock> get stocks {
  if (_stocks is EqualUnmodifiableListView) return _stocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stocks);
}


/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StockOverviewViewStateCopyWith<_StockOverviewViewState> get copyWith => __$StockOverviewViewStateCopyWithImpl<_StockOverviewViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StockOverviewViewState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.selectedStockId, selectedStockId) || other.selectedStockId == selectedStockId)&&const DeepCollectionEquality().equals(other.stocks, _stocks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,busy,error,notice,navigationIntent,masters,ownerOrgId,selectedStockId,const DeepCollectionEquality().hash(_stocks));
}

@override
String toString() {
    return 'StockOverviewViewState(busy: $busy, error: $error, notice: $notice, navigationIntent: $navigationIntent, masters: $masters, ownerOrgId: $ownerOrgId, selectedStockId: $selectedStockId, stocks: $stocks)';
}


}

/// @nodoc
abstract mixin class _$StockOverviewViewStateCopyWith<$Res> implements $StockOverviewViewStateCopyWith<$Res> {
  factory _$StockOverviewViewStateCopyWith(_StockOverviewViewState value, $Res Function(_StockOverviewViewState) _then) = __$StockOverviewViewStateCopyWithImpl;
@override @useResult
$Res call({
 bool busy, String? error, String? notice, NavigationIntent? navigationIntent, LogisticsMasters? masters, int? ownerOrgId, int? selectedStockId, List<LogisticsStock> stocks
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$StockOverviewViewStateCopyWithImpl<$Res>
    implements _$StockOverviewViewStateCopyWith<$Res> {
  __$StockOverviewViewStateCopyWithImpl(this._self, this._then);

  final _StockOverviewViewState _self;
  final $Res Function(_StockOverviewViewState) _then;

/// Create a copy of StockOverviewViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? navigationIntent = freezed,Object? masters = freezed,Object? ownerOrgId = freezed,Object? selectedStockId = freezed,Object? stocks = null,}) {
  return _then(_StockOverviewViewState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,selectedStockId: freezed == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int?,stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,
  ));
}

/// Create a copy of StockOverviewViewState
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
