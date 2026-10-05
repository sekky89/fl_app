// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_screen_flow_contracts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryShelfSelectionState {

 InventoryPhase get phase; List<InventoryShelf> get shelves;
/// Create a copy of InventoryShelfSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryShelfSelectionStateCopyWith<InventoryShelfSelectionState> get copyWith => _$InventoryShelfSelectionStateCopyWithImpl<InventoryShelfSelectionState>(this as InventoryShelfSelectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryShelfSelectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryShelfSelectionState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&const DeepCollectionEquality().equals(other.shelves, _this.shelves));
}


@override
int get hashCode {
  final _this = this as InventoryShelfSelectionState;
  return Object.hash(runtimeType,_this.phase,const DeepCollectionEquality().hash(_this.shelves));
}

@override
String toString() {
  final _this = this as InventoryShelfSelectionState;
  return 'InventoryShelfSelectionState(phase: ${_this.phase}, shelves: ${_this.shelves})';
}


}

/// @nodoc
abstract mixin class $InventoryShelfSelectionStateCopyWith<$Res>  {
  factory $InventoryShelfSelectionStateCopyWith(InventoryShelfSelectionState value, $Res Function(InventoryShelfSelectionState) _then) = _$InventoryShelfSelectionStateCopyWithImpl;
@useResult
$Res call({
 InventoryPhase phase, List<InventoryShelf> shelves
});




}
/// @nodoc
class _$InventoryShelfSelectionStateCopyWithImpl<$Res>
    implements $InventoryShelfSelectionStateCopyWith<$Res> {
  _$InventoryShelfSelectionStateCopyWithImpl(this._self, this._then);

  final InventoryShelfSelectionState _self;
  final $Res Function(InventoryShelfSelectionState) _then;

/// Create a copy of InventoryShelfSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? shelves = null,}) {
  return _then(InventoryShelfSelectionState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,shelves: null == shelves ? _self.shelves : shelves // ignore: cast_nullable_to_non_nullable
as List<InventoryShelf>,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryShelfSelectionState].
extension InventoryShelfSelectionStatePatterns on InventoryShelfSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryShelfSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryShelfSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryShelfSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryShelfSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryShelfSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryShelfSelectionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryPhase phase,  List<InventoryShelf> shelves)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryShelfSelectionState() when $default != null:
return $default(_that.phase,_that.shelves);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryPhase phase,  List<InventoryShelf> shelves)  $default,) {final _that = this;
switch (_that) {
case _InventoryShelfSelectionState():
return $default(_that.phase,_that.shelves);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryPhase phase,  List<InventoryShelf> shelves)?  $default,) {final _that = this;
switch (_that) {
case _InventoryShelfSelectionState() when $default != null:
return $default(_that.phase,_that.shelves);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryShelfSelectionState implements InventoryShelfSelectionState {
  const _InventoryShelfSelectionState({required this.phase, required  List<InventoryShelf> shelves}): _shelves = shelves;
  

@override final  InventoryPhase phase;
 final  List<InventoryShelf> _shelves;
@override List<InventoryShelf> get shelves {
  if (_shelves is EqualUnmodifiableListView) return _shelves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shelves);
}


/// Create a copy of InventoryShelfSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryShelfSelectionStateCopyWith<_InventoryShelfSelectionState> get copyWith => __$InventoryShelfSelectionStateCopyWithImpl<_InventoryShelfSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryShelfSelectionState&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.shelves, _shelves));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(_shelves));
}

@override
String toString() {
    return 'InventoryShelfSelectionState(phase: $phase, shelves: $shelves)';
}


}

