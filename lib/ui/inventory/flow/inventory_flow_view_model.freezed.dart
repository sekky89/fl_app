// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_flow_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InventoryQuantityFieldState {

 String get productId; String get rawValue; int? get value; InventoryQuantityErrorCode? get errorCode; bool get isDirty;
/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryQuantityFieldStateCopyWith<InventoryQuantityFieldState> get copyWith => _$InventoryQuantityFieldStateCopyWithImpl<InventoryQuantityFieldState>(this as InventoryQuantityFieldState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryQuantityFieldState&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.rawValue, rawValue) || other.rawValue == rawValue)&&(identical(other.value, value) || other.value == value)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty));
}


@override
int get hashCode => Object.hash(runtimeType,productId,rawValue,value,errorCode,isDirty);

@override
String toString() {
  return 'InventoryQuantityFieldState(productId: $productId, rawValue: $rawValue, value: $value, errorCode: $errorCode, isDirty: $isDirty)';
}


}

/// @nodoc
abstract mixin class $InventoryQuantityFieldStateCopyWith<$Res>  {
  factory $InventoryQuantityFieldStateCopyWith(InventoryQuantityFieldState value, $Res Function(InventoryQuantityFieldState) _then) = _$InventoryQuantityFieldStateCopyWithImpl;
@useResult
$Res call({
 String productId, String rawValue, int? value, InventoryQuantityErrorCode? errorCode, bool isDirty
});




}
/// @nodoc
class _$InventoryQuantityFieldStateCopyWithImpl<$Res>
    implements $InventoryQuantityFieldStateCopyWith<$Res> {
  _$InventoryQuantityFieldStateCopyWithImpl(this._self, this._then);

  final InventoryQuantityFieldState _self;
  final $Res Function(InventoryQuantityFieldState) _then;

/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? productId = null,Object? rawValue = null,Object? value = freezed,Object? errorCode = freezed,Object? isDirty = null,}) {
  return _then(InventoryQuantityFieldState(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,rawValue: null == rawValue ? _self.rawValue : rawValue // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as InventoryQuantityErrorCode?,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [InventoryQuantityFieldState].
extension InventoryQuantityFieldStatePatterns on InventoryQuantityFieldState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryQuantityFieldState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryQuantityFieldState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryQuantityFieldState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryQuantityFieldState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String productId,  String rawValue,  int? value,  InventoryQuantityErrorCode? errorCode,  bool isDirty)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
return $default(_that.productId,_that.rawValue,_that.value,_that.errorCode,_that.isDirty);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String productId,  String rawValue,  int? value,  InventoryQuantityErrorCode? errorCode,  bool isDirty)  $default,) {final _that = this;
switch (_that) {
case _InventoryQuantityFieldState():
return $default(_that.productId,_that.rawValue,_that.value,_that.errorCode,_that.isDirty);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String productId,  String rawValue,  int? value,  InventoryQuantityErrorCode? errorCode,  bool isDirty)?  $default,) {final _that = this;
switch (_that) {
case _InventoryQuantityFieldState() when $default != null:
return $default(_that.productId,_that.rawValue,_that.value,_that.errorCode,_that.isDirty);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryQuantityFieldState implements InventoryQuantityFieldState {
  const _InventoryQuantityFieldState({required this.productId, required this.rawValue, required this.value, required this.errorCode, required this.isDirty});
  

@override final  String productId;
@override final  String rawValue;
@override final  int? value;
@override final  InventoryQuantityErrorCode? errorCode;
@override final  bool isDirty;

/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryQuantityFieldStateCopyWith<_InventoryQuantityFieldState> get copyWith => __$InventoryQuantityFieldStateCopyWithImpl<_InventoryQuantityFieldState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryQuantityFieldState&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.rawValue, rawValue) || other.rawValue == rawValue)&&(identical(other.value, value) || other.value == value)&&(identical(other.errorCode, errorCode) || other.errorCode == errorCode)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty));
}


@override
int get hashCode => Object.hash(runtimeType,productId,rawValue,value,errorCode,isDirty);

@override
String toString() {
  return 'InventoryQuantityFieldState(productId: $productId, rawValue: $rawValue, value: $value, errorCode: $errorCode, isDirty: $isDirty)';
}


}

