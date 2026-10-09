// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recognition_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecognitionValue {

 RecognitionValueKind get kind; String get text;
/// Create a copy of RecognitionValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecognitionValueCopyWith<RecognitionValue> get copyWith => _$RecognitionValueCopyWithImpl<RecognitionValue>(this as RecognitionValue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecognitionValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecognitionValue&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.text, _this.text) || other.text == _this.text));
}


@override
int get hashCode {
  final _this = this as RecognitionValue;
  return Object.hash(runtimeType,_this.kind,_this.text);
}

@override
String toString() {
  final _this = this as RecognitionValue;
  return 'RecognitionValue(kind: ${_this.kind}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $RecognitionValueCopyWith<$Res>  {
  factory $RecognitionValueCopyWith(RecognitionValue value, $Res Function(RecognitionValue) _then) = _$RecognitionValueCopyWithImpl;
@useResult
$Res call({
 RecognitionValueKind kind, String text
});




}
/// @nodoc
class _$RecognitionValueCopyWithImpl<$Res>
    implements $RecognitionValueCopyWith<$Res> {
  _$RecognitionValueCopyWithImpl(this._self, this._then);

  final RecognitionValue _self;
  final $Res Function(RecognitionValue) _then;

/// Create a copy of RecognitionValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? text = null,}) {
  return _then(RecognitionValue(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RecognitionValueKind,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RecognitionValue].
extension RecognitionValuePatterns on RecognitionValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecognitionValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecognitionValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecognitionValue value)  $default,){
final _that = this;
switch (_that) {
case _RecognitionValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecognitionValue value)?  $default,){
final _that = this;
switch (_that) {
case _RecognitionValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RecognitionValueKind kind,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecognitionValue() when $default != null:
return $default(_that.kind,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RecognitionValueKind kind,  String text)  $default,) {final _that = this;
switch (_that) {
case _RecognitionValue():
return $default(_that.kind,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RecognitionValueKind kind,  String text)?  $default,) {final _that = this;
switch (_that) {
case _RecognitionValue() when $default != null:
return $default(_that.kind,_that.text);case _:
  return null;

}
}

}

/// @nodoc


class _RecognitionValue implements RecognitionValue {
  const _RecognitionValue({required this.kind, required this.text});
  

@override final  RecognitionValueKind kind;
@override final  String text;

/// Create a copy of RecognitionValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecognitionValueCopyWith<_RecognitionValue> get copyWith => __$RecognitionValueCopyWithImpl<_RecognitionValue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecognitionValue&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,text);
}

@override
String toString() {
    return 'RecognitionValue(kind: $kind, text: $text)';
}


}

/// @nodoc
abstract mixin class _$RecognitionValueCopyWith<$Res> implements $RecognitionValueCopyWith<$Res> {
  factory _$RecognitionValueCopyWith(_RecognitionValue value, $Res Function(_RecognitionValue) _then) = __$RecognitionValueCopyWithImpl;
@override @useResult
$Res call({
 RecognitionValueKind kind, String text
});




}
/// @nodoc
class __$RecognitionValueCopyWithImpl<$Res>
    implements _$RecognitionValueCopyWith<$Res> {
  __$RecognitionValueCopyWithImpl(this._self, this._then);

  final _RecognitionValue _self;
  final $Res Function(_RecognitionValue) _then;

/// Create a copy of RecognitionValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? text = null,}) {
  return _then(_RecognitionValue(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RecognitionValueKind,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$RecognitionResult {

 String get id;
/// Create a copy of RecognitionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecognitionResultCopyWith<RecognitionResult> get copyWith => _$RecognitionResultCopyWithImpl<RecognitionResult>(this as RecognitionResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecognitionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecognitionResult&&(identical(other.capturedAt, _this.capturedAt) || other.capturedAt == _this.capturedAt)&&const DeepCollectionEquality().equals(other.values, _this.values)&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as RecognitionResult;
  return Object.hash(runtimeType,_this.capturedAt,const DeepCollectionEquality().hash(_this.values),_this.id);
}



}

/// @nodoc
abstract mixin class $RecognitionResultCopyWith<$Res>  {
  factory $RecognitionResultCopyWith(RecognitionResult value, $Res Function(RecognitionResult) _then) = _$RecognitionResultCopyWithImpl;
@useResult
$Res call({
 String id, DateTime capturedAt, List<RecognitionValue> values
});




}
/// @nodoc
class _$RecognitionResultCopyWithImpl<$Res>
    implements $RecognitionResultCopyWith<$Res> {
  _$RecognitionResultCopyWithImpl(this._self, this._then);

  final RecognitionResult _self;
  final $Res Function(RecognitionResult) _then;

/// Create a copy of RecognitionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? capturedAt = null,Object? values = null,}) {
  return _then(RecognitionResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,values: null == values ? _self.values! : values // ignore: cast_nullable_to_non_nullable
as Iterable<RecognitionValue>,
  ));
}

}



/// @nodoc


class _RecognitionResult extends RecognitionResult {
   _RecognitionResult({required this.id, required  DateTime capturedAt, required  List<RecognitionValue> values}): super._(capturedAt: capturedAt, values: values);
  

@override final  String id;

/// Create a copy of RecognitionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecognitionResultCopyWith<_RecognitionResult> get copyWith => __$RecognitionResultCopyWithImpl<_RecognitionResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecognitionResult&&(identical(other.id, id) || other.id == id)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&const DeepCollectionEquality().equals(other.values, values));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,capturedAt,const DeepCollectionEquality().hash(values));
}



}

/// @nodoc
abstract mixin class _$RecognitionResultCopyWith<$Res> implements $RecognitionResultCopyWith<$Res> {
  factory _$RecognitionResultCopyWith(_RecognitionResult value, $Res Function(_RecognitionResult) _then) = __$RecognitionResultCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime capturedAt, List<RecognitionValue> values
});




}
/// @nodoc
class __$RecognitionResultCopyWithImpl<$Res>
    implements _$RecognitionResultCopyWith<$Res> {
  __$RecognitionResultCopyWithImpl(this._self, this._then);

  final _RecognitionResult _self;
  final $Res Function(_RecognitionResult) _then;

/// Create a copy of RecognitionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? capturedAt = null,Object? values = null,}) {
  return _then(_RecognitionResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<RecognitionValue>,
  ));
}


}

// dart format on
