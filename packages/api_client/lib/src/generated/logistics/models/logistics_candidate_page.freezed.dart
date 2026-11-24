// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_candidate_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsCandidatePage {


/// Create a copy of LogisticsCandidatePage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsCandidatePageCopyWith<LogisticsCandidatePage> get copyWith => _$LogisticsCandidatePageCopyWithImpl<LogisticsCandidatePage>(this as LogisticsCandidatePage, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsCandidatePage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsCandidatePage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.nextAfterId, _this.nextAfterId) || other.nextAfterId == _this.nextAfterId));
}


@override
int get hashCode {
  final _this = this as LogisticsCandidatePage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.nextAfterId);
}

@override
String toString() {
  final _this = this as LogisticsCandidatePage;
  return 'LogisticsCandidatePage(items: ${_this.items}, nextAfterId: ${_this.nextAfterId})';
}


}

/// @nodoc
abstract mixin class $LogisticsCandidatePageCopyWith<$Res>  {
  factory $LogisticsCandidatePageCopyWith(LogisticsCandidatePage value, $Res Function(LogisticsCandidatePage) _then) = _$LogisticsCandidatePageCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<LogisticsCandidate> items,@JsonKey(required: true, fromJson: LogisticsCandidatePage._read_nextAfterId, toJson: LogisticsCandidatePage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class _$LogisticsCandidatePageCopyWithImpl<$Res>
    implements $LogisticsCandidatePageCopyWith<$Res> {
  _$LogisticsCandidatePageCopyWithImpl(this._self, this._then);

  final LogisticsCandidatePage _self;
  final $Res Function(LogisticsCandidatePage) _then;

/// Create a copy of LogisticsCandidatePage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(LogisticsCandidatePage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsCandidatePage].
extension LogisticsCandidatePagePatterns on LogisticsCandidatePage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsCandidatePage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsCandidatePage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsCandidatePage value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsCandidatePage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsCandidatePage value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsCandidatePage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsCandidate> items, @JsonKey(required: true, fromJson: LogisticsCandidatePage._read_nextAfterId, toJson: LogisticsCandidatePage._write_nextAfterId)  int? nextAfterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsCandidatePage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsCandidate> items, @JsonKey(required: true, fromJson: LogisticsCandidatePage._read_nextAfterId, toJson: LogisticsCandidatePage._write_nextAfterId)  int? nextAfterId)  $default,) {final _that = this;
switch (_that) {
case _LogisticsCandidatePage():
return $default(_that.items,_that.nextAfterId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsCandidate> items, @JsonKey(required: true, fromJson: LogisticsCandidatePage._read_nextAfterId, toJson: LogisticsCandidatePage._write_nextAfterId)  int? nextAfterId)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsCandidatePage() when $default != null:
return $default(_that.items,_that.nextAfterId);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsCandidatePage extends LogisticsCandidatePage {
  const _LogisticsCandidatePage({@JsonKey(required: true, disallowNullValue: true) required  List<LogisticsCandidate> items, @JsonKey(required: true, fromJson: LogisticsCandidatePage._read_nextAfterId, toJson: LogisticsCandidatePage._write_nextAfterId) required this.nextAfterId}): _items = items,super(items: items, nextAfterId: nextAfterId);
  

 final  List<LogisticsCandidate> _items;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsCandidate> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(required: true, fromJson: LogisticsCandidatePage._read_nextAfterId, toJson: LogisticsCandidatePage._write_nextAfterId) final  int? nextAfterId;

/// Create a copy of LogisticsCandidatePage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsCandidatePageCopyWith<_LogisticsCandidatePage> get copyWith => __$LogisticsCandidatePageCopyWithImpl<_LogisticsCandidatePage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsCandidatePage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.nextAfterId, nextAfterId) || other.nextAfterId == nextAfterId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),nextAfterId);
}

@override
String toString() {
    return 'LogisticsCandidatePage(items: $items, nextAfterId: $nextAfterId)';
}


}

/// @nodoc
abstract mixin class _$LogisticsCandidatePageCopyWith<$Res> implements $LogisticsCandidatePageCopyWith<$Res> {
  factory _$LogisticsCandidatePageCopyWith(_LogisticsCandidatePage value, $Res Function(_LogisticsCandidatePage) _then) = __$LogisticsCandidatePageCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<LogisticsCandidate> items,@JsonKey(required: true, fromJson: LogisticsCandidatePage._read_nextAfterId, toJson: LogisticsCandidatePage._write_nextAfterId) int? nextAfterId
});




}
/// @nodoc
class __$LogisticsCandidatePageCopyWithImpl<$Res>
    implements _$LogisticsCandidatePageCopyWith<$Res> {
  __$LogisticsCandidatePageCopyWithImpl(this._self, this._then);

  final _LogisticsCandidatePage _self;
  final $Res Function(_LogisticsCandidatePage) _then;

/// Create a copy of LogisticsCandidatePage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? nextAfterId = freezed,}) {
  return _then(_LogisticsCandidatePage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LogisticsCandidate>,nextAfterId: freezed == nextAfterId ? _self.nextAfterId : nextAfterId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
