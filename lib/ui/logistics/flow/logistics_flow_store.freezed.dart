// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_flow_store.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CsvColumnDraft {

 LogisticsCsvField get field; String get rawNumber;
/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvColumnDraftCopyWith<CsvColumnDraft> get copyWith => _$CsvColumnDraftCopyWithImpl<CsvColumnDraft>(this as CsvColumnDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvColumnDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvColumnDraft&&(identical(other.field, _this.field) || other.field == _this.field)&&(identical(other.rawNumber, _this.rawNumber) || other.rawNumber == _this.rawNumber));
}


@override
int get hashCode {
  final _this = this as CsvColumnDraft;
  return Object.hash(runtimeType,_this.field,_this.rawNumber);
}

@override
String toString() {
  final _this = this as CsvColumnDraft;
  return 'CsvColumnDraft(field: ${_this.field}, rawNumber: ${_this.rawNumber})';
}


}

/// @nodoc
abstract mixin class $CsvColumnDraftCopyWith<$Res>  {
  factory $CsvColumnDraftCopyWith(CsvColumnDraft value, $Res Function(CsvColumnDraft) _then) = _$CsvColumnDraftCopyWithImpl;
@useResult
$Res call({
 LogisticsCsvField field, String rawNumber
});




}
/// @nodoc
class _$CsvColumnDraftCopyWithImpl<$Res>
    implements $CsvColumnDraftCopyWith<$Res> {
  _$CsvColumnDraftCopyWithImpl(this._self, this._then);

  final CsvColumnDraft _self;
  final $Res Function(CsvColumnDraft) _then;

/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? field = null,Object? rawNumber = null,}) {
  return _then(CsvColumnDraft(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as LogisticsCsvField,rawNumber: null == rawNumber ? _self.rawNumber : rawNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvColumnDraft].
extension CsvColumnDraftPatterns on CsvColumnDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvColumnDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvColumnDraft value)  $default,){
final _that = this;
switch (_that) {
case _CsvColumnDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvColumnDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsCsvField field,  String rawNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
return $default(_that.field,_that.rawNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsCsvField field,  String rawNumber)  $default,) {final _that = this;
switch (_that) {
case _CsvColumnDraft():
return $default(_that.field,_that.rawNumber);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsCsvField field,  String rawNumber)?  $default,) {final _that = this;
switch (_that) {
case _CsvColumnDraft() when $default != null:
return $default(_that.field,_that.rawNumber);case _:
  return null;

}
}

}

/// @nodoc


class _CsvColumnDraft implements CsvColumnDraft {
  const _CsvColumnDraft({required this.field, required this.rawNumber});


@override final  LogisticsCsvField field;
@override final  String rawNumber;

/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvColumnDraftCopyWith<_CsvColumnDraft> get copyWith => __$CsvColumnDraftCopyWithImpl<_CsvColumnDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvColumnDraft&&(identical(other.field, field) || other.field == field)&&(identical(other.rawNumber, rawNumber) || other.rawNumber == rawNumber));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field,rawNumber);
}

@override
String toString() {
    return 'CsvColumnDraft(field: $field, rawNumber: $rawNumber)';
}


}

/// @nodoc
abstract mixin class _$CsvColumnDraftCopyWith<$Res> implements $CsvColumnDraftCopyWith<$Res> {
  factory _$CsvColumnDraftCopyWith(_CsvColumnDraft value, $Res Function(_CsvColumnDraft) _then) = __$CsvColumnDraftCopyWithImpl;
@override @useResult
$Res call({
 LogisticsCsvField field, String rawNumber
});




}
/// @nodoc
class __$CsvColumnDraftCopyWithImpl<$Res>
    implements _$CsvColumnDraftCopyWith<$Res> {
  __$CsvColumnDraftCopyWithImpl(this._self, this._then);

  final _CsvColumnDraft _self;
  final $Res Function(_CsvColumnDraft) _then;

/// Create a copy of CsvColumnDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? field = null,Object? rawNumber = null,}) {
  return _then(_CsvColumnDraft(
field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as LogisticsCsvField,rawNumber: null == rawNumber ? _self.rawNumber : rawNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CsvTypeDraft {

 String get voucherType; List<CsvColumnDraft> get columns;
/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsvTypeDraftCopyWith<CsvTypeDraft> get copyWith => _$CsvTypeDraftCopyWithImpl<CsvTypeDraft>(this as CsvTypeDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsvTypeDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsvTypeDraft&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&const DeepCollectionEquality().equals(other.columns, _this.columns));
}


@override
int get hashCode {
  final _this = this as CsvTypeDraft;
  return Object.hash(runtimeType,_this.voucherType,const DeepCollectionEquality().hash(_this.columns));
}

@override
String toString() {
  final _this = this as CsvTypeDraft;
  return 'CsvTypeDraft(voucherType: ${_this.voucherType}, columns: ${_this.columns})';
}


}

/// @nodoc
abstract mixin class $CsvTypeDraftCopyWith<$Res>  {
  factory $CsvTypeDraftCopyWith(CsvTypeDraft value, $Res Function(CsvTypeDraft) _then) = _$CsvTypeDraftCopyWithImpl;
@useResult
$Res call({
 String voucherType, List<CsvColumnDraft> columns
});




}
/// @nodoc
class _$CsvTypeDraftCopyWithImpl<$Res>
    implements $CsvTypeDraftCopyWith<$Res> {
  _$CsvTypeDraftCopyWithImpl(this._self, this._then);

  final CsvTypeDraft _self;
  final $Res Function(CsvTypeDraft) _then;

/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(CsvTypeDraft(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self.columns : columns // ignore: cast_nullable_to_non_nullable
as List<CsvColumnDraft>,
  ));
}

}


/// Adds pattern-matching-related methods to [CsvTypeDraft].
extension CsvTypeDraftPatterns on CsvTypeDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsvTypeDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsvTypeDraft value)  $default,){
final _that = this;
switch (_that) {
case _CsvTypeDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsvTypeDraft value)?  $default,){
final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String voucherType,  List<CsvColumnDraft> columns)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
return $default(_that.voucherType,_that.columns);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String voucherType,  List<CsvColumnDraft> columns)  $default,) {final _that = this;
switch (_that) {
case _CsvTypeDraft():
return $default(_that.voucherType,_that.columns);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String voucherType,  List<CsvColumnDraft> columns)?  $default,) {final _that = this;
switch (_that) {
case _CsvTypeDraft() when $default != null:
return $default(_that.voucherType,_that.columns);case _:
  return null;

}
}

}

