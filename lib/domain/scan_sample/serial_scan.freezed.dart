// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'serial_scan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SerialReference {

 SerialNumber get serial; String get displayName;
/// Create a copy of SerialReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SerialReferenceCopyWith<SerialReference> get copyWith => _$SerialReferenceCopyWithImpl<SerialReference>(this as SerialReference, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SerialReference&&(identical(other.serial, serial) || other.serial == serial)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}


@override
int get hashCode => Object.hash(runtimeType,serial,displayName);

@override
String toString() {
  return 'SerialReference(serial: $serial, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class $SerialReferenceCopyWith<$Res>  {
  factory $SerialReferenceCopyWith(SerialReference value, $Res Function(SerialReference) _then) = _$SerialReferenceCopyWithImpl;
@useResult
$Res call({
 SerialNumber serial, String displayName
});




}
/// @nodoc
class _$SerialReferenceCopyWithImpl<$Res>
    implements $SerialReferenceCopyWith<$Res> {
  _$SerialReferenceCopyWithImpl(this._self, this._then);

  final SerialReference _self;
  final $Res Function(SerialReference) _then;

/// Create a copy of SerialReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serial = null,Object? displayName = null,}) {
  return _then(SerialReference(
serial: null == serial ? _self.serial : serial // ignore: cast_nullable_to_non_nullable
as SerialNumber,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SerialReference].
extension SerialReferencePatterns on SerialReference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SerialReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SerialReference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SerialReference value)  $default,){
final _that = this;
switch (_that) {
case _SerialReference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SerialReference value)?  $default,){
final _that = this;
switch (_that) {
case _SerialReference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SerialNumber serial,  String displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SerialReference() when $default != null:
return $default(_that.serial,_that.displayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SerialNumber serial,  String displayName)  $default,) {final _that = this;
switch (_that) {
case _SerialReference():
return $default(_that.serial,_that.displayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SerialNumber serial,  String displayName)?  $default,) {final _that = this;
switch (_that) {
case _SerialReference() when $default != null:
return $default(_that.serial,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc


class _SerialReference implements SerialReference {
  const _SerialReference({required this.serial, required this.displayName});
  

@override final  SerialNumber serial;
@override final  String displayName;

/// Create a copy of SerialReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SerialReferenceCopyWith<_SerialReference> get copyWith => __$SerialReferenceCopyWithImpl<_SerialReference>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SerialReference&&(identical(other.serial, serial) || other.serial == serial)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}


@override
int get hashCode => Object.hash(runtimeType,serial,displayName);

@override
String toString() {
  return 'SerialReference(serial: $serial, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$SerialReferenceCopyWith<$Res> implements $SerialReferenceCopyWith<$Res> {
  factory _$SerialReferenceCopyWith(_SerialReference value, $Res Function(_SerialReference) _then) = __$SerialReferenceCopyWithImpl;
@override @useResult
$Res call({
 SerialNumber serial, String displayName
});




}
/// @nodoc
class __$SerialReferenceCopyWithImpl<$Res>
    implements _$SerialReferenceCopyWith<$Res> {
  __$SerialReferenceCopyWithImpl(this._self, this._then);

  final _SerialReference _self;
  final $Res Function(_SerialReference) _then;

/// Create a copy of SerialReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serial = null,Object? displayName = null,}) {
  return _then(_SerialReference(
serial: null == serial ? _self.serial : serial // ignore: cast_nullable_to_non_nullable
as SerialNumber,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SerialReferenceSnapshot {

 Map<SerialNumber, SerialReference> get references; ReferenceSnapshotFreshness get freshness; DateTime get capturedAt; String get version;
/// Create a copy of SerialReferenceSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SerialReferenceSnapshotCopyWith<SerialReferenceSnapshot> get copyWith => _$SerialReferenceSnapshotCopyWithImpl<SerialReferenceSnapshot>(this as SerialReferenceSnapshot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SerialReferenceSnapshot&&const DeepCollectionEquality().equals(other.references, references)&&(identical(other.freshness, freshness) || other.freshness == freshness)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(references),freshness,capturedAt,version);

@override
String toString() {
  return 'SerialReferenceSnapshot(references: $references, freshness: $freshness, capturedAt: $capturedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class $SerialReferenceSnapshotCopyWith<$Res>  {
  factory $SerialReferenceSnapshotCopyWith(SerialReferenceSnapshot value, $Res Function(SerialReferenceSnapshot) _then) = _$SerialReferenceSnapshotCopyWithImpl;
@useResult
$Res call({
 Map<SerialNumber, SerialReference> references, ReferenceSnapshotFreshness freshness, DateTime capturedAt, String version
});




}
/// @nodoc
class _$SerialReferenceSnapshotCopyWithImpl<$Res>
    implements $SerialReferenceSnapshotCopyWith<$Res> {
  _$SerialReferenceSnapshotCopyWithImpl(this._self, this._then);

  final SerialReferenceSnapshot _self;
  final $Res Function(SerialReferenceSnapshot) _then;

/// Create a copy of SerialReferenceSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? references = null,Object? freshness = null,Object? capturedAt = null,Object? version = null,}) {
  return _then(SerialReferenceSnapshot(
references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as Map<SerialNumber, SerialReference>,freshness: null == freshness ? _self.freshness : freshness // ignore: cast_nullable_to_non_nullable
as ReferenceSnapshotFreshness,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SerialReferenceSnapshot].
extension SerialReferenceSnapshotPatterns on SerialReferenceSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SerialReferenceSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SerialReferenceSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SerialReferenceSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _SerialReferenceSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SerialReferenceSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _SerialReferenceSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<SerialNumber, SerialReference> references,  ReferenceSnapshotFreshness freshness,  DateTime capturedAt,  String version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SerialReferenceSnapshot() when $default != null:
return $default(_that.references,_that.freshness,_that.capturedAt,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<SerialNumber, SerialReference> references,  ReferenceSnapshotFreshness freshness,  DateTime capturedAt,  String version)  $default,) {final _that = this;
switch (_that) {
case _SerialReferenceSnapshot():
return $default(_that.references,_that.freshness,_that.capturedAt,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<SerialNumber, SerialReference> references,  ReferenceSnapshotFreshness freshness,  DateTime capturedAt,  String version)?  $default,) {final _that = this;
switch (_that) {
case _SerialReferenceSnapshot() when $default != null:
return $default(_that.references,_that.freshness,_that.capturedAt,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _SerialReferenceSnapshot extends SerialReferenceSnapshot {
   _SerialReferenceSnapshot({required  Map<SerialNumber, SerialReference> references, required this.freshness, required this.capturedAt, required this.version}): super._(references: references);
  

@override final  ReferenceSnapshotFreshness freshness;
@override final  DateTime capturedAt;
@override final  String version;

/// Create a copy of SerialReferenceSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SerialReferenceSnapshotCopyWith<_SerialReferenceSnapshot> get copyWith => __$SerialReferenceSnapshotCopyWithImpl<_SerialReferenceSnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SerialReferenceSnapshot&&const DeepCollectionEquality().equals(other.references, references)&&(identical(other.freshness, freshness) || other.freshness == freshness)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(references),freshness,capturedAt,version);

@override
String toString() {
  return 'SerialReferenceSnapshot(references: $references, freshness: $freshness, capturedAt: $capturedAt, version: $version)';
}


}

/// @nodoc
abstract mixin class _$SerialReferenceSnapshotCopyWith<$Res> implements $SerialReferenceSnapshotCopyWith<$Res> {
  factory _$SerialReferenceSnapshotCopyWith(_SerialReferenceSnapshot value, $Res Function(_SerialReferenceSnapshot) _then) = __$SerialReferenceSnapshotCopyWithImpl;
@override @useResult
$Res call({
 Map<SerialNumber, SerialReference> references, ReferenceSnapshotFreshness freshness, DateTime capturedAt, String version
});




}
/// @nodoc
class __$SerialReferenceSnapshotCopyWithImpl<$Res>
    implements _$SerialReferenceSnapshotCopyWith<$Res> {
  __$SerialReferenceSnapshotCopyWithImpl(this._self, this._then);

  final _SerialReferenceSnapshot _self;
  final $Res Function(_SerialReferenceSnapshot) _then;

/// Create a copy of SerialReferenceSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? references = null,Object? freshness = null,Object? capturedAt = null,Object? version = null,}) {
  return _then(_SerialReferenceSnapshot(
references: null == references ? _self.references : references // ignore: cast_nullable_to_non_nullable
as Map<SerialNumber, SerialReference>,freshness: null == freshness ? _self.freshness : freshness // ignore: cast_nullable_to_non_nullable
as ReferenceSnapshotFreshness,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