/// @nodoc
abstract mixin class _$InventoryQuantityFieldStateCopyWith<$Res> implements $InventoryQuantityFieldStateCopyWith<$Res> {
  factory _$InventoryQuantityFieldStateCopyWith(_InventoryQuantityFieldState value, $Res Function(_InventoryQuantityFieldState) _then) = __$InventoryQuantityFieldStateCopyWithImpl;
@override @useResult
$Res call({
 String productId, String rawValue, int? value, InventoryQuantityErrorCode? errorCode, bool isDirty
});




}
/// @nodoc
class __$InventoryQuantityFieldStateCopyWithImpl<$Res>
    implements _$InventoryQuantityFieldStateCopyWith<$Res> {
  __$InventoryQuantityFieldStateCopyWithImpl(this._self, this._then);

  final _InventoryQuantityFieldState _self;
  final $Res Function(_InventoryQuantityFieldState) _then;

/// Create a copy of InventoryQuantityFieldState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? rawValue = null,Object? value = freezed,Object? errorCode = freezed,Object? isDirty = null,}) {
  return _then(_InventoryQuantityFieldState(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as String,rawValue: null == rawValue ? _self.rawValue : rawValue // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,errorCode: freezed == errorCode ? _self.errorCode : errorCode // ignore: cast_nullable_to_non_nullable
as InventoryQuantityErrorCode?,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$InventoryFlowState {

 FlowInstanceId get flowId; InventoryPhase get phase; List<InventoryShelf> get shelves; InventoryShelf? get selectedShelf; List<InventoryCountLine> get lines; Set<String> get appliedScanEventIds; List<InventoryValidationIssue> get validationIssues; List<InventorySubmissionFieldError> get submissionFieldErrors; Map<String, int?> get baselineQuantities; Map<String, String> get quantityInputValues; InventorySubmissionFailureKind? get submissionFailureKind; InventorySubmissionReceipt? get receipt; String? get queuedOperationId; NavigationIntent? get submissionNavigationIntent;
/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryFlowStateCopyWith<InventoryFlowState> get copyWith => _$InventoryFlowStateCopyWithImpl<InventoryFlowState>(this as InventoryFlowState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryFlowState&&(identical(other.flowId, flowId) || other.flowId == flowId)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.shelves, shelves)&&(identical(other.selectedShelf, selectedShelf) || other.selectedShelf == selectedShelf)&&const DeepCollectionEquality().equals(other.lines, lines)&&const DeepCollectionEquality().equals(other.appliedScanEventIds, appliedScanEventIds)&&const DeepCollectionEquality().equals(other.validationIssues, validationIssues)&&const DeepCollectionEquality().equals(other.submissionFieldErrors, submissionFieldErrors)&&const DeepCollectionEquality().equals(other.baselineQuantities, baselineQuantities)&&const DeepCollectionEquality().equals(other.quantityInputValues, quantityInputValues)&&(identical(other.submissionFailureKind, submissionFailureKind) || other.submissionFailureKind == submissionFailureKind)&&(identical(other.receipt, receipt) || other.receipt == receipt)&&(identical(other.queuedOperationId, queuedOperationId) || other.queuedOperationId == queuedOperationId)&&(identical(other.submissionNavigationIntent, submissionNavigationIntent) || other.submissionNavigationIntent == submissionNavigationIntent));
}


@override
int get hashCode => Object.hash(runtimeType,flowId,phase,const DeepCollectionEquality().hash(shelves),selectedShelf,const DeepCollectionEquality().hash(lines),const DeepCollectionEquality().hash(appliedScanEventIds),const DeepCollectionEquality().hash(validationIssues),const DeepCollectionEquality().hash(submissionFieldErrors),const DeepCollectionEquality().hash(baselineQuantities),const DeepCollectionEquality().hash(quantityInputValues),submissionFailureKind,receipt,queuedOperationId,submissionNavigationIntent);

@override
String toString() {
  return 'InventoryFlowState(flowId: $flowId, phase: $phase, shelves: $shelves, selectedShelf: $selectedShelf, lines: $lines, appliedScanEventIds: $appliedScanEventIds, validationIssues: $validationIssues, submissionFieldErrors: $submissionFieldErrors, baselineQuantities: $baselineQuantities, quantityInputValues: $quantityInputValues, submissionFailureKind: $submissionFailureKind, receipt: $receipt, queuedOperationId: $queuedOperationId, submissionNavigationIntent: $submissionNavigationIntent)';
}


}

/// @nodoc
abstract mixin class $InventoryFlowStateCopyWith<$Res>  {
  factory $InventoryFlowStateCopyWith(InventoryFlowState value, $Res Function(InventoryFlowState) _then) = _$InventoryFlowStateCopyWithImpl;
@useResult
$Res call({
 FlowInstanceId flowId, InventoryPhase phase, List<InventoryShelf> shelves, InventoryShelf? selectedShelf, List<InventoryCountLine> lines, Set<String> appliedScanEventIds, List<InventoryValidationIssue> validationIssues, List<InventorySubmissionFieldError> submissionFieldErrors, Map<String, int?> baselineQuantities, Map<String, String> quantityInputValues, InventorySubmissionFailureKind? submissionFailureKind, InventorySubmissionReceipt? receipt, String? queuedOperationId, NavigationIntent? submissionNavigationIntent
});


$InventoryShelfCopyWith<$Res>? get selectedShelf;$InventorySubmissionReceiptCopyWith<$Res>? get receipt;

}
/// @nodoc
class _$InventoryFlowStateCopyWithImpl<$Res>
    implements $InventoryFlowStateCopyWith<$Res> {
  _$InventoryFlowStateCopyWithImpl(this._self, this._then);

  final InventoryFlowState _self;
  final $Res Function(InventoryFlowState) _then;

/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flowId = null,Object? phase = null,Object? shelves = null,Object? selectedShelf = freezed,Object? lines = null,Object? appliedScanEventIds = null,Object? validationIssues = null,Object? submissionFieldErrors = null,Object? baselineQuantities = null,Object? quantityInputValues = null,Object? submissionFailureKind = freezed,Object? receipt = freezed,Object? queuedOperationId = freezed,Object? submissionNavigationIntent = freezed,}) {
  return _then(InventoryFlowState(
flowId: null == flowId ? _self.flowId : flowId // ignore: cast_nullable_to_non_nullable
as FlowInstanceId,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,shelves: null == shelves ? _self.shelves : shelves // ignore: cast_nullable_to_non_nullable
as List<InventoryShelf>,selectedShelf: freezed == selectedShelf ? _self.selectedShelf : selectedShelf // ignore: cast_nullable_to_non_nullable
as InventoryShelf?,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,appliedScanEventIds: null == appliedScanEventIds ? _self.appliedScanEventIds : appliedScanEventIds // ignore: cast_nullable_to_non_nullable
as Set<String>,validationIssues: null == validationIssues ? _self.validationIssues : validationIssues // ignore: cast_nullable_to_non_nullable
as List<InventoryValidationIssue>,submissionFieldErrors: null == submissionFieldErrors ? _self.submissionFieldErrors : submissionFieldErrors // ignore: cast_nullable_to_non_nullable
as List<InventorySubmissionFieldError>,baselineQuantities: null == baselineQuantities ? _self.baselineQuantities : baselineQuantities // ignore: cast_nullable_to_non_nullable
as Map<String, int?>,quantityInputValues: null == quantityInputValues ? _self.quantityInputValues : quantityInputValues // ignore: cast_nullable_to_non_nullable
as Map<String, String>,submissionFailureKind: freezed == submissionFailureKind ? _self.submissionFailureKind : submissionFailureKind // ignore: cast_nullable_to_non_nullable
as InventorySubmissionFailureKind?,receipt: freezed == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as InventorySubmissionReceipt?,queuedOperationId: freezed == queuedOperationId ? _self.queuedOperationId : queuedOperationId // ignore: cast_nullable_to_non_nullable
as String?,submissionNavigationIntent: freezed == submissionNavigationIntent ? _self.submissionNavigationIntent : submissionNavigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}
/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryShelfCopyWith<$Res>? get selectedShelf {
    if (_self.selectedShelf == null) {
    return null;
  }

  return $InventoryShelfCopyWith<$Res>(_self.selectedShelf!, (value) {
    return _then(_self.copyWith(selectedShelf: value));
  });
}/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySubmissionReceiptCopyWith<$Res>? get receipt {
    if (_self.receipt == null) {
    return null;
  }

  return $InventorySubmissionReceiptCopyWith<$Res>(_self.receipt!, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}


/// Adds pattern-matching-related methods to [InventoryFlowState].
extension InventoryFlowStatePatterns on InventoryFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryFlowState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FlowInstanceId flowId,  InventoryPhase phase,  List<InventoryShelf> shelves,  InventoryShelf? selectedShelf,  List<InventoryCountLine> lines,  Set<String> appliedScanEventIds,  List<InventoryValidationIssue> validationIssues,  List<InventorySubmissionFieldError> submissionFieldErrors,  Map<String, int?> baselineQuantities,  Map<String, String> quantityInputValues,  InventorySubmissionFailureKind? submissionFailureKind,  InventorySubmissionReceipt? receipt,  String? queuedOperationId,  NavigationIntent? submissionNavigationIntent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryFlowState() when $default != null:
return $default(_that.flowId,_that.phase,_that.shelves,_that.selectedShelf,_that.lines,_that.appliedScanEventIds,_that.validationIssues,_that.submissionFieldErrors,_that.baselineQuantities,_that.quantityInputValues,_that.submissionFailureKind,_that.receipt,_that.queuedOperationId,_that.submissionNavigationIntent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FlowInstanceId flowId,  InventoryPhase phase,  List<InventoryShelf> shelves,  InventoryShelf? selectedShelf,  List<InventoryCountLine> lines,  Set<String> appliedScanEventIds,  List<InventoryValidationIssue> validationIssues,  List<InventorySubmissionFieldError> submissionFieldErrors,  Map<String, int?> baselineQuantities,  Map<String, String> quantityInputValues,  InventorySubmissionFailureKind? submissionFailureKind,  InventorySubmissionReceipt? receipt,  String? queuedOperationId,  NavigationIntent? submissionNavigationIntent)  $default,) {final _that = this;
switch (_that) {
case _InventoryFlowState():
return $default(_that.flowId,_that.phase,_that.shelves,_that.selectedShelf,_that.lines,_that.appliedScanEventIds,_that.validationIssues,_that.submissionFieldErrors,_that.baselineQuantities,_that.quantityInputValues,_that.submissionFailureKind,_that.receipt,_that.queuedOperationId,_that.submissionNavigationIntent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FlowInstanceId flowId,  InventoryPhase phase,  List<InventoryShelf> shelves,  InventoryShelf? selectedShelf,  List<InventoryCountLine> lines,  Set<String> appliedScanEventIds,  List<InventoryValidationIssue> validationIssues,  List<InventorySubmissionFieldError> submissionFieldErrors,  Map<String, int?> baselineQuantities,  Map<String, String> quantityInputValues,  InventorySubmissionFailureKind? submissionFailureKind,  InventorySubmissionReceipt? receipt,  String? queuedOperationId,  NavigationIntent? submissionNavigationIntent)?  $default,) {final _that = this;
switch (_that) {
case _InventoryFlowState() when $default != null:
return $default(_that.flowId,_that.phase,_that.shelves,_that.selectedShelf,_that.lines,_that.appliedScanEventIds,_that.validationIssues,_that.submissionFieldErrors,_that.baselineQuantities,_that.quantityInputValues,_that.submissionFailureKind,_that.receipt,_that.queuedOperationId,_that.submissionNavigationIntent);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryFlowState extends InventoryFlowState {
  const _InventoryFlowState({required this.flowId, this.phase = InventoryPhase.initial,  List<InventoryShelf> shelves = const [], this.selectedShelf,  List<InventoryCountLine> lines = const [],  Set<String> appliedScanEventIds = const {},  List<InventoryValidationIssue> validationIssues = const [],  List<InventorySubmissionFieldError> submissionFieldErrors = const [],  Map<String, int?> baselineQuantities = const {},  Map<String, String> quantityInputValues = const {}, this.submissionFailureKind, this.receipt, this.queuedOperationId, this.submissionNavigationIntent}): _shelves = shelves,_lines = lines,_appliedScanEventIds = appliedScanEventIds,_validationIssues = validationIssues,_submissionFieldErrors = submissionFieldErrors,_baselineQuantities = baselineQuantities,_quantityInputValues = quantityInputValues,super._();
  

@override final  FlowInstanceId flowId;
@override@JsonKey() final  InventoryPhase phase;
 final  List<InventoryShelf> _shelves;
@override@JsonKey() List<InventoryShelf> get shelves {
  if (_shelves is EqualUnmodifiableListView) return _shelves;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shelves);
}

@override final  InventoryShelf? selectedShelf;
 final  List<InventoryCountLine> _lines;
@override@JsonKey() List<InventoryCountLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

 final  Set<String> _appliedScanEventIds;
@override@JsonKey() Set<String> get appliedScanEventIds {
  if (_appliedScanEventIds is EqualUnmodifiableSetView) return _appliedScanEventIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_appliedScanEventIds);
}

 final  List<InventoryValidationIssue> _validationIssues;
@override@JsonKey() List<InventoryValidationIssue> get validationIssues {
  if (_validationIssues is EqualUnmodifiableListView) return _validationIssues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_validationIssues);
}

 final  List<InventorySubmissionFieldError> _submissionFieldErrors;
@override@JsonKey() List<InventorySubmissionFieldError> get submissionFieldErrors {
  if (_submissionFieldErrors is EqualUnmodifiableListView) return _submissionFieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_submissionFieldErrors);
}

 final  Map<String, int?> _baselineQuantities;
@override@JsonKey() Map<String, int?> get baselineQuantities {
  if (_baselineQuantities is EqualUnmodifiableMapView) return _baselineQuantities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_baselineQuantities);
}

 final  Map<String, String> _quantityInputValues;
@override@JsonKey() Map<String, String> get quantityInputValues {
  if (_quantityInputValues is EqualUnmodifiableMapView) return _quantityInputValues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_quantityInputValues);
}