/// @nodoc


class _CsvTypeDraft implements CsvTypeDraft {
  const _CsvTypeDraft({required this.voucherType, required  List<CsvColumnDraft> columns}): _columns = columns;


@override final  String voucherType;
 final  List<CsvColumnDraft> _columns;
@override List<CsvColumnDraft> get columns {
  if (_columns is EqualUnmodifiableListView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_columns);
}


/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsvTypeDraftCopyWith<_CsvTypeDraft> get copyWith => __$CsvTypeDraftCopyWithImpl<_CsvTypeDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsvTypeDraft&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&const DeepCollectionEquality().equals(other.columns, _columns));
}


@override
int get hashCode {
    return Object.hash(runtimeType,voucherType,const DeepCollectionEquality().hash(_columns));
}

@override
String toString() {
    return 'CsvTypeDraft(voucherType: $voucherType, columns: $columns)';
}


}

/// @nodoc
abstract mixin class _$CsvTypeDraftCopyWith<$Res> implements $CsvTypeDraftCopyWith<$Res> {
  factory _$CsvTypeDraftCopyWith(_CsvTypeDraft value, $Res Function(_CsvTypeDraft) _then) = __$CsvTypeDraftCopyWithImpl;
@override @useResult
$Res call({
 String voucherType, List<CsvColumnDraft> columns
});




}
/// @nodoc
class __$CsvTypeDraftCopyWithImpl<$Res>
    implements _$CsvTypeDraftCopyWith<$Res> {
  __$CsvTypeDraftCopyWithImpl(this._self, this._then);

  final _CsvTypeDraft _self;
  final $Res Function(_CsvTypeDraft) _then;

/// Create a copy of CsvTypeDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? voucherType = null,Object? columns = null,}) {
  return _then(_CsvTypeDraft(
voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as List<CsvColumnDraft>,
  ));
}


}

/// @nodoc
mixin _$LogisticsFlowState {

 LogisticsWorkflow? get workflow; LogisticsMasters? get masters; bool get busy; String? get error; String? get notice; int? get partnerId; int? get officeId; int? get destinationId; int? get ownerOrgId; int? get lotId; int? get stockStatusId; int? get sourceLocationId; int? get destinationLocationId; List<LogisticsCandidate> get candidates; LogisticsCandidate? get candidate; LogisticsWorkOrder? get order; List<LogisticsWorkOrder> get upstreamOrders; int? get upstreamOrderId; int? get workReservationId; List<LogisticsStock> get stocks; List<LogisticsReservation> get reservations; List<LogisticsCount> get counts; int? get selectedStockId; int? get selectedCountId; String get quantity; String get containerCode; bool get containerSorting; String get copies; List<LogisticsCsvSetting> get settings; LogisticsCsvSetting? get setting; String get settingCode; String get settingName; String get skipRecords; List<CsvTypeDraft> get mappingDrafts; String get voucherType; String get fileName; String get csvText; LogisticsCsvFile? get csvFile; LogisticsCsvEncoding get csvEncoding; LogisticsImportJob? get importJob; int? get selectedReservationId;
/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsFlowStateCopyWith<LogisticsFlowState> get copyWith => _$LogisticsFlowStateCopyWithImpl<LogisticsFlowState>(this as LogisticsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsFlowState&&(identical(other.workflow, _this.workflow) || other.workflow == _this.workflow)&&(identical(other.masters, _this.masters) || other.masters == _this.masters)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.partnerId, _this.partnerId) || other.partnerId == _this.partnerId)&&(identical(other.officeId, _this.officeId) || other.officeId == _this.officeId)&&(identical(other.destinationId, _this.destinationId) || other.destinationId == _this.destinationId)&&(identical(other.ownerOrgId, _this.ownerOrgId) || other.ownerOrgId == _this.ownerOrgId)&&(identical(other.lotId, _this.lotId) || other.lotId == _this.lotId)&&(identical(other.stockStatusId, _this.stockStatusId) || other.stockStatusId == _this.stockStatusId)&&(identical(other.sourceLocationId, _this.sourceLocationId) || other.sourceLocationId == _this.sourceLocationId)&&(identical(other.destinationLocationId, _this.destinationLocationId) || other.destinationLocationId == _this.destinationLocationId)&&const DeepCollectionEquality().equals(other.candidates, _this.candidates)&&(identical(other.candidate, _this.candidate) || other.candidate == _this.candidate)&&(identical(other.order, _this.order) || other.order == _this.order)&&const DeepCollectionEquality().equals(other.upstreamOrders, _this.upstreamOrders)&&(identical(other.upstreamOrderId, _this.upstreamOrderId) || other.upstreamOrderId == _this.upstreamOrderId)&&(identical(other.workReservationId, _this.workReservationId) || other.workReservationId == _this.workReservationId)&&const DeepCollectionEquality().equals(other.stocks, _this.stocks)&&const DeepCollectionEquality().equals(other.reservations, _this.reservations)&&const DeepCollectionEquality().equals(other.counts, _this.counts)&&(identical(other.selectedStockId, _this.selectedStockId) || other.selectedStockId == _this.selectedStockId)&&(identical(other.selectedCountId, _this.selectedCountId) || other.selectedCountId == _this.selectedCountId)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.containerCode, _this.containerCode) || other.containerCode == _this.containerCode)&&(identical(other.containerSorting, _this.containerSorting) || other.containerSorting == _this.containerSorting)&&(identical(other.copies, _this.copies) || other.copies == _this.copies)&&const DeepCollectionEquality().equals(other.settings, _this.settings)&&(identical(other.setting, _this.setting) || other.setting == _this.setting)&&(identical(other.settingCode, _this.settingCode) || other.settingCode == _this.settingCode)&&(identical(other.settingName, _this.settingName) || other.settingName == _this.settingName)&&(identical(other.skipRecords, _this.skipRecords) || other.skipRecords == _this.skipRecords)&&const DeepCollectionEquality().equals(other.mappingDrafts, _this.mappingDrafts)&&(identical(other.voucherType, _this.voucherType) || other.voucherType == _this.voucherType)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.csvText, _this.csvText) || other.csvText == _this.csvText)&&(identical(other.csvFile, _this.csvFile) || other.csvFile == _this.csvFile)&&(identical(other.csvEncoding, _this.csvEncoding) || other.csvEncoding == _this.csvEncoding)&&(identical(other.importJob, _this.importJob) || other.importJob == _this.importJob)&&(identical(other.selectedReservationId, _this.selectedReservationId) || other.selectedReservationId == _this.selectedReservationId));
}


