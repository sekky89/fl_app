// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'inventory_counting_view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConfirmDiscardCountingEffect {

 UiEffectId get id;
/// Create a copy of ConfirmDiscardCountingEffect
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmDiscardCountingEffectCopyWith<ConfirmDiscardCountingEffect> get copyWith => _$ConfirmDiscardCountingEffectCopyWithImpl<ConfirmDiscardCountingEffect>(this as ConfirmDiscardCountingEffect, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConfirmDiscardCountingEffect;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmDiscardCountingEffect&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as ConfirmDiscardCountingEffect;
  return Object.hash(runtimeType,_this.id);
}

@override
String toString() {
  final _this = this as ConfirmDiscardCountingEffect;
  return 'ConfirmDiscardCountingEffect(id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $ConfirmDiscardCountingEffectCopyWith<$Res>  {
  factory $ConfirmDiscardCountingEffectCopyWith(ConfirmDiscardCountingEffect value, $Res Function(ConfirmDiscardCountingEffect) _then) = _$ConfirmDiscardCountingEffectCopyWithImpl;
@useResult
$Res call({
 UiEffectId id
});


$UiEffectIdCopyWith<$Res> get id;

}
/// @nodoc
class _$ConfirmDiscardCountingEffectCopyWithImpl<$Res>
    implements $ConfirmDiscardCountingEffectCopyWith<$Res> {
  _$ConfirmDiscardCountingEffectCopyWithImpl(this._self, this._then);

  final ConfirmDiscardCountingEffect _self;
  final $Res Function(ConfirmDiscardCountingEffect) _then;

/// Create a copy of ConfirmDiscardCountingEffect
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,}) {
  return _then(ConfirmDiscardCountingEffect(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,
  ));
}
/// Create a copy of ConfirmDiscardCountingEffect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UiEffectIdCopyWith<$Res> get id {
  
  return $UiEffectIdCopyWith<$Res>(_self.id, (value) {
    return _then(_self.copyWith(id: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConfirmDiscardCountingEffect].
extension ConfirmDiscardCountingEffectPatterns on ConfirmDiscardCountingEffect {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfirmDiscardCountingEffect value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfirmDiscardCountingEffect() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfirmDiscardCountingEffect value)  $default,){
final _that = this;
switch (_that) {
case _ConfirmDiscardCountingEffect():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfirmDiscardCountingEffect value)?  $default,){
final _that = this;
switch (_that) {
case _ConfirmDiscardCountingEffect() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UiEffectId id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfirmDiscardCountingEffect() when $default != null:
return $default(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UiEffectId id)  $default,) {final _that = this;
switch (_that) {
case _ConfirmDiscardCountingEffect():
return $default(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UiEffectId id)?  $default,) {final _that = this;
switch (_that) {
case _ConfirmDiscardCountingEffect() when $default != null:
return $default(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _ConfirmDiscardCountingEffect implements ConfirmDiscardCountingEffect {
  const _ConfirmDiscardCountingEffect(this.id);
  

@override final  UiEffectId id;

/// Create a copy of ConfirmDiscardCountingEffect
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmDiscardCountingEffectCopyWith<_ConfirmDiscardCountingEffect> get copyWith => __$ConfirmDiscardCountingEffectCopyWithImpl<_ConfirmDiscardCountingEffect>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmDiscardCountingEffect&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'ConfirmDiscardCountingEffect(id: $id)';
}


}

/// @nodoc
abstract mixin class _$ConfirmDiscardCountingEffectCopyWith<$Res> implements $ConfirmDiscardCountingEffectCopyWith<$Res> {
  factory _$ConfirmDiscardCountingEffectCopyWith(_ConfirmDiscardCountingEffect value, $Res Function(_ConfirmDiscardCountingEffect) _then) = __$ConfirmDiscardCountingEffectCopyWithImpl;
@override @useResult
$Res call({
 UiEffectId id
});


@override $UiEffectIdCopyWith<$Res> get id;

}
/// @nodoc
class __$ConfirmDiscardCountingEffectCopyWithImpl<$Res>
    implements _$ConfirmDiscardCountingEffectCopyWith<$Res> {
  __$ConfirmDiscardCountingEffectCopyWithImpl(this._self, this._then);

  final _ConfirmDiscardCountingEffect _self;
  final $Res Function(_ConfirmDiscardCountingEffect) _then;

/// Create a copy of ConfirmDiscardCountingEffect
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_ConfirmDiscardCountingEffect(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UiEffectId,
  ));
}

/// Create a copy of ConfirmDiscardCountingEffect
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UiEffectIdCopyWith<$Res> get id {
  
  return $UiEffectIdCopyWith<$Res>(_self.id, (value) {
    return _then(_self.copyWith(id: value));
  });
}
}

/// @nodoc
mixin _$InventoryCountingViewModelState {

 InventoryCountingState get counting; ConfirmDiscardCountingEffect? get dialogEffect;
/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InventoryCountingViewModelStateCopyWith<InventoryCountingViewModelState> get copyWith => _$InventoryCountingViewModelStateCopyWithImpl<InventoryCountingViewModelState>(this as InventoryCountingViewModelState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InventoryCountingViewModelState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InventoryCountingViewModelState&&(identical(other.counting, _this.counting) || other.counting == _this.counting)&&(identical(other.dialogEffect, _this.dialogEffect) || other.dialogEffect == _this.dialogEffect));
}


@override
int get hashCode {
  final _this = this as InventoryCountingViewModelState;
  return Object.hash(runtimeType,_this.counting,_this.dialogEffect);
}

@override
String toString() {
  final _this = this as InventoryCountingViewModelState;
  return 'InventoryCountingViewModelState(counting: ${_this.counting}, dialogEffect: ${_this.dialogEffect})';
}


}

/// @nodoc
abstract mixin class $InventoryCountingViewModelStateCopyWith<$Res>  {
  factory $InventoryCountingViewModelStateCopyWith(InventoryCountingViewModelState value, $Res Function(InventoryCountingViewModelState) _then) = _$InventoryCountingViewModelStateCopyWithImpl;
@useResult
$Res call({
 InventoryCountingState counting, ConfirmDiscardCountingEffect? dialogEffect
});


$InventoryCountingStateCopyWith<$Res> get counting;$ConfirmDiscardCountingEffectCopyWith<$Res>? get dialogEffect;

}
/// @nodoc
class _$InventoryCountingViewModelStateCopyWithImpl<$Res>
    implements $InventoryCountingViewModelStateCopyWith<$Res> {
  _$InventoryCountingViewModelStateCopyWithImpl(this._self, this._then);

  final InventoryCountingViewModelState _self;
  final $Res Function(InventoryCountingViewModelState) _then;

/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? counting = null,Object? dialogEffect = freezed,}) {
  return _then(InventoryCountingViewModelState(
counting: null == counting ? _self.counting : counting // ignore: cast_nullable_to_non_nullable
as InventoryCountingState,dialogEffect: freezed == dialogEffect ? _self.dialogEffect : dialogEffect // ignore: cast_nullable_to_non_nullable
as ConfirmDiscardCountingEffect?,
  ));
}
/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryCountingStateCopyWith<$Res> get counting {
  
  return $InventoryCountingStateCopyWith<$Res>(_self.counting, (value) {
    return _then(_self.copyWith(counting: value));
  });
}/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfirmDiscardCountingEffectCopyWith<$Res>? get dialogEffect {
    if (_self.dialogEffect == null) {
    return null;
  }

  return $ConfirmDiscardCountingEffectCopyWith<$Res>(_self.dialogEffect!, (value) {
    return _then(_self.copyWith(dialogEffect: value));
  });
}
}


/// Adds pattern-matching-related methods to [InventoryCountingViewModelState].
extension InventoryCountingViewModelStatePatterns on InventoryCountingViewModelState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InventoryCountingViewModelState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InventoryCountingViewModelState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InventoryCountingViewModelState value)  $default,){
final _that = this;
switch (_that) {
case _InventoryCountingViewModelState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InventoryCountingViewModelState value)?  $default,){
final _that = this;
switch (_that) {
case _InventoryCountingViewModelState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( InventoryCountingState counting,  ConfirmDiscardCountingEffect? dialogEffect)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InventoryCountingViewModelState() when $default != null:
return $default(_that.counting,_that.dialogEffect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( InventoryCountingState counting,  ConfirmDiscardCountingEffect? dialogEffect)  $default,) {final _that = this;
switch (_that) {
case _InventoryCountingViewModelState():
return $default(_that.counting,_that.dialogEffect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( InventoryCountingState counting,  ConfirmDiscardCountingEffect? dialogEffect)?  $default,) {final _that = this;
switch (_that) {
case _InventoryCountingViewModelState() when $default != null:
return $default(_that.counting,_that.dialogEffect);case _:
  return null;

}
}

}

/// @nodoc


class _InventoryCountingViewModelState implements InventoryCountingViewModelState {
  const _InventoryCountingViewModelState({required this.counting, this.dialogEffect});
  

@override final  InventoryCountingState counting;
@override final  ConfirmDiscardCountingEffect? dialogEffect;

/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InventoryCountingViewModelStateCopyWith<_InventoryCountingViewModelState> get copyWith => __$InventoryCountingViewModelStateCopyWithImpl<_InventoryCountingViewModelState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InventoryCountingViewModelState&&(identical(other.counting, counting) || other.counting == counting)&&(identical(other.dialogEffect, dialogEffect) || other.dialogEffect == dialogEffect));
}


@override
int get hashCode {
    return Object.hash(runtimeType,counting,dialogEffect);
}

@override
String toString() {
    return 'InventoryCountingViewModelState(counting: $counting, dialogEffect: $dialogEffect)';
}


}

/// @nodoc
abstract mixin class _$InventoryCountingViewModelStateCopyWith<$Res> implements $InventoryCountingViewModelStateCopyWith<$Res> {
  factory _$InventoryCountingViewModelStateCopyWith(_InventoryCountingViewModelState value, $Res Function(_InventoryCountingViewModelState) _then) = __$InventoryCountingViewModelStateCopyWithImpl;
@override @useResult
$Res call({
 InventoryCountingState counting, ConfirmDiscardCountingEffect? dialogEffect
});


@override $InventoryCountingStateCopyWith<$Res> get counting;@override $ConfirmDiscardCountingEffectCopyWith<$Res>? get dialogEffect;

}
/// @nodoc
class __$InventoryCountingViewModelStateCopyWithImpl<$Res>
    implements _$InventoryCountingViewModelStateCopyWith<$Res> {
  __$InventoryCountingViewModelStateCopyWithImpl(this._self, this._then);

  final _InventoryCountingViewModelState _self;
  final $Res Function(_InventoryCountingViewModelState) _then;

/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? counting = null,Object? dialogEffect = freezed,}) {
  return _then(_InventoryCountingViewModelState(
counting: null == counting ? _self.counting : counting // ignore: cast_nullable_to_non_nullable
as InventoryCountingState,dialogEffect: freezed == dialogEffect ? _self.dialogEffect : dialogEffect // ignore: cast_nullable_to_non_nullable
as ConfirmDiscardCountingEffect?,
  ));
}

/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InventoryCountingStateCopyWith<$Res> get counting {
  
  return $InventoryCountingStateCopyWith<$Res>(_self.counting, (value) {
    return _then(_self.copyWith(counting: value));
  });
}/// Create a copy of InventoryCountingViewModelState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfirmDiscardCountingEffectCopyWith<$Res>? get dialogEffect {
    if (_self.dialogEffect == null) {
    return null;
  }

  return $ConfirmDiscardCountingEffectCopyWith<$Res>(_self.dialogEffect!, (value) {
    return _then(_self.copyWith(dialogEffect: value));
  });
}
}

// dart format on