/// @nodoc
abstract mixin class _$InventoryShelfSelectionStateCopyWith<$Res> implements $InventoryShelfSelectionStateCopyWith<$Res> {
  factory _$InventoryShelfSelectionStateCopyWith(_InventoryShelfSelectionState value, $Res Function(_InventoryShelfSelectionState) _then) = __$InventoryShelfSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 InventoryPhase phase, List<InventoryShelf> shelves
});




}
/// @nodoc
class __$InventoryShelfSelectionStateCopyWithImpl<$Res>
    implements _$InventoryShelfSelectionStateCopyWith<$Res> {
  __$InventoryShelfSelectionStateCopyWithImpl(this._self, this._then);

  final _InventoryShelfSelectionState _self;
  final $Res Function(_InventoryShelfSelectionState) _then;

/// Create a copy of InventoryShelfSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? shelves = null,}) {
  return _then(_InventoryShelfSelectionState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,shelves: null == shelves ? _self._shelves : shelves // ignore: cast_nullable_to_non_nullable
as List<InventoryShelf>,
  ));
}


}

/// @nodoc
mixin _$InventoryCountingState {

 InventoryPhase get phase; List<InventoryCountLine> get lines; List<InventoryQuantityFieldState> get quantityFields; List<InventoryValidationIssue> get validationIssues; List<InventorySubmissionFieldError> get submissionFieldErrors; bool get isDirty;
/// Create a copy of InventoryCountingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryCountingStateCopyWith<InventoryCountingState> get copyWith => _$InventoryCountingStateCopyWithImpl<InventoryCountingState>(this as InventoryCountingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryCountingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryCountingState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&const DeepCollectionEquality().equals(other.quantityFields, _this.quantityFields)&&const DeepCollectionEquality().equals(other.validationIssues, _this.validationIssues)&&const DeepCollectionEquality().equals(other.submissionFieldErrors, _this.submissionFieldErrors)&&(identical(other.isDirty, _this.isDirty) || other.isDirty == _this.isDirty));
}


@override
int get hashCode {
  final _this = this as InventoryCountingState;
  return Object.hash(runtimeType,_this.phase,const DeepCollectionEquality().hash(_this.lines),const DeepCollectionEquality().hash(_this.quantityFields),const DeepCollectionEquality().hash(_this.validationIssues),const DeepCollectionEquality().hash(_this.submissionFieldErrors),_this.isDirty);
}

@override
String toString() {
  final _this = this as InventoryCountingState;
  return 'InventoryCountingState(phase: ${_this.phase}, lines: ${_this.lines}, quantityFields: ${_this.quantityFields}, validationIssues: ${_this.validationIssues}, submissionFieldErrors: ${_this.submissionFieldErrors}, isDirty: ${_this.isDirty})';
}


}