@override
int get hashCode {
  final _this = this as LogisticsFlowState;
  return Object.hashAll([runtimeType,_this.workflow,_this.masters,_this.busy,_this.error,_this.notice,_this.partnerId,_this.officeId,_this.destinationId,_this.ownerOrgId,_this.lotId,_this.stockStatusId,_this.sourceLocationId,_this.destinationLocationId,const DeepCollectionEquality().hash(_this.candidates),_this.candidate,_this.order,const DeepCollectionEquality().hash(_this.upstreamOrders),_this.upstreamOrderId,_this.workReservationId,const DeepCollectionEquality().hash(_this.stocks),const DeepCollectionEquality().hash(_this.reservations),const DeepCollectionEquality().hash(_this.counts),_this.selectedStockId,_this.selectedCountId,_this.quantity,_this.containerCode,_this.containerSorting,_this.copies,const DeepCollectionEquality().hash(_this.settings),_this.setting,_this.settingCode,_this.settingName,_this.skipRecords,const DeepCollectionEquality().hash(_this.mappingDrafts),_this.voucherType,_this.fileName,_this.csvText,_this.csvFile,_this.csvEncoding,_this.importJob,_this.selectedReservationId]);
}

@override
String toString() {
  final _this = this as LogisticsFlowState;
  return 'LogisticsFlowState(workflow: ${_this.workflow}, masters: ${_this.masters}, busy: ${_this.busy}, error: ${_this.error}, notice: ${_this.notice}, partnerId: ${_this.partnerId}, officeId: ${_this.officeId}, destinationId: ${_this.destinationId}, ownerOrgId: ${_this.ownerOrgId}, lotId: ${_this.lotId}, stockStatusId: ${_this.stockStatusId}, sourceLocationId: ${_this.sourceLocationId}, destinationLocationId: ${_this.destinationLocationId}, candidates: ${_this.candidates}, candidate: ${_this.candidate}, order: ${_this.order}, upstreamOrders: ${_this.upstreamOrders}, upstreamOrderId: ${_this.upstreamOrderId}, workReservationId: ${_this.workReservationId}, stocks: ${_this.stocks}, reservations: ${_this.reservations}, counts: ${_this.counts}, selectedStockId: ${_this.selectedStockId}, selectedCountId: ${_this.selectedCountId}, quantity: ${_this.quantity}, containerCode: ${_this.containerCode}, containerSorting: ${_this.containerSorting}, copies: ${_this.copies}, settings: ${_this.settings}, setting: ${_this.setting}, settingCode: ${_this.settingCode}, settingName: ${_this.settingName}, skipRecords: ${_this.skipRecords}, mappingDrafts: ${_this.mappingDrafts}, voucherType: ${_this.voucherType}, fileName: ${_this.fileName}, csvText: ${_this.csvText}, csvFile: ${_this.csvFile}, csvEncoding: ${_this.csvEncoding}, importJob: ${_this.importJob}, selectedReservationId: ${_this.selectedReservationId})';
}


}

