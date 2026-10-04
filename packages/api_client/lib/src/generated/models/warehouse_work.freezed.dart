// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'warehouse_work.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WarehouseWork {

 String get workId; WarehouseWorkType get type; WarehouseWorkStatus get status; List<WarehouseWorkLine> get lines;
/// Create a copy of WarehouseWork
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WarehouseWorkCopyWith<WarehouseWork> get copyWith => _$WarehouseWorkCopyWithImpl<WarehouseWork>(this as WarehouseWork, _$identity);

  /// Serializes this WarehouseWork to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WarehouseWork;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WarehouseWork&&(identical(other.workId, _this.workId) || other.workId == _this.workId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.lines, _this.lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WarehouseWork;
  return Object.hash(runtimeType,_this.workId,_this.type,_this.status,const DeepCollectionEquality().hash(_this.lines));
}

@override
String toString() {
  final _this = this as WarehouseWork;
  return 'WarehouseWork(workId: ${_this.workId}, type: ${_this.type}, status: ${_this.status}, lines: ${_this.lines})';
}


}

/// @nodoc
abstract mixin class $WarehouseWorkCopyWith<$Res>  {
  factory $WarehouseWorkCopyWith(WarehouseWork value, $Res Function(WarehouseWork) _then) = _$WarehouseWorkCopyWithImpl;
@useResult
$Res call({
 String workId, WarehouseWorkType type, WarehouseWorkStatus status, List<WarehouseWorkLine> lines
});




}
/// @nodoc
class _$WarehouseWorkCopyWithImpl<$Res>
    implements $WarehouseWorkCopyWith<$Res> {
  _$WarehouseWorkCopyWithImpl(this._self, this._then);

  final WarehouseWork _self;
  final $Res Function(WarehouseWork) _then;

/// Create a copy of WarehouseWork
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workId = null,Object? type = null,Object? status = null,Object? lines = null,}) {
  return _then(WarehouseWork(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WarehouseWorkType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WarehouseWorkStatus,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<WarehouseWorkLine>,
  ));
}

}


/// Adds pattern-matching-related methods to [WarehouseWork].
extension WarehouseWorkPatterns on WarehouseWork {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WarehouseWork value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WarehouseWork() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WarehouseWork value)  $default,){
final _that = this;
switch (_that) {
case _WarehouseWork():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WarehouseWork value)?  $default,){
final _that = this;
switch (_that) {
case _WarehouseWork() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String workId,  WarehouseWorkType type,  WarehouseWorkStatus status,  List<WarehouseWorkLine> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WarehouseWork() when $default != null:
return $default(_that.workId,_that.type,_that.status,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String workId,  WarehouseWorkType type,  WarehouseWorkStatus status,  List<WarehouseWorkLine> lines)  $default,) {final _that = this;
switch (_that) {
case _WarehouseWork():
return $default(_that.workId,_that.type,_that.status,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String workId,  WarehouseWorkType type,  WarehouseWorkStatus status,  List<WarehouseWorkLine> lines)?  $default,) {final _that = this;
switch (_that) {
case _WarehouseWork() when $default != null:
return $default(_that.workId,_that.type,_that.status,_that.lines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WarehouseWork implements WarehouseWork {
  const _WarehouseWork({required this.workId, required this.type, required this.status, required  List<WarehouseWorkLine> lines}): _lines = lines;
  factory _WarehouseWork.fromJson(Map<String, dynamic> json) => _$WarehouseWorkFromJson(json);

@override final  String workId;
@override final  WarehouseWorkType type;
@override final  WarehouseWorkStatus status;
 final  List<WarehouseWorkLine> _lines;
@override List<WarehouseWorkLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of WarehouseWork
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WarehouseWorkCopyWith<_WarehouseWork> get copyWith => __$WarehouseWorkCopyWithImpl<_WarehouseWork>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WarehouseWorkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WarehouseWork&&(identical(other.workId, workId) || other.workId == workId)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.lines, _lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,workId,type,status,const DeepCollectionEquality().hash(_lines));
}

@override
String toString() {
    return 'WarehouseWork(workId: $workId, type: $type, status: $status, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$WarehouseWorkCopyWith<$Res> implements $WarehouseWorkCopyWith<$Res> {
  factory _$WarehouseWorkCopyWith(_WarehouseWork value, $Res Function(_WarehouseWork) _then) = __$WarehouseWorkCopyWithImpl;
@override @useResult
$Res call({
 String workId, WarehouseWorkType type, WarehouseWorkStatus status, List<WarehouseWorkLine> lines
});




}
/// @nodoc
class __$WarehouseWorkCopyWithImpl<$Res>
    implements _$WarehouseWorkCopyWith<$Res> {
  __$WarehouseWorkCopyWithImpl(this._self, this._then);

  final _WarehouseWork _self;
  final $Res Function(_WarehouseWork) _then;

/// Create a copy of WarehouseWork
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workId = null,Object? type = null,Object? status = null,Object? lines = null,}) {
  return _then(_WarehouseWork(
workId: null == workId ? _self.workId : workId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WarehouseWorkType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WarehouseWorkStatus,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<WarehouseWorkLine>,
  ));
}


}

// dart format on