@override final  InventorySubmissionFailureKind? submissionFailureKind;
@override final  InventorySubmissionReceipt? receipt;
@override final  String? queuedOperationId;
@override final  NavigationIntent? submissionNavigationIntent;

/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryFlowStateCopyWith<_InventoryFlowState> get copyWith => __$InventoryFlowStateCopyWithImpl<_InventoryFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryFlowState&&(identical(other.flowId, flowId) || other.flowId == flowId)&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._shelves, _shelves)&&(identical(other.selectedShelf, selectedShelf) || other.selectedShelf == selectedShelf)&&const DeepCollectionEquality().equals(other._lines, _lines)&&const DeepCollectionEquality().equals(other._appliedScanEventIds, _appliedScanEventIds)&&const DeepCollectionEquality().equals(other._validationIssues, _validationIssues)&&const DeepCollectionEquality().equals(other._submissionFieldErrors, _submissionFieldErrors)&&const DeepCollectionEquality().equals(other._baselineQuantities, _baselineQuantities)&&const DeepCollectionEquality().equals(other._quantityInputValues, _quantityInputValues)&&(identical(other.submissionFailureKind, submissionFailureKind) || other.submissionFailureKind == submissionFailureKind)&&(identical(other.receipt, receipt) || other.receipt == receipt)&&(identical(other.queuedOperationId, queuedOperationId) || other.queuedOperationId == queuedOperationId)&&(identical(other.submissionNavigationIntent, submissionNavigationIntent) || other.submissionNavigationIntent == submissionNavigationIntent));
}


