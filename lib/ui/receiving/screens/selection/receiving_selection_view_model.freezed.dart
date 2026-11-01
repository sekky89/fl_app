// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receiving_selection_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReceivingSelectionInput {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivingSelectionInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReceivingSelectionInput()';
}


}

/// @nodoc
class $ReceivingSelectionInputCopyWith<$Res>  {
$ReceivingSelectionInputCopyWith(ReceivingSelectionInput _, $Res Function(ReceivingSelectionInput) __);
}


/// Adds pattern-matching-related methods to [ReceivingSelectionInput].
extension ReceivingSelectionInputPatterns on ReceivingSelectionInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReceivingPartnerInput value)?  partner,TResult Function( ReceivingItemInput value)?  item,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReceivingPartnerInput() when partner != null:
return partner(_that);case ReceivingItemInput() when item != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReceivingPartnerInput value)  partner,required TResult Function( ReceivingItemInput value)  item,}){
final _that = this;
switch (_that) {
case ReceivingPartnerInput():
return partner(_that);case ReceivingItemInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReceivingPartnerInput value)?  partner,TResult? Function( ReceivingItemInput value)?  item,}){
final _that = this;
switch (_that) {
case ReceivingPartnerInput() when partner != null:
return partner(_that);case ReceivingItemInput() when item != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  partner,TResult Function( int partnerId)?  item,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReceivingPartnerInput() when partner != null:
return partner();case ReceivingItemInput() when item != null:
return item(_that.partnerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  partner,required TResult Function( int partnerId)  item,}) {final _that = this;
switch (_that) {
case ReceivingPartnerInput():
return partner();case ReceivingItemInput():
return item(_that.partnerId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  partner,TResult? Function( int partnerId)?  item,}) {final _that = this;
switch (_that) {
case ReceivingPartnerInput() when partner != null:
return partner();case ReceivingItemInput() when item != null:
return item(_that.partnerId);case _:
  return null;

}
}

}

/// @nodoc


class ReceivingPartnerInput implements ReceivingSelectionInput {
  const ReceivingPartnerInput();







@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivingPartnerInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReceivingSelectionInput.partner()';
}


}




/// @nodoc


class ReceivingItemInput implements ReceivingSelectionInput {
  const ReceivingItemInput({required this.partnerId});


 final  int partnerId;

/// Create a copy of ReceivingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivingItemInputCopyWith<ReceivingItemInput> get copyWith => _$ReceivingItemInputCopyWithImpl<ReceivingItemInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivingItemInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId);
}

@override
String toString() {
    return 'ReceivingSelectionInput.item(partnerId: $partnerId)';
}


}

/// @nodoc
abstract mixin class $ReceivingItemInputCopyWith<$Res> implements $ReceivingSelectionInputCopyWith<$Res> {
  factory $ReceivingItemInputCopyWith(ReceivingItemInput value, $Res Function(ReceivingItemInput) _then) = _$ReceivingItemInputCopyWithImpl;
@useResult
$Res call({
 int partnerId
});




}
/// @nodoc
class _$ReceivingItemInputCopyWithImpl<$Res>
    implements $ReceivingItemInputCopyWith<$Res> {
  _$ReceivingItemInputCopyWithImpl(this._self, this._then);

  final ReceivingItemInput _self;
  final $Res Function(ReceivingItemInput) _then;

/// Create a copy of ReceivingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? partnerId = null,}) {
  return _then(ReceivingItemInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ReceivingSelectionState {

 LogisticsMasters? get masters; List<LogisticsCandidate> get candidates; String get search; bool get busy; String? get error; NavigationIntent? get navigationIntent;
/// Create a copy of ReceivingSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivingSelectionStateCopyWith<ReceivingSelectionState> get copyWith => _$ReceivingSelectionStateCopyWithImpl<ReceivingSelectionState>(this as ReceivingSelectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReceivingSelectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivingSelectionState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as ReceivingSelectionState;
  return Object.hash(runtimeType,_this.masters,const DeepCollectionEquality().hash(_this.candidates),_this.search,_this.busy,_this.error,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as ReceivingSelectionState;
  return 'ReceivingSelectionState(masters: ${_this.masters}, candidates: ${_this.candidates}, search: ${_this.search}, busy: ${_this.busy}, error: ${_this.error}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $ReceivingSelectionStateCopyWith<$Res>  {
  factory $ReceivingSelectionStateCopyWith(ReceivingSelectionState value, $Res Function(ReceivingSelectionState) _then) = _$ReceivingSelectionStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$ReceivingSelectionStateCopyWithImpl<$Res>
    implements $ReceivingSelectionStateCopyWith<$Res> {
  _$ReceivingSelectionStateCopyWithImpl(this._self, this._then);

  final ReceivingSelectionState _self;
  final $Res Function(ReceivingSelectionState) _then;

/// Create a copy of ReceivingSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(ReceivingSelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}
/// Create a copy of ReceivingSelectionState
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


/// Adds pattern-matching-related methods to [ReceivingSelectionState].
extension ReceivingSelectionStatePatterns on ReceivingSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceivingSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceivingSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceivingSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _ReceivingSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceivingSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _ReceivingSelectionState() when $default != null:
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
case _ReceivingSelectionState() when $default != null:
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
case _ReceivingSelectionState():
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
case _ReceivingSelectionState() when $default != null:
return $default(_that.masters,_that.candidates,_that.search,_that.busy,_that.error,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _ReceivingSelectionState implements ReceivingSelectionState {
  const _ReceivingSelectionState({this.masters,  List<LogisticsCandidate> candidates = const [], this.search = '', this.busy = false, this.error, this.navigationIntent}): _candidates = candidates;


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

/// Create a copy of ReceivingSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivingSelectionStateCopyWith<_ReceivingSelectionState> get copyWith => __$ReceivingSelectionStateCopyWithImpl<_ReceivingSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceivingSelectionState&&(identical(other.masters, masters) || other.masters == masters)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.search, search) || other.search == search)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,const DeepCollectionEquality().hash(_candidates),search,busy,error,navigationIntent);
}

@override
String toString() {
    return 'ReceivingSelectionState(masters: $masters, candidates: $candidates, search: $search, busy: $busy, error: $error, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$ReceivingSelectionStateCopyWith<$Res> implements $ReceivingSelectionStateCopyWith<$Res> {
  factory _$ReceivingSelectionStateCopyWith(_ReceivingSelectionState value, $Res Function(_ReceivingSelectionState) _then) = __$ReceivingSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$ReceivingSelectionStateCopyWithImpl<$Res>
    implements _$ReceivingSelectionStateCopyWith<$Res> {
  __$ReceivingSelectionStateCopyWithImpl(this._self, this._then);

  final _ReceivingSelectionState _self;
  final $Res Function(_ReceivingSelectionState) _then;

/// Create a copy of ReceivingSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(_ReceivingSelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

/// Create a copy of ReceivingSelectionState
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