/// @nodoc
abstract mixin class $LogisticsFlowStateCopyWith<$Res>  {
  factory $LogisticsFlowStateCopyWith(LogisticsFlowState value, $Res Function(LogisticsFlowState) _then) = _$LogisticsFlowStateCopyWithImpl;
@useResult
$Res call({
 LogisticsWorkflow? workflow, LogisticsMasters? masters, bool busy, String? error, String? notice, int? partnerId, int? officeId, int? destinationId, int? ownerOrgId, int? lotId, int? stockStatusId, int? sourceLocationId, int? destinationLocationId, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, List<LogisticsWorkOrder> upstreamOrders, int? upstreamOrderId, int? workReservationId, List<LogisticsStock> stocks, List<LogisticsReservation> reservations, List<LogisticsCount> counts, int? selectedStockId, int? selectedCountId, String quantity, String containerCode, bool containerSorting, String copies, List<LogisticsCsvSetting> settings, LogisticsCsvSetting? setting, String settingCode, String settingName, String skipRecords, List<CsvTypeDraft> mappingDrafts, String voucherType, String fileName, String csvText, LogisticsCsvFile? csvFile, LogisticsCsvEncoding csvEncoding, LogisticsImportJob? importJob, int? selectedReservationId
});


$LogisticsMastersCopyWith<$Res>? get masters;$LogisticsCandidateCopyWith<$Res>? get candidate;$LogisticsWorkOrderCopyWith<$Res>? get order;$LogisticsCsvSettingCopyWith<$Res>? get setting;$LogisticsCsvFileCopyWith<$Res>? get csvFile;$LogisticsImportJobCopyWith<$Res>? get importJob;

}
/// @nodoc
class _$LogisticsFlowStateCopyWithImpl<$Res>
    implements $LogisticsFlowStateCopyWith<$Res> {
  _$LogisticsFlowStateCopyWithImpl(this._self, this._then);

  final LogisticsFlowState _self;
  final $Res Function(LogisticsFlowState) _then;

/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workflow = freezed,Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? partnerId = freezed,Object? officeId = freezed,Object? destinationId = freezed,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? upstreamOrders = null,Object? upstreamOrderId = freezed,Object? workReservationId = freezed,Object? stocks = null,Object? reservations = null,Object? counts = null,Object? selectedStockId = freezed,Object? selectedCountId = freezed,Object? quantity = null,Object? containerCode = null,Object? containerSorting = null,Object? copies = null,Object? settings = null,Object? setting = freezed,Object? settingCode = null,Object? settingName = null,Object? skipRecords = null,Object? mappingDrafts = null,Object? voucherType = null,Object? fileName = null,Object? csvText = null,Object? csvFile = freezed,Object? csvEncoding = null,Object? importJob = freezed,Object? selectedReservationId = freezed,}) {
  return _then(LogisticsFlowState(
workflow: freezed == workflow ? _self.workflow : workflow // ignore: cast_nullable_to_non_nullable
as LogisticsWorkflow?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as int?,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,candidates: null == candidates ? _self.candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,upstreamOrders: null == upstreamOrders ? _self.upstreamOrders : upstreamOrders // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkOrder>,upstreamOrderId: freezed == upstreamOrderId ? _self.upstreamOrderId : upstreamOrderId // ignore: cast_nullable_to_non_nullable
as int?,workReservationId: freezed == workReservationId ? _self.workReservationId : workReservationId // ignore: cast_nullable_to_non_nullable
as int?,stocks: null == stocks ? _self.stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self.reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as List<LogisticsCount>,selectedStockId: freezed == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int?,selectedCountId: freezed == selectedCountId ? _self.selectedCountId : selectedCountId // ignore: cast_nullable_to_non_nullable
as int?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,containerCode: null == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,copies: null == copies ? _self.copies : copies // ignore: cast_nullable_to_non_nullable
as String,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvSetting>,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,settingCode: null == settingCode ? _self.settingCode : settingCode // ignore: cast_nullable_to_non_nullable
as String,settingName: null == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as String,mappingDrafts: null == mappingDrafts ? _self.mappingDrafts : mappingDrafts // ignore: cast_nullable_to_non_nullable
as List<CsvTypeDraft>,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,csvText: null == csvText ? _self.csvText : csvText // ignore: cast_nullable_to_non_nullable
as String,csvFile: freezed == csvFile ? _self.csvFile : csvFile // ignore: cast_nullable_to_non_nullable
as LogisticsCsvFile?,csvEncoding: null == csvEncoding ? _self.csvEncoding : csvEncoding // ignore: cast_nullable_to_non_nullable
as LogisticsCsvEncoding,importJob: freezed == importJob ? _self.importJob : importJob // ignore: cast_nullable_to_non_nullable
as LogisticsImportJob?,selectedReservationId: freezed == selectedReservationId ? _self.selectedReservationId : selectedReservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of LogisticsFlowState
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
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCandidateCopyWith<$Res>? get candidate {
    if (_self.candidate == null) {
    return null;
  }

  return $LogisticsCandidateCopyWith<$Res>(_self.candidate!, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsWorkOrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $LogisticsWorkOrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvSettingCopyWith<$Res>? get setting {
    if (_self.setting == null) {
    return null;
  }

  return $LogisticsCsvSettingCopyWith<$Res>(_self.setting!, (value) {
    return _then(_self.copyWith(setting: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvFileCopyWith<$Res>? get csvFile {
    if (_self.csvFile == null) {
    return null;
  }

  return $LogisticsCsvFileCopyWith<$Res>(_self.csvFile!, (value) {
    return _then(_self.copyWith(csvFile: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsImportJobCopyWith<$Res>? get importJob {
    if (_self.importJob == null) {
    return null;
  }

  return $LogisticsImportJobCopyWith<$Res>(_self.importJob!, (value) {
    return _then(_self.copyWith(importJob: value));
  });
}
}


/// Adds pattern-matching-related methods to [LogisticsFlowState].
extension LogisticsFlowStatePatterns on LogisticsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogisticsWorkflow? workflow,  LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? partnerId,  int? officeId,  int? destinationId,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  List<LogisticsWorkOrder> upstreamOrders,  int? upstreamOrderId,  int? workReservationId,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  List<LogisticsCount> counts,  int? selectedStockId,  int? selectedCountId,  String quantity,  String containerCode,  bool containerSorting,  String copies,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  LogisticsImportJob? importJob,  int? selectedReservationId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsFlowState() when $default != null:
return $default(_that.workflow,_that.masters,_that.busy,_that.error,_that.notice,_that.partnerId,_that.officeId,_that.destinationId,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.candidates,_that.candidate,_that.order,_that.upstreamOrders,_that.upstreamOrderId,_that.workReservationId,_that.stocks,_that.reservations,_that.counts,_that.selectedStockId,_that.selectedCountId,_that.quantity,_that.containerCode,_that.containerSorting,_that.copies,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.importJob,_that.selectedReservationId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogisticsWorkflow? workflow,  LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? partnerId,  int? officeId,  int? destinationId,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  List<LogisticsWorkOrder> upstreamOrders,  int? upstreamOrderId,  int? workReservationId,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  List<LogisticsCount> counts,  int? selectedStockId,  int? selectedCountId,  String quantity,  String containerCode,  bool containerSorting,  String copies,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  LogisticsImportJob? importJob,  int? selectedReservationId)  $default,) {final _that = this;
switch (_that) {
case _LogisticsFlowState():
return $default(_that.workflow,_that.masters,_that.busy,_that.error,_that.notice,_that.partnerId,_that.officeId,_that.destinationId,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.candidates,_that.candidate,_that.order,_that.upstreamOrders,_that.upstreamOrderId,_that.workReservationId,_that.stocks,_that.reservations,_that.counts,_that.selectedStockId,_that.selectedCountId,_that.quantity,_that.containerCode,_that.containerSorting,_that.copies,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.importJob,_that.selectedReservationId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogisticsWorkflow? workflow,  LogisticsMasters? masters,  bool busy,  String? error,  String? notice,  int? partnerId,  int? officeId,  int? destinationId,  int? ownerOrgId,  int? lotId,  int? stockStatusId,  int? sourceLocationId,  int? destinationLocationId,  List<LogisticsCandidate> candidates,  LogisticsCandidate? candidate,  LogisticsWorkOrder? order,  List<LogisticsWorkOrder> upstreamOrders,  int? upstreamOrderId,  int? workReservationId,  List<LogisticsStock> stocks,  List<LogisticsReservation> reservations,  List<LogisticsCount> counts,  int? selectedStockId,  int? selectedCountId,  String quantity,  String containerCode,  bool containerSorting,  String copies,  List<LogisticsCsvSetting> settings,  LogisticsCsvSetting? setting,  String settingCode,  String settingName,  String skipRecords,  List<CsvTypeDraft> mappingDrafts,  String voucherType,  String fileName,  String csvText,  LogisticsCsvFile? csvFile,  LogisticsCsvEncoding csvEncoding,  LogisticsImportJob? importJob,  int? selectedReservationId)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsFlowState() when $default != null:
return $default(_that.workflow,_that.masters,_that.busy,_that.error,_that.notice,_that.partnerId,_that.officeId,_that.destinationId,_that.ownerOrgId,_that.lotId,_that.stockStatusId,_that.sourceLocationId,_that.destinationLocationId,_that.candidates,_that.candidate,_that.order,_that.upstreamOrders,_that.upstreamOrderId,_that.workReservationId,_that.stocks,_that.reservations,_that.counts,_that.selectedStockId,_that.selectedCountId,_that.quantity,_that.containerCode,_that.containerSorting,_that.copies,_that.settings,_that.setting,_that.settingCode,_that.settingName,_that.skipRecords,_that.mappingDrafts,_that.voucherType,_that.fileName,_that.csvText,_that.csvFile,_that.csvEncoding,_that.importJob,_that.selectedReservationId);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsFlowState extends LogisticsFlowState {
  const _LogisticsFlowState({this.workflow, this.masters, this.busy = false, this.error, this.notice, this.partnerId, this.officeId, this.destinationId, this.ownerOrgId, this.lotId, this.stockStatusId, this.sourceLocationId, this.destinationLocationId,  List<LogisticsCandidate> candidates = const [], this.candidate, this.order,  List<LogisticsWorkOrder> upstreamOrders = const [], this.upstreamOrderId, this.workReservationId,  List<LogisticsStock> stocks = const [],  List<LogisticsReservation> reservations = const [],  List<LogisticsCount> counts = const [], this.selectedStockId, this.selectedCountId, this.quantity = '', this.containerCode = '', this.containerSorting = false, this.copies = '1',  List<LogisticsCsvSetting> settings = const [], this.setting, this.settingCode = '', this.settingName = '', this.skipRecords = '0',  List<CsvTypeDraft> mappingDrafts = const [], this.voucherType = '', this.fileName = 'import.csv', this.csvText = '', this.csvFile, this.csvEncoding = LogisticsCsvEncoding.utf8, this.importJob, this.selectedReservationId}): _candidates = candidates,_upstreamOrders = upstreamOrders,_stocks = stocks,_reservations = reservations,_counts = counts,_settings = settings,_mappingDrafts = mappingDrafts,super._();


@override final  LogisticsWorkflow? workflow;
@override final  LogisticsMasters? masters;
@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  String? notice;
@override final  int? partnerId;
@override final  int? officeId;
@override final  int? destinationId;
@override final  int? ownerOrgId;
@override final  int? lotId;
@override final  int? stockStatusId;
@override final  int? sourceLocationId;
@override final  int? destinationLocationId;
 final  List<LogisticsCandidate> _candidates;
@override@JsonKey() List<LogisticsCandidate> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

@override final  LogisticsCandidate? candidate;
@override final  LogisticsWorkOrder? order;
 final  List<LogisticsWorkOrder> _upstreamOrders;
@override@JsonKey() List<LogisticsWorkOrder> get upstreamOrders {
  if (_upstreamOrders is EqualUnmodifiableListView) return _upstreamOrders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upstreamOrders);
}

@override final  int? upstreamOrderId;
@override final  int? workReservationId;
 final  List<LogisticsStock> _stocks;
@override@JsonKey() List<LogisticsStock> get stocks {
  if (_stocks is EqualUnmodifiableListView) return _stocks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stocks);
}

 final  List<LogisticsReservation> _reservations;
@override@JsonKey() List<LogisticsReservation> get reservations {
  if (_reservations is EqualUnmodifiableListView) return _reservations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reservations);
}

 final  List<LogisticsCount> _counts;
@override@JsonKey() List<LogisticsCount> get counts {
  if (_counts is EqualUnmodifiableListView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_counts);
}

@override final  int? selectedStockId;
@override final  int? selectedCountId;
@override@JsonKey() final  String quantity;
@override@JsonKey() final  String containerCode;
@override@JsonKey() final  bool containerSorting;
@override@JsonKey() final  String copies;
 final  List<LogisticsCsvSetting> _settings;
@override@JsonKey() List<LogisticsCsvSetting> get settings {
  if (_settings is EqualUnmodifiableListView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_settings);
}

@override final  LogisticsCsvSetting? setting;
@override@JsonKey() final  String settingCode;
@override@JsonKey() final  String settingName;
@override@JsonKey() final  String skipRecords;
 final  List<CsvTypeDraft> _mappingDrafts;
@override@JsonKey() List<CsvTypeDraft> get mappingDrafts {
  if (_mappingDrafts is EqualUnmodifiableListView) return _mappingDrafts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mappingDrafts);
}

@override@JsonKey() final  String voucherType;
@override@JsonKey() final  String fileName;
@override@JsonKey() final  String csvText;
@override final  LogisticsCsvFile? csvFile;
@override@JsonKey() final  LogisticsCsvEncoding csvEncoding;
@override final  LogisticsImportJob? importJob;
@override final  int? selectedReservationId;

/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsFlowStateCopyWith<_LogisticsFlowState> get copyWith => __$LogisticsFlowStateCopyWithImpl<_LogisticsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsFlowState&&(identical(other.workflow, workflow) || other.workflow == workflow)&&(identical(other.masters, masters) || other.masters == masters)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.partnerId, partnerId) || other.partnerId == partnerId)&&(identical(other.officeId, officeId) || other.officeId == officeId)&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&(identical(other.ownerOrgId, ownerOrgId) || other.ownerOrgId == ownerOrgId)&&(identical(other.lotId, lotId) || other.lotId == lotId)&&(identical(other.stockStatusId, stockStatusId) || other.stockStatusId == stockStatusId)&&(identical(other.sourceLocationId, sourceLocationId) || other.sourceLocationId == sourceLocationId)&&(identical(other.destinationLocationId, destinationLocationId) || other.destinationLocationId == destinationLocationId)&&const DeepCollectionEquality().equals(other.candidates, _candidates)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.order, order) || other.order == order)&&const DeepCollectionEquality().equals(other.upstreamOrders, _upstreamOrders)&&(identical(other.upstreamOrderId, upstreamOrderId) || other.upstreamOrderId == upstreamOrderId)&&(identical(other.workReservationId, workReservationId) || other.workReservationId == workReservationId)&&const DeepCollectionEquality().equals(other.stocks, _stocks)&&const DeepCollectionEquality().equals(other.reservations, _reservations)&&const DeepCollectionEquality().equals(other.counts, _counts)&&(identical(other.selectedStockId, selectedStockId) || other.selectedStockId == selectedStockId)&&(identical(other.selectedCountId, selectedCountId) || other.selectedCountId == selectedCountId)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.containerCode, containerCode) || other.containerCode == containerCode)&&(identical(other.containerSorting, containerSorting) || other.containerSorting == containerSorting)&&(identical(other.copies, copies) || other.copies == copies)&&const DeepCollectionEquality().equals(other.settings, _settings)&&(identical(other.setting, setting) || other.setting == setting)&&(identical(other.settingCode, settingCode) || other.settingCode == settingCode)&&(identical(other.settingName, settingName) || other.settingName == settingName)&&(identical(other.skipRecords, skipRecords) || other.skipRecords == skipRecords)&&const DeepCollectionEquality().equals(other.mappingDrafts, _mappingDrafts)&&(identical(other.voucherType, voucherType) || other.voucherType == voucherType)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.csvText, csvText) || other.csvText == csvText)&&(identical(other.csvFile, csvFile) || other.csvFile == csvFile)&&(identical(other.csvEncoding, csvEncoding) || other.csvEncoding == csvEncoding)&&(identical(other.importJob, importJob) || other.importJob == importJob)&&(identical(other.selectedReservationId, selectedReservationId) || other.selectedReservationId == selectedReservationId));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,workflow,masters,busy,error,notice,partnerId,officeId,destinationId,ownerOrgId,lotId,stockStatusId,sourceLocationId,destinationLocationId,const DeepCollectionEquality().hash(_candidates),candidate,order,const DeepCollectionEquality().hash(_upstreamOrders),upstreamOrderId,workReservationId,const DeepCollectionEquality().hash(_stocks),const DeepCollectionEquality().hash(_reservations),const DeepCollectionEquality().hash(_counts),selectedStockId,selectedCountId,quantity,containerCode,containerSorting,copies,const DeepCollectionEquality().hash(_settings),setting,settingCode,settingName,skipRecords,const DeepCollectionEquality().hash(_mappingDrafts),voucherType,fileName,csvText,csvFile,csvEncoding,importJob,selectedReservationId]);
}

