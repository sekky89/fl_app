// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'putaway_selection_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PutawaySelectionInput {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PutawaySelectionInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PutawaySelectionInput()';
}


}

/// @nodoc
class $PutawaySelectionInputCopyWith<$Res>  {
$PutawaySelectionInputCopyWith(PutawaySelectionInput _, $Res Function(PutawaySelectionInput) __);
}


/// Adds pattern-matching-related methods to [PutawaySelectionInput].
extension PutawaySelectionInputPatterns on PutawaySelectionInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PutawayItemInput value)?  item,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PutawayItemInput() when item != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PutawayItemInput value)  item,}){
final _that = this;
switch (_that) {
case PutawayItemInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PutawayItemInput value)?  item,}){
final _that = this;
switch (_that) {
case PutawayItemInput() when item != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  item,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PutawayItemInput() when item != null:
return item();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  item,}) {final _that = this;
switch (_that) {
case PutawayItemInput():
return item();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  item,}) {final _that = this;
switch (_that) {
case PutawayItemInput() when item != null:
return item();case _:
  return null;

}
}

}

/// @nodoc


class PutawayItemInput implements PutawaySelectionInput {
  const PutawayItemInput();







@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PutawayItemInput);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PutawaySelectionInput.item()';
}


}




/// @nodoc
mixin _$PutawaySelectionState {

 LogisticsMasters? get masters; List<LogisticsCandidate> get candidates; String get search; bool get busy; String? get error; NavigationIntent? get navigationIntent;
/// Create a copy of PutawaySelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PutawaySelectionStateCopyWith<PutawaySelectionState> get copyWith => _$PutawaySelectionStateCopyWithImpl<PutawaySelectionState>(this as PutawaySelectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PutawaySelectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PutawaySelectionState&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.search, _this.search) || other.search == _this.search)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.navigationIntent, _this.navigationIntent) || other.navigationIntent == _this.navigationIntent));
}


@override
int get hashCode {
  final _this = this as PutawaySelectionState;
  return Object.hash(runtimeType,_this.masters,const DeepCollectionEquality().hash(_this.candidates),_this.search,_this.busy,_this.error,_this.navigationIntent);
}

@override
String toString() {
  final _this = this as PutawaySelectionState;
  return 'PutawaySelectionState(masters: ${_this.masters}, candidates: ${_this.candidates}, search: ${_this.search}, busy: ${_this.busy}, error: ${_this.error}, navigationIntent: ${_this.navigationIntent})';
}


}

/// @nodoc
abstract mixin class $PutawaySelectionStateCopyWith<$Res>  {
  factory $PutawaySelectionStateCopyWith(PutawaySelectionState value, $Res Function(PutawaySelectionState) _then) = _$PutawaySelectionStateCopyWithImpl;
@useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


$LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class _$PutawaySelectionStateCopyWithImpl<$Res>
    implements $PutawaySelectionStateCopyWith<$Res> {
  _$PutawaySelectionStateCopyWithImpl(this._self, this._then);

  final PutawaySelectionState _self;
  final $Res Function(PutawaySelectionState) _then;

/// Create a copy of PutawaySelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(PutawaySelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}
/// Create a copy of PutawaySelectionState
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


/// Adds pattern-matching-related methods to [PutawaySelectionState].
extension PutawaySelectionStatePatterns on PutawaySelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PutawaySelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PutawaySelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PutawaySelectionState value)  $default,){
final _that = this;
switch (_that) {
case _PutawaySelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PutawaySelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _PutawaySelectionState() when $default != null:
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
case _PutawaySelectionState() when $default != null:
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
case _PutawaySelectionState():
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
case _PutawaySelectionState() when $default != null:
return $default(_that.masters,_that.candidates,_that.search,_that.busy,_that.error,_that.navigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _PutawaySelectionState implements PutawaySelectionState {
  const _PutawaySelectionState({this.masters,  List<LogisticsCandidate> candidates = const [], this.search = '', this.busy = false, this.error, this.navigationIntent}): _candidates = candidates;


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

/// Create a copy of PutawaySelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PutawaySelectionStateCopyWith<_PutawaySelectionState> get copyWith => __$PutawaySelectionStateCopyWithImpl<_PutawaySelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PutawaySelectionState&&(identical(other.masters, masters) || other.masters == masters)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.search, search) || other.search == search)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.navigationIntent, navigationIntent) || other.navigationIntent == navigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,masters,const DeepCollectionEquality().hash(_candidates),search,busy,error,navigationIntent);
}

@override
String toString() {
    return 'PutawaySelectionState(masters: $masters, candidates: $candidates, search: $search, busy: $busy, error: $error, navigationIntent: $navigationIntent)';
}


}

/// @nodoc
abstract mixin class _$PutawaySelectionStateCopyWith<$Res> implements $PutawaySelectionStateCopyWith<$Res> {
  factory _$PutawaySelectionStateCopyWith(_PutawaySelectionState value, $Res Function(_PutawaySelectionState) _then) = __$PutawaySelectionStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsMasters? masters, List<LogisticsCandidate> candidates, String search, bool busy, String? error, NavigationIntent? navigationIntent
});


@override $LogisticsMastersCopyWith<$Res>? get masters;

}
/// @nodoc
class __$PutawaySelectionStateCopyWithImpl<$Res>
    implements _$PutawaySelectionStateCopyWith<$Res> {
  __$PutawaySelectionStateCopyWithImpl(this._self, this._then);

  final _PutawaySelectionState _self;
  final $Res Function(_PutawaySelectionState) _then;

/// Create a copy of PutawaySelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? masters = freezed,Object? candidates = null,Object? search = null,Object? busy = null,Object? error = freezed,Object? navigationIntent = freezed,}) {
  return _then(_PutawaySelectionState(
masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,navigationIntent: freezed == navigationIntent ? _self.navigationIntent : navigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

/// Create a copy of PutawaySelectionState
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