/// @nodoc
abstract mixin class $InventoryCountingStateCopyWith<$Res>  {
  factory $InventoryCountingStateCopyWith(InventoryCountingState value, $Res Function(InventoryCountingState) _then) = _$InventoryCountingStateCopyWithImpl;
@useResult
$Res call({
 InventoryPhase phase, List<InventoryCountLine> lines, List<InventoryQuantityFieldState> quantityFields, List<InventoryValidationIssue> validationIssues, List<InventorySubmissionFieldError> submissionFieldErrors, bool isDirty
});




}
/// @nodoc
class _$InventoryCountingStateCopyWithImpl<$Res>
    implements $InventoryCountingStateCopyWith<$Res> {
  _$InventoryCountingStateCopyWithImpl(this._self, this._then);

  final InventoryCountingState _self;
  final $Res Function(InventoryCountingState) _then;

/// Create a copy of InventoryCountingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? lines = null,Object? quantityFields = null,Object? validationIssues = null,Object? submissionFieldErrors = null,Object? isDirty = null,}) {
  return _then(InventoryCountingState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,quantityFields: null == quantityFields ? _self.quantityFields : quantityFields // ignore: cast_nullable_to_non_nullable
as List<InventoryQuantityFieldState>,validationIssues: null == validationIssues ? _self.validationIssues : validationIssues // ignore: cast_nullable_to_non_nullable
as List<InventoryValidationIssue>,submissionFieldErrors: null == submissionFieldErrors ? _self.submissionFieldErrors : submissionFieldErrors // ignore: cast_nullable_to_non_nullable
as List<InventorySubmissionFieldError>,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryCountingState].
extension InventoryCountingStatePatterns on InventoryCountingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryCountingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryCountingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryCountingState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryCountingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryCountingState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryCountingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryPhase phase,  List<InventoryCountLine> lines,  List<InventoryQuantityFieldState> quantityFields,  List<InventoryValidationIssue> validationIssues,  List<InventorySubmissionFieldError> submissionFieldErrors,  bool isDirty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryCountingState() when $default != null:
return $default(_that.phase,_that.lines,_that.quantityFields,_that.validationIssues,_that.submissionFieldErrors,_that.isDirty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryPhase phase,  List<InventoryCountLine> lines,  List<InventoryQuantityFieldState> quantityFields,  List<InventoryValidationIssue> validationIssues,  List<InventorySubmissionFieldError> submissionFieldErrors,  bool isDirty)  $default,) {final _that = this;
switch (_that) {
case _InventoryCountingState():
return $default(_that.phase,_that.lines,_that.quantityFields,_that.validationIssues,_that.submissionFieldErrors,_that.isDirty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryPhase phase,  List<InventoryCountLine> lines,  List<InventoryQuantityFieldState> quantityFields,  List<InventoryValidationIssue> validationIssues,  List<InventorySubmissionFieldError> submissionFieldErrors,  bool isDirty)?  $default,) {final _that = this;
switch (_that) {
case _InventoryCountingState() when $default != null:
return $default(_that.phase,_that.lines,_that.quantityFields,_that.validationIssues,_that.submissionFieldErrors,_that.isDirty);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryCountingState extends InventoryCountingState {
  const _InventoryCountingState({required this.phase, required  List<InventoryCountLine> lines, required  List<InventoryQuantityFieldState> quantityFields, required  List<InventoryValidationIssue> validationIssues, required  List<InventorySubmissionFieldError> submissionFieldErrors, required this.isDirty}): _lines = lines,_quantityFields = quantityFields,_validationIssues = validationIssues,_submissionFieldErrors = submissionFieldErrors,super._();
  

@override final  InventoryPhase phase;
 final  List<InventoryCountLine> _lines;
@override List<InventoryCountLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  List<InventoryQuantityFieldState> _quantityFields;
@override List<InventoryQuantityFieldState> get quantityFields {
  if (_quantityFields is EqualUnmodifiableListView) return _quantityFields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_quantityFields);
}

 final  List<InventoryValidationIssue> _validationIssues;
@override List<InventoryValidationIssue> get validationIssues {
  if (_validationIssues is EqualUnmodifiableListView) return _validationIssues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_validationIssues);
}

 final  List<InventorySubmissionFieldError> _submissionFieldErrors;
@override List<InventorySubmissionFieldError> get submissionFieldErrors {
  if (_submissionFieldErrors is EqualUnmodifiableListView) return _submissionFieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_submissionFieldErrors);
}

@override final  bool isDirty;

/// Create a copy of InventoryCountingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryCountingStateCopyWith<_InventoryCountingState> get copyWith => __$InventoryCountingStateCopyWithImpl<_InventoryCountingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryCountingState&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.lines, _lines)&&const DeepCollectionEquality().equals(other.quantityFields, _quantityFields)&&const DeepCollectionEquality().equals(other.validationIssues, _validationIssues)&&const DeepCollectionEquality().equals(other.submissionFieldErrors, _submissionFieldErrors)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_quantityFields),const DeepCollectionEquality().hash(_validationIssues),const DeepCollectionEquality().hash(_submissionFieldErrors),isDirty);
}

@override
String toString() {
    return 'InventoryCountingState(phase: $phase, lines: $lines, quantityFields: $quantityFields, validationIssues: $validationIssues, submissionFieldErrors: $submissionFieldErrors, isDirty: $isDirty)';
}


}