@override
String toString() {
    return 'LogisticsFlowState(workflow: $workflow, masters: $masters, busy: $busy, error: $error, notice: $notice, partnerId: $partnerId, officeId: $officeId, destinationId: $destinationId, ownerOrgId: $ownerOrgId, lotId: $lotId, stockStatusId: $stockStatusId, sourceLocationId: $sourceLocationId, destinationLocationId: $destinationLocationId, candidates: $candidates, candidate: $candidate, order: $order, upstreamOrders: $upstreamOrders, upstreamOrderId: $upstreamOrderId, workReservationId: $workReservationId, stocks: $stocks, reservations: $reservations, counts: $counts, selectedStockId: $selectedStockId, selectedCountId: $selectedCountId, quantity: $quantity, containerCode: $containerCode, containerSorting: $containerSorting, copies: $copies, settings: $settings, setting: $setting, settingCode: $settingCode, settingName: $settingName, skipRecords: $skipRecords, mappingDrafts: $mappingDrafts, voucherType: $voucherType, fileName: $fileName, csvText: $csvText, csvFile: $csvFile, csvEncoding: $csvEncoding, importJob: $importJob, selectedReservationId: $selectedReservationId)';
}


}

/// @nodoc
abstract mixin class _$LogisticsFlowStateCopyWith<$Res> implements $LogisticsFlowStateCopyWith<$Res> {
  factory _$LogisticsFlowStateCopyWith(_LogisticsFlowState value, $Res Function(_LogisticsFlowState) _then) = __$LogisticsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 LogisticsWorkflow? workflow, LogisticsMasters? masters, bool busy, String? error, String? notice, int? partnerId, int? officeId, int? destinationId, int? ownerOrgId, int? lotId, int? stockStatusId, int? sourceLocationId, int? destinationLocationId, List<LogisticsCandidate> candidates, LogisticsCandidate? candidate, LogisticsWorkOrder? order, List<LogisticsWorkOrder> upstreamOrders, int? upstreamOrderId, int? workReservationId, List<LogisticsStock> stocks, List<LogisticsReservation> reservations, List<LogisticsCount> counts, int? selectedStockId, int? selectedCountId, String quantity, String containerCode, bool containerSorting, String copies, List<LogisticsCsvSetting> settings, LogisticsCsvSetting? setting, String settingCode, String settingName, String skipRecords, List<CsvTypeDraft> mappingDrafts, String voucherType, String fileName, String csvText, LogisticsCsvFile? csvFile, LogisticsCsvEncoding csvEncoding, LogisticsImportJob? importJob, int? selectedReservationId
});


