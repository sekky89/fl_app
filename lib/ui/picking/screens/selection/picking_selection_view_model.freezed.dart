// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'picking_selection_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickingSelectionInput {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingSelectionInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PickingSelectionInput()';
}


}

/// @nodoc
class $PickingSelectionInputCopyWith<$Res>  {
$PickingSelectionInputCopyWith(PickingSelectionInput _, $Res Function(PickingSelectionInput) __);
}


/// Adds pattern-matching-related methods to [PickingSelectionInput].
extension PickingSelectionInputPatterns on PickingSelectionInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PickingPartnerInput value)?  partner,TResult Function( PickingOfficeInput value)?  office,TResult Function( PickingItemInput value)?  item,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PickingPartnerInput() when partner != null:
return partner(_that);case PickingOfficeInput() when office != null:
return office(_that);case PickingItemInput() when item != null:
return item(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PickingPartnerInput value)  partner,required TResult Function( PickingOfficeInput value)  office,required TResult Function( PickingItemInput value)  item,}){
final _that = this;
switch (_that) {
case PickingPartnerInput():
return partner(_that);case PickingOfficeInput():
return office(_that);case PickingItemInput():
return item(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PickingPartnerInput value)?  partner,TResult? Function( PickingOfficeInput value)?  office,TResult? Function( PickingItemInput value)?  item,}){
final _that = this;
switch (_that) {
case PickingPartnerInput() when partner != null:
return partner(_that);case PickingOfficeInput() when office != null:
return office(_that);case PickingItemInput() when item != null:
return item(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  partner,TResult Function( int partnerId)?  office,TResult Function( int partnerId,  int officeId)?  item,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PickingPartnerInput() when partner != null:
return partner();case PickingOfficeInput() when office != null:
return office(_that.partnerId);case PickingItemInput() when item != null:
return item(_that.partnerId,_that.officeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  partner,required TResult Function( int partnerId)  office,required TResult Function( int partnerId,  int officeId)  item,}) {final _that = this;
switch (_that) {
case PickingPartnerInput():
return partner();case PickingOfficeInput():
return office(_that.partnerId);case PickingItemInput():
return item(_that.partnerId,_that.officeId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  partner,TResult? Function( int partnerId)?  office,TResult? Function( int partnerId,  int officeId)?  item,}) {final _that = this;
switch (_that) {
case PickingPartnerInput() when partner != null:
return partner();case PickingOfficeInput() when office != null:
return office(_that.partnerId);case PickingItemInput() when item != null:
return item(_that.partnerId,_that.officeId);case _:
  return null;

}
}

}

/// @nodoc


class PickingPartnerInput implements PickingSelectionInput {
  const PickingPartnerInput();







@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingPartnerInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PickingSelectionInput.partner()';
}


}




/// @nodoc


class PickingOfficeInput implements PickingSelectionInput {
  const PickingOfficeInput({required this.partnerId});


 final  int partnerId;

/// Create a copy of PickingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickingOfficeInputCopyWith<PickingOfficeInput> get copyWith => _$PickingOfficeInputCopyWithImpl<PickingOfficeInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingOfficeInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId);
}

@override
String toString() {
    return 'PickingSelectionInput.office(partnerId: $partnerId)';
}


}

