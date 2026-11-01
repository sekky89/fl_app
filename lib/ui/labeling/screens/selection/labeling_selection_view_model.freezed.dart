// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'labeling_selection_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LabelingSelectionInput {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelingSelectionInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LabelingSelectionInput()';
}


}

/// @nodoc
class $LabelingSelectionInputCopyWith<$Res>  {
$LabelingSelectionInputCopyWith(LabelingSelectionInput _, $Res Function(LabelingSelectionInput) __);
}


/// Adds pattern-matching-related methods to [LabelingSelectionInput].
extension LabelingSelectionInputPatterns on LabelingSelectionInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LabelingPartnerInput value)?  partner,TResult Function( LabelingItemInput value)?  item,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LabelingPartnerInput() when partner != null:
return partner(_that);case LabelingItemInput() when item != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LabelingPartnerInput value)  partner,required TResult Function( LabelingItemInput value)  item,}){
final _that = this;
switch (_that) {
case LabelingPartnerInput():
return partner(_that);case LabelingItemInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LabelingPartnerInput value)?  partner,TResult? Function( LabelingItemInput value)?  item,}){
final _that = this;
switch (_that) {
case LabelingPartnerInput() when partner != null:
return partner(_that);case LabelingItemInput() when item != null:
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
case LabelingPartnerInput() when partner != null:
return partner();case LabelingItemInput() when item != null:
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
case LabelingPartnerInput():
return partner();case LabelingItemInput():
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
case LabelingPartnerInput() when partner != null:
return partner();case LabelingItemInput() when item != null:
return item(_that.partnerId);case _:
  return null;

}
}

}

/// @nodoc


class LabelingPartnerInput implements LabelingSelectionInput {
  const LabelingPartnerInput();







@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelingPartnerInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LabelingSelectionInput.partner()';
}


}




/// @nodoc


class LabelingItemInput implements LabelingSelectionInput {
  const LabelingItemInput({required this.partnerId});


 final  int partnerId;

/// Create a copy of LabelingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelingItemInputCopyWith<LabelingItemInput> get copyWith => _$LabelingItemInputCopyWithImpl<LabelingItemInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelingItemInput&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,partnerId);
}

@override
String toString() {
    return 'LabelingSelectionInput.item(partnerId: $partnerId)';
}


}

/// @nodoc
abstract mixin class $LabelingItemInputCopyWith<$Res> implements $LabelingSelectionInputCopyWith<$Res> {
  factory $LabelingItemInputCopyWith(LabelingItemInput value, $Res Function(LabelingItemInput) _then) = _$LabelingItemInputCopyWithImpl;
@useResult
$Res call({
 int partnerId
});




}
/// @nodoc
class _$LabelingItemInputCopyWithImpl<$Res>
    implements $LabelingItemInputCopyWith<$Res> {
  _$LabelingItemInputCopyWithImpl(this._self, this._then);

  final LabelingItemInput _self;
  final $Res Function(LabelingItemInput) _then;

/// Create a copy of LabelingSelectionInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? partnerId = null,}) {
  return _then(LabelingItemInput(
partnerId: null == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LabelingSelectionState {

 LogisticsMasters? get masters; List<LogisticsCandidate> get candidates; String get search; bool get busy; String? get error; NavigationIntent? get navigationIntent;
/// Create a copy of LabelingSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabelingSelectionStateCopyWith<LabelingSelectionState> get copyWith => _$LabelingSelectionStateCopyWithImpl<LabelingSelectionState>(this as LabelingSelectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabelingSelectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabelingSelectionState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as LabelingSelectionState;
  return Object.hash(runtimeType,_this.masters,const DeepCollectionEquality().hash(_this.candidates),_this.search,_this.busy,_this.error,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as LabelingSelectionState;
  return 'LabelingSelectionState(masters: ${_this.masters}, candidates: ${_this.candidates}, search: ${_this.search}, busy: ${_this.busy}, error: ${_this.error}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $LabelingSelectionStateCopyWith<$Res>  {
  factory $LabelingSelectionStateCopyWith(LabelingSelectionState value, $Res Function(LabelingSelectionState) _then) = _$LabelingSelectionStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$LabelingSelectionStateCopyWithImpl<$Res>
    implements $LabelingSelectionStateCopyWith<$Res> {
  _$LabelingSelectionStateCopyWithImpl(this._self, this._then);

  final LabelingSelectionState _self;
  final $Res Function(LabelingSelectionState) _then;

/// Create a copy of LabelingSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(LabelingSelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}
/// Create a copy of LabelingSelectionState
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


/// Adds pattern-matching-related methods to [LabelingSelectionState].
extension LabelingSelectionStatePatterns on LabelingSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabelingSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabelingSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabelingSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _LabelingSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabelingSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _LabelingSelectionState() when $default != null:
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
case _LabelingSelectionState() when $default != null:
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
case _LabelingSelectionState():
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
case _LabelingSelectionState() when $default != null:
return $default(_that.masters,_that.candidates,_that.search,_that.busy,_that.error,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _LabelingSelectionState implements LabelingSelectionState {
  const _LabelingSelectionState({this.masters,  List<LogisticsCandidate> candidates = const [], this.search = '', this.busy = false, this.error, this.navigationIntent}): _candidates = candidates;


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

/// Create a copy of LabelingSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabelingSelectionStateCopyWith<_LabelingSelectionState> get copyWith => __$LabelingSelectionStateCopyWithImpl<_LabelingSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabelingSelectionState&&(identical(other.masters, masters) || other.masters == masters)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.search, search) || other.search == search)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,const DeepCollectionEquality().hash(_candidates),search,busy,error,navigationIntent);
}

@override
String toString() {
    return 'LabelingSelectionState(masters: $masters, candidates: $candidates, search: $search, busy: $busy, error: $error, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$LabelingSelectionStateCopyWith<$Res> implements $LabelingSelectionStateCopyWith<$Res> {
  factory _$LabelingSelectionStateCopyWith(_LabelingSelectionState value, $Res Function(_LabelingSelectionState) _then) = __$LabelingSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$LabelingSelectionStateCopyWithImpl<$Res>
    implements _$LabelingSelectionStateCopyWith<$Res> {
  __$LabelingSelectionStateCopyWithImpl(this._self, this._then);

  final _LabelingSelectionState _self;
  final $Res Function(_LabelingSelectionState) _then;

/// Create a copy of LabelingSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(_LabelingSelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

/// Create a copy of LabelingSelectionState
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