@override $LogisticsMastersCopyWith<$Res>? get masters;@override $LogisticsCandidateCopyWith<$Res>? get candidate;@override $LogisticsWorkOrderCopyWith<$Res>? get order;@override $LogisticsCsvSettingCopyWith<$Res>? get setting;@override $LogisticsCsvFileCopyWith<$Res>? get csvFile;@override $LogisticsImportJobCopyWith<$Res>? get importJob;

}
/// @nodoc
class __$LogisticsFlowStateCopyWithImpl<$Res>
    implements _$LogisticsFlowStateCopyWith<$Res> {
  __$LogisticsFlowStateCopyWithImpl(this._self, this._then);

  final _LogisticsFlowState _self;
  final $Res Function(_LogisticsFlowState) _then;

/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workflow = freezed,Object? masters = freezed,Object? busy = null,Object? error = freezed,Object? notice = freezed,Object? partnerId = freezed,Object? officeId = freezed,Object? destinationId = freezed,Object? ownerOrgId = freezed,Object? lotId = freezed,Object? stockStatusId = freezed,Object? sourceLocationId = freezed,Object? destinationLocationId = freezed,Object? candidates = null,Object? candidate = freezed,Object? order = freezed,Object? upstreamOrders = null,Object? upstreamOrderId = freezed,Object? workReservationId = freezed,Object? stocks = null,Object? reservations = null,Object? counts = null,Object? selectedStockId = freezed,Object? selectedCountId = freezed,Object? quantity = null,Object? containerCode = null,Object? containerSorting = null,Object? copies = null,Object? settings = null,Object? setting = freezed,Object? settingCode = null,Object? settingName = null,Object? skipRecords = null,Object? mappingDrafts = null,Object? voucherType = null,Object? fileName = null,Object? csvText = null,Object? csvFile = freezed,Object? csvEncoding = null,Object? importJob = freezed,Object? selectedReservationId = freezed,}) {
  return _then(_LogisticsFlowState(
workflow: freezed == workflow ? _self.workflow : workflow // ignore: cast_nullable_to_non_nullable
as LogisticsWorkflow?,masters: freezed == masters ? _self.masters : masters // ignore: cast_nullable_to_non_nullable
as LogisticsMasters?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,partnerId: freezed == partnerId ? _self.partnerId : partnerId // ignore: cast_nullable_to_non_nullable
as int?,officeId: freezed == officeId ? _self.officeId : officeId // ignore: cast_nullable_to_non_nullable
as int?,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as int?,ownerOrgId: freezed == ownerOrgId ? _self.ownerOrgId : ownerOrgId // ignore: cast_nullable_to_non_nullable
as int?,lotId: freezed == lotId ? _self.lotId : lotId // ignore: cast_nullable_to_non_nullable
as int?,stockStatusId: freezed == stockStatusId ? _self.stockStatusId : stockStatusId // ignore: cast_nullable_to_non_nullable
as int?,sourceLocationId: freezed == sourceLocationId ? _self.sourceLocationId : sourceLocationId // ignore: cast_nullable_to_non_nullable
as int?,destinationLocationId: freezed == destinationLocationId ? _self.destinationLocationId : destinationLocationId // ignore: cast_nullable_to_non_nullable
as int?,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,candidate: freezed == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as LogisticsCandidate?,order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as LogisticsWorkOrder?,upstreamOrders: null == upstreamOrders ? _self._upstreamOrders : upstreamOrders // ignore: cast_nullable_to_non_nullable
as List<LogisticsWorkOrder>,upstreamOrderId: freezed == upstreamOrderId ? _self.upstreamOrderId : upstreamOrderId // ignore: cast_nullable_to_non_nullable
as int?,workReservationId: freezed == workReservationId ? _self.workReservationId : workReservationId // ignore: cast_nullable_to_non_nullable
as int?,stocks: null == stocks ? _self._stocks : stocks // ignore: cast_nullable_to_non_nullable
as List<LogisticsStock>,reservations: null == reservations ? _self._reservations : reservations // ignore: cast_nullable_to_non_nullable
as List<LogisticsReservation>,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as List<LogisticsCount>,selectedStockId: freezed == selectedStockId ? _self.selectedStockId : selectedStockId // ignore: cast_nullable_to_non_nullable
as int?,selectedCountId: freezed == selectedCountId ? _self.selectedCountId : selectedCountId // ignore: cast_nullable_to_non_nullable
as int?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as String,containerCode: null == containerCode ? _self.containerCode : containerCode // ignore: cast_nullable_to_non_nullable
as String,containerSorting: null == containerSorting ? _self.containerSorting : containerSorting // ignore: cast_nullable_to_non_nullable
as bool,copies: null == copies ? _self.copies : copies // ignore: cast_nullable_to_non_nullable
as String,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as List<LogisticsCsvSetting>,setting: freezed == setting ? _self.setting : setting // ignore: cast_nullable_to_non_nullable
as LogisticsCsvSetting?,settingCode: null == settingCode ? _self.settingCode : settingCode // ignore: cast_nullable_to_non_nullable
as String,settingName: null == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String,skipRecords: null == skipRecords ? _self.skipRecords : skipRecords // ignore: cast_nullable_to_non_nullable
as String,mappingDrafts: null == mappingDrafts ? _self._mappingDrafts : mappingDrafts // ignore: cast_nullable_to_non_nullable
as List<CsvTypeDraft>,voucherType: null == voucherType ? _self.voucherType : voucherType // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,csvText: null == csvText ? _self.csvText : csvText // ignore: cast_nullable_to_non_nullable
as String,csvFile: freezed == csvFile ? _self.csvFile : csvFile // ignore: cast_nullable_to_non_nullable
as LogisticsCsvFile?,csvEncoding: null == csvEncoding ? _self.csvEncoding : csvEncoding // ignore: cast_nullable_to_non_nullable
as LogisticsCsvEncoding,importJob: freezed == importJob ? _self.importJob : importJob // ignore: cast_nullable_to_non_nullable
as LogisticsImportJob?,selectedReservationId: freezed == selectedReservationId ? _self.selectedReservationId : selectedReservationId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of LogisticsFlowState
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
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCandidateCopyWith<$Res>? get candidate {
    if (_self.candidate == null) {
    return null;
  }

  return $LogisticsCandidateCopyWith<$Res>(_self.candidate!, (value) {
    return _then(_self.copyWith(candidate: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsWorkOrderCopyWith<$Res>? get order {
    if (_self.order == null) {
    return null;
  }

  return $LogisticsWorkOrderCopyWith<$Res>(_self.order!, (value) {
    return _then(_self.copyWith(order: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvSettingCopyWith<$Res>? get setting {
    if (_self.setting == null) {
    return null;
  }

  return $LogisticsCsvSettingCopyWith<$Res>(_self.setting!, (value) {
    return _then(_self.copyWith(setting: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsCsvFileCopyWith<$Res>? get csvFile {
    if (_self.csvFile == null) {
    return null;
  }

  return $LogisticsCsvFileCopyWith<$Res>(_self.csvFile!, (value) {
    return _then(_self.copyWith(csvFile: value));
  });
}/// Create a copy of LogisticsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogisticsImportJobCopyWith<$Res>? get importJob {
    if (_self.importJob == null) {
    return null;
  }

  return $LogisticsImportJobCopyWith<$Res>(_self.importJob!, (value) {
    return _then(_self.copyWith(importJob: value));
  });
}
}

// dart format on