@override
int get hashCode => Object.hash(runtimeType,flowId,phase,const DeepCollectionEquality().hash(_shelves),selectedShelf,const DeepCollectionEquality().hash(_lines),const DeepCollectionEquality().hash(_appliedScanEventIds),const DeepCollectionEquality().hash(_validationIssues),const DeepCollectionEquality().hash(_submissionFieldErrors),const DeepCollectionEquality().hash(_baselineQuantities),const DeepCollectionEquality().hash(_quantityInputValues),submissionFailureKind,receipt,queuedOperationId,submissionNavigationIntent);

@override
String toString() {
  return 'InventoryFlowState(flowId: $flowId, phase: $phase, shelves: $shelves, selectedShelf: $selectedShelf, lines: $lines, appliedScanEventIds: $appliedScanEventIds, validationIssues: $validationIssues, submissionFieldErrors: $submissionFieldErrors, baselineQuantities: $baselineQuantities, quantityInputValues: $quantityInputValues, submissionFailureKind: $submissionFailureKind, receipt: $receipt, queuedOperationId: $queuedOperationId, submissionNavigationIntent: $submissionNavigationIntent)';
}


}

/// @nodoc
abstract mixin class _$InventoryFlowStateCopyWith<$Res> implements $InventoryFlowStateCopyWith<$Res> {
  factory _$InventoryFlowStateCopyWith(_InventoryFlowState value, $Res Function(_InventoryFlowState) _then) = __$InventoryFlowStateCopyWithImpl;
@override @useResult
$Res call({
 FlowInstanceId flowId, InventoryPhase phase, List<InventoryShelf> shelves, InventoryShelf? selectedShelf, List<InventoryCountLine> lines, Set<String> appliedScanEventIds, List<InventoryValidationIssue> validationIssues, List<InventorySubmissionFieldError> submissionFieldErrors, Map<String, int?> baselineQuantities, Map<String, String> quantityInputValues, InventorySubmissionFailureKind? submissionFailureKind, InventorySubmissionReceipt? receipt, String? queuedOperationId, NavigationIntent? submissionNavigationIntent
});


@override $InventoryShelfCopyWith<$Res>? get selectedShelf;@override $InventorySubmissionReceiptCopyWith<$Res>? get receipt;

}
/// @nodoc
class __$InventoryFlowStateCopyWithImpl<$Res>
    implements _$InventoryFlowStateCopyWith<$Res> {
  __$InventoryFlowStateCopyWithImpl(this._self, this._then);

  final _InventoryFlowState _self;
  final $Res Function(_InventoryFlowState) _then;

/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flowId = null,Object? phase = null,Object? shelves = null,Object? selectedShelf = freezed,Object? lines = null,Object? appliedScanEventIds = null,Object? validationIssues = null,Object? submissionFieldErrors = null,Object? baselineQuantities = null,Object? quantityInputValues = null,Object? submissionFailureKind = freezed,Object? receipt = freezed,Object? queuedOperationId = freezed,Object? submissionNavigationIntent = freezed,}) {
  return _then(_InventoryFlowState(
flowId: null == flowId ? _self.flowId : flowId // ignore: cast_nullable_to_non_nullable
as FlowInstanceId,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as InventoryPhase,shelves: null == shelves ? _self._shelves : shelves // ignore: cast_nullable_to_non_nullable
as List<InventoryShelf>,selectedShelf: freezed == selectedShelf ? _self.selectedShelf : selectedShelf // ignore: cast_nullable_to_non_nullable
as InventoryShelf?,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InventoryCountLine>,appliedScanEventIds: null == appliedScanEventIds ? _self._appliedScanEventIds : appliedScanEventIds // ignore: cast_nullable_to_non_nullable
as Set<String>,validationIssues: null == validationIssues ? _self._validationIssues : validationIssues // ignore: cast_nullable_to_non_nullable
as List<InventoryValidationIssue>,submissionFieldErrors: null == submissionFieldErrors ? _self._submissionFieldErrors : submissionFieldErrors // ignore: cast_nullable_to_non_nullable
as List<InventorySubmissionFieldError>,baselineQuantities: null == baselineQuantities ? _self._baselineQuantities : baselineQuantities // ignore: cast_nullable_to_non_nullable
as Map<String, int?>,quantityInputValues: null == quantityInputValues ? _self._quantityInputValues : quantityInputValues // ignore: cast_nullable_to_non_nullable
as Map<String, String>,submissionFailureKind: freezed == submissionFailureKind ? _self.submissionFailureKind : submissionFailureKind // ignore: cast_nullable_to_non_nullable
as InventorySubmissionFailureKind?,receipt: freezed == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as InventorySubmissionReceipt?,queuedOperationId: freezed == queuedOperationId ? _self.queuedOperationId : queuedOperationId // ignore: cast_nullable_to_non_nullable
as String?,submissionNavigationIntent: freezed == submissionNavigationIntent ? _self.submissionNavigationIntent : submissionNavigationIntent // ignore: cast_nullable_to_non_nullable
as NavigationIntent?,
  ));
}

/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryShelfCopyWith<$Res>? get selectedShelf {
    if (_self.selectedShelf == null) {
    return null;
  }

  return $InventoryShelfCopyWith<$Res>(_self.selectedShelf!, (value) {
    return _then(_self.copyWith(selectedShelf: value));
  });
}/// Create a copy of InventoryFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventorySubmissionReceiptCopyWith<$Res>? get receipt {
    if (_self.receipt == null) {
    return null;
  }

  return $InventorySubmissionReceiptCopyWith<$Res>(_self.receipt!, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}

// dart format on
