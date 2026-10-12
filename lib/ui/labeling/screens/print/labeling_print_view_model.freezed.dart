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
mixin _$LabelingPrintViewState {

 NavigationIntent? get navigationIntent; String get quantity; int? get ownerOrgId; int? get lotId; int? get stockStatusId; String? get error; int? get destinationOfficeId; String get copies; bool get printDialogOpened;
/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelingPrintViewStateCopyWith<LabelingPrintViewState> get copyWith => _$LabelingPrintViewStateCopyWithImpl<LabelingPrintViewState>(this as LabelingPrintViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabelingPrintViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelingPrintViewState&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.destinationOfficeId, _this.destinationOfficeId) || other.destinationOfficeId == _this.destinationOfficeId)&&(identical(other.copies, _this.copies) || other.copies == _this.copies)&&(identical(other.printDialogOpened, _this.printDialogOpened) || other.printDialogOpened == _this.printDialogOpened));
}


@override
int get hashCode {
  final _this = this as LabelingPrintViewState;
  return Object.hash(runtimeType,_this.navigationIntent,_this.quantity,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.error,_this.destinationOfficeId,_this.copies,_this.printDialogOpened);
}

@override
String toString() {
  final _this = this as LabelingPrintViewState;
  return 'LabelingPrintViewState(navigationIntent: ${_this.navigationIntent}, quantity: ${_this.quantity}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, error: ${_this.error}, destinationOfficeId: ${_this.destinationOfficeId}, copies: ${_this.copies}, printDialogOpened: ${_this.printDialogOpened})';
}


}

/// @nodoc
abstract mixin class $LabelingPrintViewStateCopyWith<$Res>  {
  factory $LabelingPrintViewStateCopyWith(LabelingPrintViewState value, $Res Function(LabelingPrintViewState) _then) = _$LabelingPrintViewStateCopyWithImpl;
@useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? destinationOfficeId, String copies, bool printDialogOpened
});




}
/// @nodoc
class _$LabelingPrintViewStateCopyWithImpl<$Res>
    implements $LabelingPrintViewStateCopyWith<$Res> {
  _$LabelingPrintViewStateCopyWithImpl(this._self, this._then);

  final LabelingPrintViewState _self;
  final $Res Function(LabelingPrintViewState) _then;

/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? destinationOfficeId = freezed,Object? copies = null,Object? printDialogOpened = null,}) {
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
as bool,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationOfficeId,  String copies,  bool printDialogOpened)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabelingPrintViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationOfficeId,_that.copies,_that.printDialogOpened);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationOfficeId,  String copies,  bool printDialogOpened)  $default,) {final _that = this;
switch (_that) {
case _LabelingPrintViewState():
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationOfficeId,_that.copies,_that.printDialogOpened);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NavigationIntent? navigationIntent,  String quantity,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  String? error,  int? destinationOfficeId,  String copies,  bool printDialogOpened)?  $default,) {final _that = this;
switch (_that) {
case _LabelingPrintViewState() when $default != null:
return $default(_that.navigationIntent,_that.quantity,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.error,_that.destinationOfficeId,_that.copies,_that.printDialogOpened);case _:
  return null;

}
}

}

/// @nodoc


class _LabelingPrintViewState implements LabelingPrintViewState {
  const _LabelingPrintViewState({this.navigationIntent, this.quantity = '', this.ownerOrgId, this.lotId, this.stockStatusId, this.error, this.destinationOfficeId, this.copies = '1', this.printDialogOpened = false});
  

@override final  NavigationIntent? navigationIntent;
@override@JsonKey() final  String quantity;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  String? error;
@override final  int? destinationOfficeId;
@override@JsonKey() final  String copies;
@override@JsonKey() final  bool printDialogOpened;

/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelingPrintViewStateCopyWith<_LabelingPrintViewState> get copyWith => __$LabelingPrintViewStateCopyWithImpl<_LabelingPrintViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelingPrintViewState&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.error, error) || other.error == error)&&(identical(other.destinationOfficeId, destinationOfficeId) || other.destinationOfficeId == destinationOfficeId)&&(identical(other.copies, copies) || other.copies == copies)&&(identical(other.printDialogOpened, printDialogOpened) || other.printDialogOpened == printDialogOpened));
}


@override
int get hashCode {
    return Object.hash(runtimeType,navigationIntent,quantity,ownerOrgId,lotId,stockStatusId,error,destinationOfficeId,copies,printDialogOpened);
}

@override
String toString() {
    return 'LabelingPrintViewState(navigationIntent: $navigationIntent, quantity: $quantity, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, error: $error, destinationOfficeId: $destinationOfficeId, copies: $copies, printDialogOpened: $printDialogOpened)';
}


}

/// @nodoc
abstract mixin class _$LabelingPrintViewStateCopyWith<$Res> implements $LabelingPrintViewStateCopyWith<$Res> {
  factory _$LabelingPrintViewStateCopyWith(_LabelingPrintViewState value, $Res Function(_LabelingPrintViewState) _then) = __$LabelingPrintViewStateCopyWithImpl;
@override @useResult
$Res call({
 NavigationIntent? navigationIntent, String quantity, int? ownerOrgId, int? lotId, int? stockStatusId, String? error, int? destinationOfficeId, String copies, bool printDialogOpened
});




}
/// @nodoc
class __$LabelingPrintViewStateCopyWithImpl<$Res>
    implements _$LabelingPrintViewStateCopyWith<$Res> {
  __$LabelingPrintViewStateCopyWithImpl(this._self, this._then);

  final _LabelingPrintViewState _self;
  final $Res Function(_LabelingPrintViewState) _then;

/// Create a copy of LabelingPrintViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? navigationIntent = freezed,Object? quantity = null,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? error = freezed,Object? destinationOfficeId = freezed,Object? copies = null,Object? printDialogOpened = null,}) {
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
as bool,
  ));
}


}

// dart format on