/// @nodoc
abstract mixin class $PickingOfficeInputCopyWith<$Res> implements $PickingSelectionInputCopyWith<$Res> {
  factory $PickingOfficeInputCopyWith(PickingOfficeInput value, $Res Function(PickingOfficeInput) _then) = _$PickingOfficeInputCopyWithImpl;
@useResult
$Res call({
 int partnerId
});




}
/// @nodoc
class _$PickingOfficeInputCopyWithImpl<$Res>
    implements $PickingOfficeInputCopyWith<$Res> {
  _$PickingOfficeInputCopyWithImpl(this._self, this._then);

  final PickingOfficeInput _self;
  final $Res Function(PickingOfficeInput) _then;

/// Create a copy of PickingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? partnerId = null,}) {
  return _then(PickingOfficeInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PickingItemInput implements PickingSelectionInput {
  const PickingItemInput({required this.partnerId, required this.officeId});


 final  int partnerId;
 final  int officeId;

/// Create a copy of PickingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickingItemInputCopyWith<PickingItemInput> get copyWith => _$PickingItemInputCopyWithImpl<PickingItemInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingItemInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.officeId, officeId) || other.officeId == officeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId,officeId);
}

@override
String toString() {
    return 'PickingSelectionInput.item(partnerId: $partnerId, officeId: $officeId)';
}


}

/// @nodoc
abstract mixin class $PickingItemInputCopyWith<$Res> implements $PickingSelectionInputCopyWith<$Res> {
  factory $PickingItemInputCopyWith(PickingItemInput value, $Res Function(PickingItemInput) _then) = _$PickingItemInputCopyWithImpl;
@useResult
$Res call({
 int partnerId, int officeId
});




}
/// @nodoc
class _$PickingItemInputCopyWithImpl<$Res>
    implements $PickingItemInputCopyWith<$Res> {
  _$PickingItemInputCopyWithImpl(this._self, this._then);

  final PickingItemInput _self;
  final $Res Function(PickingItemInput) _then;

/// Create a copy of PickingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? partnerId = null,Object? officeId = null,}) {
  return _then(PickingItemInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,officeId: null == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PickingSelectionState {

 LogisticsMasters? get masters; List<LogisticsCandidate> get candidates; String get search; bool get busy; String? get error; NavigationIntent? get navigationIntent;
/// Create a copy of PickingSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickingSelectionStateCopyWith<PickingSelectionState> get copyWith => _$PickingSelectionStateCopyWithImpl<PickingSelectionState>(this as PickingSelectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PickingSelectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickingSelectionState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as PickingSelectionState;
  return Object.hash(runtimeType,_this.masters,const DeepCollectionEquality().hash(_this.candidates),_this.search,_this.busy,_this.error,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as PickingSelectionState;
  return 'PickingSelectionState(masters: ${_this.masters}, candidates: ${_this.candidates}, search: ${_this.search}, busy: ${_this.busy}, error: ${_this.error}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $PickingSelectionStateCopyWith<$Res>  {
  factory $PickingSelectionStateCopyWith(PickingSelectionState value, $Res Function(PickingSelectionState) _then) = _$PickingSelectionStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$PickingSelectionStateCopyWithImpl<$Res>
    implements $PickingSelectionStateCopyWith<$Res> {
  _$PickingSelectionStateCopyWithImpl(this._self, this._then);

  final PickingSelectionState _self;
  final $Res Function(PickingSelectionState) _then;

/// Create a copy of PickingSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(PickingSelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}
/// Create a copy of PickingSelectionState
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


/// Adds pattern-matching-related methods to [PickingSelectionState].
extension PickingSelectionStatePatterns on PickingSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickingSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickingSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickingSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _PickingSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickingSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _PickingSelectionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  List<LogisticsCandidate> candidates,  String search,  bool busy,  String? error,  NavigationIntent? navigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickingSelectionState() when $default != null:
return $default(_that.masters,_that.candidates,_that.search,_that.busy,_that.error,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsMasters? masters,  List<LogisticsCandidate> candidates,  String search,  bool busy,  String? error,  NavigationIntent? navigationIntent)  $default,) {final _that = this;
switch (_that) {
case _PickingSelectionState():
return $default(_that.masters,_that.candidates,_that.search,_that.busy,_that.error,_that.navigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsMasters? masters,  List<LogisticsCandidate> candidates,  String search,  bool busy,  String? error,  NavigationIntent? navigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _PickingSelectionState() when $default != null:
return $default(_that.masters,_that.candidates,_that.search,_that.busy,_that.error,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _PickingSelectionState implements PickingSelectionState {
  const _PickingSelectionState({this.masters,  List<LogisticsCandidate> candidates = const [], this.search = '', this.busy = false, this.error, this.navigationIntent}): _candidates = candidates;


@override final  LogisticsMasters? masters;
 final  List<LogisticsCandidate> _candidates;
@override@JsonKey() List<LogisticsCandidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override@JsonKey() final  String search;
@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  NavigationIntent? navigationIntent;

/// Create a copy of PickingSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickingSelectionStateCopyWith<_PickingSelectionState> get copyWith => __$PickingSelectionStateCopyWithImpl<_PickingSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickingSelectionState&&(identical(other.masters, masters) || other.masters == masters)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.search, search) || other.search == search)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,const DeepCollectionEquality().hash(_candidates),search,busy,error,navigationIntent);
}

@override
String toString() {
    return 'PickingSelectionState(masters: $masters, candidates: $candidates, search: $search, busy: $busy, error: $error, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$PickingSelectionStateCopyWith<$Res> implements $PickingSelectionStateCopyWith<$Res> {
  factory _$PickingSelectionStateCopyWith(_PickingSelectionState value, $Res Function(_PickingSelectionState) _then) = __$PickingSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$PickingSelectionStateCopyWithImpl<$Res>
    implements _$PickingSelectionStateCopyWith<$Res> {
  __$PickingSelectionStateCopyWithImpl(this._self, this._then);

  final _PickingSelectionState _self;
  final $Res Function(_PickingSelectionState) _then;

/// Create a copy of PickingSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(_PickingSelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

/// Create a copy of PickingSelectionState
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