/// @nodoc
abstract mixin class _$InventoryCountingStateCopyWith<$Res> implements $InventoryCountingStateCopyWith<$Res> {
  factory _$InventoryCountingStateCopyWith(_InventoryCountingState value, $Res Function(_InventoryCountingState) _then) = __$InventoryCountingStateCopyWithImpl;
@override @useResult
$Res call({
 InventoryPhase phase, List<InventoryCountLine> lines, List<InventoryQuantityFieldState> quantityFields, List<InventoryValidationIssue> validationIssues, List<InventorySubmissionFieldError> submissionFieldErrors, bool isDirty
});




}
/// @nodoc
class __$InventoryCountingStateCopyWithImpl<$Res>
    implements _$InventoryCountingStateCopyWith<$Res> {
  __$InventoryCountingStateCopyWithImpl(this._self, this._then);

  final _InventoryCountingState _self;
  final $Res Function(_InventoryCountingState) _then;

/// Create a copy of InventoryCountingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? lines = null,Object? quantityFields = null,Object? validationIssues = null,Object? submissionFieldErrors = null,Object? isDirty = null,}) {
  return _then(_InventoryCountingState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,quantityFields: null == quantityFields ? _self._quantityFields : quantityFields // ignore: cast_nullable_to_non_nullable
as List<InventoryQuantityFieldState>,validationIssues: null == validationIssues ? _self._validationIssues : validationIssues // ignore: cast_nullable_to_non_nullable
as List<InventoryValidationIssue>,submissionFieldErrors: null == submissionFieldErrors ? _self._submissionFieldErrors : submissionFieldErrors // ignore: cast_nullable_to_non_nullable
as List<InventorySubmissionFieldError>,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$InventoryReviewState {

 InventoryPhase get phase; List<InventoryCountLine> get lines; InventorySubmissionFailureKind? get submissionFailureKind; NavigationIntent? get submissionNavigationIntent;
/// Create a copy of InventoryReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryReviewStateCopyWith<InventoryReviewState> get copyWith => _$InventoryReviewStateCopyWithImpl<InventoryReviewState>(this as InventoryReviewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryReviewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryReviewState&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.submissionFailureKind, _this.submissionFailureKind) || other.submissionFailureKind == _this.submissionFailureKind)&&(identical(other.submissionNavigationIntent, _this.submissionNavigationIntent) || other.submissionNavigationIntent == _this.submissionNavigationIntent));
}


@override
int get hashCode {
  final _this = this as InventoryReviewState;
  return Object.hash(runtimeType,_this.phase,const DeepCollectionEquality().hash(_this.lines),_this.submissionFailureKind,_this.submissionNavigationIntent);
}

@override
String toString() {
  final _this = this as InventoryReviewState;
  return 'InventoryReviewState(phase: ${_this.phase}, lines: ${_this.lines}, submissionFailureKind: ${_this.submissionFailureKind}, submissionNavigationIntent: ${_this.submissionNavigationIntent})';
}


}

/// @nodoc
abstract mixin class $InventoryReviewStateCopyWith<$Res>  {
  factory $InventoryReviewStateCopyWith(InventoryReviewState value, $Res Function(InventoryReviewState) _then) = _$InventoryReviewStateCopyWithImpl;
@useResult
$Res call({
 InventoryPhase phase, List<InventoryCountLine> lines, InventorySubmissionFailureKind? submissionFailureKind, NavigationIntent? submissionNavigationIntent
});




}
/// @nodoc
class _$InventoryReviewStateCopyWithImpl<$Res>
    implements $InventoryReviewStateCopyWith<$Res> {
  _$InventoryReviewStateCopyWithImpl(this._self, this._then);

  final InventoryReviewState _self;
  final $Res Function(InventoryReviewState) _then;

/// Create a copy of InventoryReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? lines = null,Object? submissionFailureKind = freezed,Object? submissionNavigationIntent = freezed,}) {
  return _then(InventoryReviewState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,submissionFailureKind: freezed == submissionFailureKind ? _self.submissionFailureKind : submissionFailureKind // ignore: cast_nullable_to_non_nullable
as InventorySubmissionFailureKind?,submissionNavigationIntent: freezed == submissionNavigationIntent ? _self.submissionNavigationIntent : submissionNavigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryReviewState].
extension InventoryReviewStatePatterns on InventoryReviewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryReviewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryReviewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryReviewState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryReviewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryReviewState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryReviewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryPhase phase,  List<InventoryCountLine> lines,  InventorySubmissionFailureKind? submissionFailureKind,  NavigationIntent? submissionNavigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryReviewState() when $default != null:
return $default(_that.phase,_that.lines,_that.submissionFailureKind,_that.submissionNavigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryPhase phase,  List<InventoryCountLine> lines,  InventorySubmissionFailureKind? submissionFailureKind,  NavigationIntent? submissionNavigationIntent)  $default,) {final _that = this;
switch (_that) {
case _InventoryReviewState():
return $default(_that.phase,_that.lines,_that.submissionFailureKind,_that.submissionNavigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryPhase phase,  List<InventoryCountLine> lines,  InventorySubmissionFailureKind? submissionFailureKind,  NavigationIntent? submissionNavigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _InventoryReviewState() when $default != null:
return $default(_that.phase,_that.lines,_that.submissionFailureKind,_that.submissionNavigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryReviewState implements InventoryReviewState {
  const _InventoryReviewState({required this.phase, required  List<InventoryCountLine> lines, this.submissionFailureKind, this.submissionNavigationIntent}): _lines = lines;
  

@override final  InventoryPhase phase;
 final  List<InventoryCountLine> _lines;
@override List<InventoryCountLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  InventorySubmissionFailureKind? submissionFailureKind;
@override final  NavigationIntent? submissionNavigationIntent;

/// Create a copy of InventoryReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryReviewStateCopyWith<_InventoryReviewState> get copyWith => __$InventoryReviewStateCopyWithImpl<_InventoryReviewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryReviewState&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.submissionFailureKind, submissionFailureKind) || other.submissionFailureKind == submissionFailureKind)&&(identical(other.submissionNavigationIntent, submissionNavigationIntent) || other.submissionNavigationIntent == submissionNavigationIntent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(_lines),submissionFailureKind,submissionNavigationIntent);
}

@override
String toString() {
    return 'InventoryReviewState(phase: $phase, lines: $lines, submissionFailureKind: $submissionFailureKind, submissionNavigationIntent: $submissionNavigationIntent)';
}


}

/// @nodoc
abstract mixin class _$InventoryReviewStateCopyWith<$Res> implements $InventoryReviewStateCopyWith<$Res> {
  factory _$InventoryReviewStateCopyWith(_InventoryReviewState value, $Res Function(_InventoryReviewState) _then) = __$InventoryReviewStateCopyWithImpl;
@override @useResult
$Res call({
 InventoryPhase phase, List<InventoryCountLine> lines, InventorySubmissionFailureKind? submissionFailureKind, NavigationIntent? submissionNavigationIntent
});




}
/// @nodoc
class __$InventoryReviewStateCopyWithImpl<$Res>
    implements _$InventoryReviewStateCopyWith<$Res> {
  __$InventoryReviewStateCopyWithImpl(this._self, this._then);

  final _InventoryReviewState _self;
  final $Res Function(_InventoryReviewState) _then;

/// Create a copy of InventoryReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? lines = null,Object? submissionFailureKind = freezed,Object? submissionNavigationIntent = freezed,}) {
  return _then(_InventoryReviewState(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,submissionFailureKind: freezed == submissionFailureKind ? _self.submissionFailureKind : submissionFailureKind // ignore: cast_nullable_to_non_nullable
as InventorySubmissionFailureKind?,submissionNavigationIntent: freezed == submissionNavigationIntent ? _self.submissionNavigationIntent : submissionNavigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}


}

// dart format on
