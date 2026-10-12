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
mixin _$SortingWorkViewState {

 NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; String? get error; int? get sourceLocationId; int? get destinationLocationId; String get containerCode;
/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortingWorkViewStateCopyWith<SortingWorkViewState> get copyWith => _$SortingWorkViewStateCopyWithImpl<SortingWorkViewState>(this as SortingWorkViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SortingWorkViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortingWorkViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&(identical(other.containerCode, _this.containerCode) || other.containerCode == _this.containerCode));
}


@override
int get hashCode {
  final _this = this as SortingWorkViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.error,_this.sourceLocationId,_this.destinationLocationId,_this.containerCode);
}

@override
String toString() {
  final _this = this as SortingWorkViewState;
  return 'SortingWorkViewState(navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, error: ${_this.error}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, containerCode: ${_this.containerCode})';
}


}

/// @nodoc
abstract mixin class $SortingWorkViewStateCopyWith<$Res>  {
  factory $SortingWorkViewStateCopyWith(SortingWorkViewState value, $Res Function(SortingWorkViewState) _then) = _$SortingWorkViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? sourceLocationId, int? destinationLocationId, String containerCode
});




}
/// @nodoc
class _$SortingWorkViewStateCopyWithImpl<$Res>
    implements $SortingWorkViewStateCopyWith<$Res> {
  _$SortingWorkViewStateCopyWithImpl(this._self, this._then);

  final SortingWorkViewState _self;
  final $Res Function(SortingWorkViewState) _then;

/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? containerCode = null,}) {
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
as String,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? destinationLocationId,  String containerCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SortingWorkViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.containerCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? destinationLocationId,  String containerCode)  $default,) {final _that = this;
switch (_that) {
case _SortingWorkViewState():
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.containerCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? sourceLocationId,  int? destinationLocationId,  String containerCode)?  $default,) {final _that = this;
switch (_that) {
case _SortingWorkViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.sourceLocationId,_that.destinationLocationId,_that.containerCode);case _:
  return null;

}
}

}

/// @nodoc


class _SortingWorkViewState implements SortingWorkViewState {
  const _SortingWorkViewState({this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.error, this.sourceLocationId, this.destinationLocationId, this.containerCode = ''});
  

@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  String? error;
@override final  int? sourceLocationId;
@override final  int? destinationLocationId;
@override@JsonKey() final  String containerCode;

/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SortingWorkViewStateCopyWith<_SortingWorkViewState> get copyWith => __$SortingWorkViewStateCopyWithImpl<_SortingWorkViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SortingWorkViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.error, error) || other.error == error)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&(identical(other.containerCode, containerCode) || other.containerCode == containerCode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId,error,sourceLocationId,destinationLocationId,containerCode);
}

@override
String toString() {
    return 'SortingWorkViewState(navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, error: $error, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, containerCode: $containerCode)';
}


}

/// @nodoc
abstract mixin class _$SortingWorkViewStateCopyWith<$Res> implements $SortingWorkViewStateCopyWith<$Res> {
  factory _$SortingWorkViewStateCopyWith(_SortingWorkViewState value, $Res Function(_SortingWorkViewState) _then) = __$SortingWorkViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? sourceLocationId, int? destinationLocationId, String containerCode
});




}
/// @nodoc
class __$SortingWorkViewStateCopyWithImpl<$Res>
    implements _$SortingWorkViewStateCopyWith<$Res> {
  __$SortingWorkViewStateCopyWithImpl(this._self, this._then);

  final _SortingWorkViewState _self;
  final $Res Function(_SortingWorkViewState) _then;

/// Create a copy of SortingWorkViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? containerCode = null,}) {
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
as String,
  ));
}


}

// dart format on
