// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'release_telemetry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReleaseTelemetryRecord {

 AppLogEvent get event; ReleaseTelemetrySeverity get severity; ReleaseTelemetryReason get reason;
/// Create a copy of ReleaseTelemetryRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReleaseTelemetryRecordCopyWith<ReleaseTelemetryRecord> get copyWith => _$ReleaseTelemetryRecordCopyWithImpl<ReleaseTelemetryRecord>(this as ReleaseTelemetryRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReleaseTelemetryRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReleaseTelemetryRecord&&const DeepCollectionEquality().equals(other.context, _this.context)&&(identical(other.event, _this.event) || other.event == _this.event)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as ReleaseTelemetryRecord;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.context),_this.event,_this.severity,_this.reason);
}

@override
String toString() {
  final _this = this as ReleaseTelemetryRecord;
  return 'ReleaseTelemetryRecord(context: ${_this.context}, event: ${_this.event}, severity: ${_this.severity}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ReleaseTelemetryRecordCopyWith<$Res>  {
  factory $ReleaseTelemetryRecordCopyWith(ReleaseTelemetryRecord value, $Res Function(ReleaseTelemetryRecord) _then) = _$ReleaseTelemetryRecordCopyWithImpl;
@useResult
$Res call({
 AppLogEvent event, ReleaseTelemetrySeverity severity, ReleaseTelemetryReason reason, Map<ReleaseTelemetryContextKey, String> context
});




}
/// @nodoc
class _$ReleaseTelemetryRecordCopyWithImpl<$Res>
    implements $ReleaseTelemetryRecordCopyWith<$Res> {
  _$ReleaseTelemetryRecordCopyWithImpl(this._self, this._then);

  final ReleaseTelemetryRecord _self;
  final $Res Function(ReleaseTelemetryRecord) _then;

/// Create a copy of ReleaseTelemetryRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? event = null,Object? severity = null,Object? reason = null,Object? context = null,}) {
  return _then(ReleaseTelemetryRecord(
event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as AppLogEvent,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as ReleaseTelemetrySeverity,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ReleaseTelemetryReason,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as Map<ReleaseTelemetryContextKey, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReleaseTelemetryRecord].
extension ReleaseTelemetryRecordPatterns on ReleaseTelemetryRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReleaseTelemetryRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReleaseTelemetryRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReleaseTelemetryRecord value)  $default,){
final _that = this;
switch (_that) {
case _ReleaseTelemetryRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReleaseTelemetryRecord value)?  $default,){
final _that = this;
switch (_that) {
case _ReleaseTelemetryRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppLogEvent event,  ReleaseTelemetrySeverity severity,  ReleaseTelemetryReason reason,  Map<ReleaseTelemetryContextKey, String> context)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReleaseTelemetryRecord() when $default != null:
return $default(_that.event,_that.severity,_that.reason,_that.context);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppLogEvent event,  ReleaseTelemetrySeverity severity,  ReleaseTelemetryReason reason,  Map<ReleaseTelemetryContextKey, String> context)  $default,) {final _that = this;
switch (_that) {
case _ReleaseTelemetryRecord():
return $default(_that.event,_that.severity,_that.reason,_that.context);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppLogEvent event,  ReleaseTelemetrySeverity severity,  ReleaseTelemetryReason reason,  Map<ReleaseTelemetryContextKey, String> context)?  $default,) {final _that = this;
switch (_that) {
case _ReleaseTelemetryRecord() when $default != null:
return $default(_that.event,_that.severity,_that.reason,_that.context);case _:
  return null;

}
}

}

/// @nodoc


class _ReleaseTelemetryRecord extends ReleaseTelemetryRecord {
   _ReleaseTelemetryRecord({required this.event, required this.severity, required this.reason,  Map<ReleaseTelemetryContextKey, String> context = const {}}): super._(context: context);
  

@override final  AppLogEvent event;
@override final  ReleaseTelemetrySeverity severity;
@override final  ReleaseTelemetryReason reason;

/// Create a copy of ReleaseTelemetryRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReleaseTelemetryRecordCopyWith<_ReleaseTelemetryRecord> get copyWith => __$ReleaseTelemetryRecordCopyWithImpl<_ReleaseTelemetryRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReleaseTelemetryRecord&&(identical(other.event, event) || other.event == event)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.reason, reason) || other.reason == reason)&&const DeepCollectionEquality().equals(other.context, context));
}


@override
int get hashCode {
    return Object.hash(runtimeType,event,severity,reason,const DeepCollectionEquality().hash(context));
}

@override
String toString() {
    return 'ReleaseTelemetryRecord(event: $event, severity: $severity, reason: $reason, context: $context)';
}


}

/// @nodoc
abstract mixin class _$ReleaseTelemetryRecordCopyWith<$Res> implements $ReleaseTelemetryRecordCopyWith<$Res> {
  factory _$ReleaseTelemetryRecordCopyWith(_ReleaseTelemetryRecord value, $Res Function(_ReleaseTelemetryRecord) _then) = __$ReleaseTelemetryRecordCopyWithImpl;
@override @useResult
$Res call({
 AppLogEvent event, ReleaseTelemetrySeverity severity, ReleaseTelemetryReason reason, Map<ReleaseTelemetryContextKey, String> context
});




}
/// @nodoc
class __$ReleaseTelemetryRecordCopyWithImpl<$Res>
    implements _$ReleaseTelemetryRecordCopyWith<$Res> {
  __$ReleaseTelemetryRecordCopyWithImpl(this._self, this._then);

  final _ReleaseTelemetryRecord _self;
  final $Res Function(_ReleaseTelemetryRecord) _then;

/// Create a copy of ReleaseTelemetryRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? event = null,Object? severity = null,Object? reason = null,Object? context = null,}) {
  return _then(_ReleaseTelemetryRecord(
event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as AppLogEvent,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as ReleaseTelemetrySeverity,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as ReleaseTelemetryReason,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as Map<ReleaseTelemetryContextKey, String>,
  ));
}


}

// dart format on
