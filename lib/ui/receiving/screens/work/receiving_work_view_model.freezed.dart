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
mixin _$ReceivingWorkViewState {

 NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; String? get error; int? get destinationLocationId; bool get containerSorting;
/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivingWorkViewStateCopyWith<ReceivingWorkViewState> get copyWith => _$ReceivingWorkViewStateCopyWithImpl<ReceivingWorkViewState>(this as ReceivingWorkViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReceivingWorkViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivingWorkViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting));
}


@override
int get hashCode {
  final _this = this as ReceivingWorkViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.error,_this.destinationLocationId,_this.containerSorting);
}

@override
String toString() {
  final _this = this as ReceivingWorkViewState;
  return 'ReceivingWorkViewState(navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, error: ${_this.error}, destinationLocationId: ${_this.destinationLocationId}, containerSorting: ${_this.containerSorting})';
}


}

/// @nodoc
abstract mixin class $ReceivingWorkViewStateCopyWith<$Res>  {
  factory $ReceivingWorkViewStateCopyWith(ReceivingWorkViewState value, $Res Function(ReceivingWorkViewState) _then) = _$ReceivingWorkViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? destinationLocationId, bool containerSorting
});




}
/// @nodoc
class _$ReceivingWorkViewStateCopyWithImpl<$Res>
    implements $ReceivingWorkViewStateCopyWith<$Res> {
  _$ReceivingWorkViewStateCopyWithImpl(this._self, this._then);

  final ReceivingWorkViewState _self;
  final $Res Function(ReceivingWorkViewState) _then;

/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? destinationLocationId = freezed,Object? containerSorting = null,}) {
  return _then(ReceivingWorkViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationLocationId,  bool containerSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceivingWorkViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationLocationId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationLocationId,  bool containerSorting)  $default,) {final _that = this;
switch (_that) {
case _ReceivingWorkViewState():
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationLocationId,_that.containerSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationLocationId,  bool containerSorting)?  $default,) {final _that = this;
switch (_that) {
case _ReceivingWorkViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationLocationId,_that.containerSorting);case _:
  return null;

}
}

}

/// @nodoc


class _ReceivingWorkViewState implements ReceivingWorkViewState {
  const _ReceivingWorkViewState({this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.error, this.destinationLocationId, this.containerSorting = false});
  

@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  String? error;
@override final  int? destinationLocationId;
@override@JsonKey() final  bool containerSorting;

/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivingWorkViewStateCopyWith<_ReceivingWorkViewState> get copyWith => __$ReceivingWorkViewStateCopyWithImpl<_ReceivingWorkViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceivingWorkViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.error, error) || other.error == error)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId,error,destinationLocationId,containerSorting);
}

@override
String toString() {
    return 'ReceivingWorkViewState(navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, error: $error, destinationLocationId: $destinationLocationId, containerSorting: $containerSorting)';
}


}

/// @nodoc
abstract mixin class _$ReceivingWorkViewStateCopyWith<$Res> implements $ReceivingWorkViewStateCopyWith<$Res> {
  factory _$ReceivingWorkViewStateCopyWith(_ReceivingWorkViewState value, $Res Function(_ReceivingWorkViewState) _then) = __$ReceivingWorkViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? destinationLocationId, bool containerSorting
});




}
/// @nodoc
class __$ReceivingWorkViewStateCopyWithImpl<$Res>
    implements _$ReceivingWorkViewStateCopyWith<$Res> {
  __$ReceivingWorkViewStateCopyWithImpl(this._self, this._then);

  final _ReceivingWorkViewState _self;
  final $Res Function(_ReceivingWorkViewState) _then;

/// Create a copy of ReceivingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? destinationLocationId = freezed,Object? containerSorting = null,}) {
  return _then(_ReceivingWorkViewState(
navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
