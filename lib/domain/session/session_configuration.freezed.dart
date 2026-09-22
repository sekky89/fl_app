// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_configuration.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocalizedText {

 String get ja; String get en;
/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<LocalizedText> get copyWith => _$LocalizedTextCopyWithImpl<LocalizedText>(this as LocalizedText, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocalizedText;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalizedText&&(identical(other.ja, _this.ja) || other.ja == _this.ja)&&(identical(other.en, _this.en) || other.en == _this.en));
}


@override
int get hashCode {
  final _this = this as LocalizedText;
  return Object.hash(runtimeType,_this.ja,_this.en);
}

@override
String toString() {
  final _this = this as LocalizedText;
  return 'LocalizedText(ja: ${_this.ja}, en: ${_this.en})';
}


}

/// @nodoc
abstract mixin class $LocalizedTextCopyWith<$Res>  {
  factory $LocalizedTextCopyWith(LocalizedText value, $Res Function(LocalizedText) _then) = _$LocalizedTextCopyWithImpl;
@useResult
$Res call({
 String ja, String en
});




}
/// @nodoc
class _$LocalizedTextCopyWithImpl<$Res>
    implements $LocalizedTextCopyWith<$Res> {
  _$LocalizedTextCopyWithImpl(this._self, this._then);

  final LocalizedText _self;
  final $Res Function(LocalizedText) _then;

/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ja = null,Object? en = null,}) {
  return _then(LocalizedText(
ja: null == ja ? _self.ja : ja // ignore: cast_nullable_to_non_nullable
as String,en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LocalizedText].
extension LocalizedTextPatterns on LocalizedText {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalizedText value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalizedText value)  $default,){
final _that = this;
switch (_that) {
case _LocalizedText():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalizedText value)?  $default,){
final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ja,  String en)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
return $default(_that.ja,_that.en);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ja,  String en)  $default,) {final _that = this;
switch (_that) {
case _LocalizedText():
return $default(_that.ja,_that.en);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ja,  String en)?  $default,) {final _that = this;
switch (_that) {
case _LocalizedText() when $default != null:
return $default(_that.ja,_that.en);case _:
  return null;

}
}

}

/// @nodoc


class _LocalizedText extends LocalizedText {
  const _LocalizedText({required this.ja, required this.en}): super._();
  

@override final  String ja;
@override final  String en;

/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalizedTextCopyWith<_LocalizedText> get copyWith => __$LocalizedTextCopyWithImpl<_LocalizedText>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalizedText&&(identical(other.ja, ja) || other.ja == ja)&&(identical(other.en, en) || other.en == en));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ja,en);
}

@override
String toString() {
    return 'LocalizedText(ja: $ja, en: $en)';
}


}

/// @nodoc
abstract mixin class _$LocalizedTextCopyWith<$Res> implements $LocalizedTextCopyWith<$Res> {
  factory _$LocalizedTextCopyWith(_LocalizedText value, $Res Function(_LocalizedText) _then) = __$LocalizedTextCopyWithImpl;
@override @useResult
$Res call({
 String ja, String en
});




}
/// @nodoc
class __$LocalizedTextCopyWithImpl<$Res>
    implements _$LocalizedTextCopyWith<$Res> {
  __$LocalizedTextCopyWithImpl(this._self, this._then);

  final _LocalizedText _self;
  final $Res Function(_LocalizedText) _then;

/// Create a copy of LocalizedText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ja = null,Object? en = null,}) {
  return _then(_LocalizedText(
ja: null == ja ? _self.ja : ja // ignore: cast_nullable_to_non_nullable
as String,en: null == en ? _self.en : en // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CurrentUser {

 String get userId; String get displayName;
/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CurrentUserCopyWith<CurrentUser> get copyWith => _$CurrentUserCopyWithImpl<CurrentUser>(this as CurrentUser, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CurrentUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CurrentUser&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName));
}


@override
int get hashCode {
  final _this = this as CurrentUser;
  return Object.hash(runtimeType,_this.userId,_this.displayName);
}

@override
String toString() {
  final _this = this as CurrentUser;
  return 'CurrentUser(userId: ${_this.userId}, displayName: ${_this.displayName})';
}


}

/// @nodoc
abstract mixin class $CurrentUserCopyWith<$Res>  {
  factory $CurrentUserCopyWith(CurrentUser value, $Res Function(CurrentUser) _then) = _$CurrentUserCopyWithImpl;
@useResult
$Res call({
 String userId, String displayName
});




}
/// @nodoc
class _$CurrentUserCopyWithImpl<$Res>
    implements $CurrentUserCopyWith<$Res> {
  _$CurrentUserCopyWithImpl(this._self, this._then);

  final CurrentUser _self;
  final $Res Function(CurrentUser) _then;

/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? displayName = null,}) {
  return _then(CurrentUser(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CurrentUser].
extension CurrentUserPatterns on CurrentUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CurrentUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CurrentUser value)  $default,){
final _that = this;
switch (_that) {
case _CurrentUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CurrentUser value)?  $default,){
final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String displayName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
return $default(_that.userId,_that.displayName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String displayName)  $default,) {final _that = this;
switch (_that) {
case _CurrentUser():
return $default(_that.userId,_that.displayName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String displayName)?  $default,) {final _that = this;
switch (_that) {
case _CurrentUser() when $default != null:
return $default(_that.userId,_that.displayName);case _:
  return null;

}
}

}

/// @nodoc


class _CurrentUser implements CurrentUser {
  const _CurrentUser({required this.userId, required this.displayName});
  

@override final  String userId;
@override final  String displayName;

/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CurrentUserCopyWith<_CurrentUser> get copyWith => __$CurrentUserCopyWithImpl<_CurrentUser>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CurrentUser&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.displayName, displayName) || other.displayName == displayName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,displayName);
}

@override
String toString() {
    return 'CurrentUser(userId: $userId, displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class _$CurrentUserCopyWith<$Res> implements $CurrentUserCopyWith<$Res> {
  factory _$CurrentUserCopyWith(_CurrentUser value, $Res Function(_CurrentUser) _then) = __$CurrentUserCopyWithImpl;
@override @useResult
$Res call({
 String userId, String displayName
});




}
/// @nodoc
class __$CurrentUserCopyWithImpl<$Res>
    implements _$CurrentUserCopyWith<$Res> {
  __$CurrentUserCopyWithImpl(this._self, this._then);

  final _CurrentUser _self;
  final $Res Function(_CurrentUser) _then;

/// Create a copy of CurrentUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? displayName = null,}) {
  return _then(_CurrentUser(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ListStepDefinition {

 String get stepId; String get screenId; String get routeId; LocalizedText get title;
/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<ListStepDefinition> get copyWith => _$ListStepDefinitionCopyWithImpl<ListStepDefinition>(this as ListStepDefinition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ListStepDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListStepDefinition&&(identical(other.stepId, _this.stepId) || other.stepId == _this.stepId)&&(identical(other.screenId, _this.screenId) || other.screenId == _this.screenId)&&(identical(other.routeId, _this.routeId) || other.routeId == _this.routeId)&&(identical(other.title, _this.title) || other.title == _this.title));
}


@override
int get hashCode {
  final _this = this as ListStepDefinition;
  return Object.hash(runtimeType,_this.stepId,_this.screenId,_this.routeId,_this.title);
}

@override
String toString() {
  final _this = this as ListStepDefinition;
  return 'ListStepDefinition(stepId: ${_this.stepId}, screenId: ${_this.screenId}, routeId: ${_this.routeId}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $ListStepDefinitionCopyWith<$Res>  {
  factory $ListStepDefinitionCopyWith(ListStepDefinition value, $Res Function(ListStepDefinition) _then) = _$ListStepDefinitionCopyWithImpl;
@useResult
$Res call({
 String stepId, String screenId, String routeId, LocalizedText title
});


$LocalizedTextCopyWith<$Res> get title;

}
/// @nodoc
class _$ListStepDefinitionCopyWithImpl<$Res>
    implements $ListStepDefinitionCopyWith<$Res> {
  _$ListStepDefinitionCopyWithImpl(this._self, this._then);

  final ListStepDefinition _self;
  final $Res Function(ListStepDefinition) _then;

/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepId = null,Object? screenId = null,Object? routeId = null,Object? title = null,}) {
  return _then(ListStepDefinition(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as String,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as String,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,
  ));
}
/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListStepDefinition].
extension ListStepDefinitionPatterns on ListStepDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListStepDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListStepDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListStepDefinition value)  $default,){
final _that = this;
switch (_that) {
case _ListStepDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListStepDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _ListStepDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stepId,  String screenId,  String routeId,  LocalizedText title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListStepDefinition() when $default != null:
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stepId,  String screenId,  String routeId,  LocalizedText title)  $default,) {final _that = this;
switch (_that) {
case _ListStepDefinition():
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stepId,  String screenId,  String routeId,  LocalizedText title)?  $default,) {final _that = this;
switch (_that) {
case _ListStepDefinition() when $default != null:
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _ListStepDefinition implements ListStepDefinition {
  const _ListStepDefinition({required this.stepId, required this.screenId, required this.routeId, required this.title});
  

@override final  String stepId;
@override final  String screenId;
@override final  String routeId;
@override final  LocalizedText title;

/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListStepDefinitionCopyWith<_ListStepDefinition> get copyWith => __$ListStepDefinitionCopyWithImpl<_ListStepDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListStepDefinition&&(identical(other.stepId, stepId) || other.stepId == stepId)&&(identical(other.screenId, screenId) || other.screenId == screenId)&&(identical(other.routeId, routeId) || other.routeId == routeId)&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stepId,screenId,routeId,title);
}

@override
String toString() {
    return 'ListStepDefinition(stepId: $stepId, screenId: $screenId, routeId: $routeId, title: $title)';
}


}

/// @nodoc
abstract mixin class _$ListStepDefinitionCopyWith<$Res> implements $ListStepDefinitionCopyWith<$Res> {
  factory _$ListStepDefinitionCopyWith(_ListStepDefinition value, $Res Function(_ListStepDefinition) _then) = __$ListStepDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String stepId, String screenId, String routeId, LocalizedText title
});


@override $LocalizedTextCopyWith<$Res> get title;

}
/// @nodoc
class __$ListStepDefinitionCopyWithImpl<$Res>
    implements _$ListStepDefinitionCopyWith<$Res> {
  __$ListStepDefinitionCopyWithImpl(this._self, this._then);

  final _ListStepDefinition _self;
  final $Res Function(_ListStepDefinition) _then;

/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepId = null,Object? screenId = null,Object? routeId = null,Object? title = null,}) {
  return _then(_ListStepDefinition(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as String,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as String,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,
  ));
}

/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get title {
  
  return $LocalizedTextCopyWith<$Res>(_self.title, (value) {
    return _then(_self.copyWith(title: value));
  });
}
}

/// @nodoc
mixin _$WorkflowActionDefinition {

 String get actionId; LocalizedText get label; ActionTarget get target;
/// Create a copy of WorkflowActionDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowActionDefinitionCopyWith<WorkflowActionDefinition> get copyWith => _$WorkflowActionDefinitionCopyWithImpl<WorkflowActionDefinition>(this as WorkflowActionDefinition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkflowActionDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowActionDefinition&&(identical(other.actionId, _this.actionId) || other.actionId == _this.actionId)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.target, _this.target) || other.target == _this.target));
}


@override
int get hashCode {
  final _this = this as WorkflowActionDefinition;
  return Object.hash(runtimeType,_this.actionId,_this.label,_this.target);
}

@override
String toString() {
  final _this = this as WorkflowActionDefinition;
  return 'WorkflowActionDefinition(actionId: ${_this.actionId}, label: ${_this.label}, target: ${_this.target})';
}


}

/// @nodoc
abstract mixin class $WorkflowActionDefinitionCopyWith<$Res>  {
  factory $WorkflowActionDefinitionCopyWith(WorkflowActionDefinition value, $Res Function(WorkflowActionDefinition) _then) = _$WorkflowActionDefinitionCopyWithImpl;
@useResult
$Res call({
 String actionId, LocalizedText label, ActionTarget target
});


$LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class _$WorkflowActionDefinitionCopyWithImpl<$Res>
    implements $WorkflowActionDefinitionCopyWith<$Res> {
  _$WorkflowActionDefinitionCopyWithImpl(this._self, this._then);

  final WorkflowActionDefinition _self;
  final $Res Function(WorkflowActionDefinition) _then;

/// Create a copy of WorkflowActionDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? actionId = null,Object? label = null,Object? target = null,}) {
  return _then(WorkflowActionDefinition(
actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as ActionTarget,
  ));
}
/// Create a copy of WorkflowActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkflowActionDefinition].
extension WorkflowActionDefinitionPatterns on WorkflowActionDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowActionDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowActionDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowActionDefinition value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowActionDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowActionDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowActionDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String actionId,  LocalizedText label,  ActionTarget target)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowActionDefinition() when $default != null:
return $default(_that.actionId,_that.label,_that.target);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String actionId,  LocalizedText label,  ActionTarget target)  $default,) {final _that = this;
switch (_that) {
case _WorkflowActionDefinition():
return $default(_that.actionId,_that.label,_that.target);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String actionId,  LocalizedText label,  ActionTarget target)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowActionDefinition() when $default != null:
return $default(_that.actionId,_that.label,_that.target);case _:
  return null;

}
}

}

/// @nodoc


class _WorkflowActionDefinition implements WorkflowActionDefinition {
  const _WorkflowActionDefinition({required this.actionId, required this.label, required this.target});
  

@override final  String actionId;
@override final  LocalizedText label;
@override final  ActionTarget target;

/// Create a copy of WorkflowActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowActionDefinitionCopyWith<_WorkflowActionDefinition> get copyWith => __$WorkflowActionDefinitionCopyWithImpl<_WorkflowActionDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowActionDefinition&&(identical(other.actionId, actionId) || other.actionId == actionId)&&(identical(other.label, label) || other.label == label)&&(identical(other.target, target) || other.target == target));
}


@override
int get hashCode {
    return Object.hash(runtimeType,actionId,label,target);
}

@override
String toString() {
    return 'WorkflowActionDefinition(actionId: $actionId, label: $label, target: $target)';
}


}

/// @nodoc
abstract mixin class _$WorkflowActionDefinitionCopyWith<$Res> implements $WorkflowActionDefinitionCopyWith<$Res> {
  factory _$WorkflowActionDefinitionCopyWith(_WorkflowActionDefinition value, $Res Function(_WorkflowActionDefinition) _then) = __$WorkflowActionDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String actionId, LocalizedText label, ActionTarget target
});


@override $LocalizedTextCopyWith<$Res> get label;

}
/// @nodoc
class __$WorkflowActionDefinitionCopyWithImpl<$Res>
    implements _$WorkflowActionDefinitionCopyWith<$Res> {
  __$WorkflowActionDefinitionCopyWithImpl(this._self, this._then);

  final _WorkflowActionDefinition _self;
  final $Res Function(_WorkflowActionDefinition) _then;

/// Create a copy of WorkflowActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? actionId = null,Object? label = null,Object? target = null,}) {
  return _then(_WorkflowActionDefinition(
actionId: null == actionId ? _self.actionId : actionId // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as LocalizedText,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as ActionTarget,
  ));
}

/// Create a copy of WorkflowActionDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get label {
  
  return $LocalizedTextCopyWith<$Res>(_self.label, (value) {
    return _then(_self.copyWith(label: value));
  });
}
}

/// @nodoc
mixin _$WorkflowDefinition {

 String get workflowId; int get menuOrder; LocalizedText get menuLabel; String get iconKey; String get rootRouteId; ListStepDefinition get step1; ListStepDefinition get step2; List<WorkflowActionDefinition> get actions;
/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkflowDefinitionCopyWith<WorkflowDefinition> get copyWith => _$WorkflowDefinitionCopyWithImpl<WorkflowDefinition>(this as WorkflowDefinition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkflowDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkflowDefinition&&(identical(other.workflowId, _this.workflowId) || other.workflowId == _this.workflowId)&&(identical(other.menuOrder, _this.menuOrder) || other.menuOrder == _this.menuOrder)&&(identical(other.menuLabel, _this.menuLabel) || other.menuLabel == _this.menuLabel)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.rootRouteId, _this.rootRouteId) || other.rootRouteId == _this.rootRouteId)&&(identical(other.step1, _this.step1) || other.step1 == _this.step1)&&(identical(other.step2, _this.step2) || other.step2 == _this.step2)&&const DeepCollectionEquality().equals(other.actions, _this.actions));
}


@override
int get hashCode {
  final _this = this as WorkflowDefinition;
  return Object.hash(runtimeType,_this.workflowId,_this.menuOrder,_this.menuLabel,_this.iconKey,_this.rootRouteId,_this.step1,_this.step2,const DeepCollectionEquality().hash(_this.actions));
}

@override
String toString() {
  final _this = this as WorkflowDefinition;
  return 'WorkflowDefinition(workflowId: ${_this.workflowId}, menuOrder: ${_this.menuOrder}, menuLabel: ${_this.menuLabel}, iconKey: ${_this.iconKey}, rootRouteId: ${_this.rootRouteId}, step1: ${_this.step1}, step2: ${_this.step2}, actions: ${_this.actions})';
}


}

/// @nodoc
abstract mixin class $WorkflowDefinitionCopyWith<$Res>  {
  factory $WorkflowDefinitionCopyWith(WorkflowDefinition value, $Res Function(WorkflowDefinition) _then) = _$WorkflowDefinitionCopyWithImpl;
@useResult
$Res call({
 String workflowId, int menuOrder, LocalizedText menuLabel, String iconKey, String rootRouteId, ListStepDefinition step1, ListStepDefinition step2, List<WorkflowActionDefinition> actions
});


$LocalizedTextCopyWith<$Res> get menuLabel;$ListStepDefinitionCopyWith<$Res> get step1;$ListStepDefinitionCopyWith<$Res> get step2;

}
/// @nodoc
class _$WorkflowDefinitionCopyWithImpl<$Res>
    implements $WorkflowDefinitionCopyWith<$Res> {
  _$WorkflowDefinitionCopyWithImpl(this._self, this._then);

  final WorkflowDefinition _self;
  final $Res Function(WorkflowDefinition) _then;

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workflowId = null,Object? menuOrder = null,Object? menuLabel = null,Object? iconKey = null,Object? rootRouteId = null,Object? step1 = null,Object? step2 = null,Object? actions = null,}) {
  return _then(WorkflowDefinition(
workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as String,menuOrder: null == menuOrder ? _self.menuOrder : menuOrder // ignore: cast_nullable_to_non_nullable
as int,menuLabel: null == menuLabel ? _self.menuLabel : menuLabel // ignore: cast_nullable_to_non_nullable
as LocalizedText,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,rootRouteId: null == rootRouteId ? _self.rootRouteId : rootRouteId // ignore: cast_nullable_to_non_nullable
as String,step1: null == step1 ? _self.step1 : step1 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,step2: null == step2 ? _self.step2 : step2 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,actions: null == actions ? _self.actions : actions // ignore: cast_nullable_to_non_nullable
as List<WorkflowActionDefinition>,
  ));
}
/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get menuLabel {
  
  return $LocalizedTextCopyWith<$Res>(_self.menuLabel, (value) {
    return _then(_self.copyWith(menuLabel: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step1 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step1, (value) {
    return _then(_self.copyWith(step1: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step2 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step2, (value) {
    return _then(_self.copyWith(step2: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkflowDefinition].
extension WorkflowDefinitionPatterns on WorkflowDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkflowDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkflowDefinition value)  $default,){
final _that = this;
switch (_that) {
case _WorkflowDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkflowDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String workflowId,  int menuOrder,  LocalizedText menuLabel,  String iconKey,  String rootRouteId,  ListStepDefinition step1,  ListStepDefinition step2,  List<WorkflowActionDefinition> actions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.step1,_that.step2,_that.actions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String workflowId,  int menuOrder,  LocalizedText menuLabel,  String iconKey,  String rootRouteId,  ListStepDefinition step1,  ListStepDefinition step2,  List<WorkflowActionDefinition> actions)  $default,) {final _that = this;
switch (_that) {
case _WorkflowDefinition():
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.step1,_that.step2,_that.actions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String workflowId,  int menuOrder,  LocalizedText menuLabel,  String iconKey,  String rootRouteId,  ListStepDefinition step1,  ListStepDefinition step2,  List<WorkflowActionDefinition> actions)?  $default,) {final _that = this;
switch (_that) {
case _WorkflowDefinition() when $default != null:
return $default(_that.workflowId,_that.menuOrder,_that.menuLabel,_that.iconKey,_that.rootRouteId,_that.step1,_that.step2,_that.actions);case _:
  return null;

}
}

}

/// @nodoc


class _WorkflowDefinition implements WorkflowDefinition {
  const _WorkflowDefinition({required this.workflowId, required this.menuOrder, required this.menuLabel, required this.iconKey, required this.rootRouteId, required this.step1, required this.step2, required  List<WorkflowActionDefinition> actions}): _actions = actions;
  

@override final  String workflowId;
@override final  int menuOrder;
@override final  LocalizedText menuLabel;
@override final  String iconKey;
@override final  String rootRouteId;
@override final  ListStepDefinition step1;
@override final  ListStepDefinition step2;
 final  List<WorkflowActionDefinition> _actions;
@override List<WorkflowActionDefinition> get actions {
  if (_actions is EqualUnmodifiableListView) return _actions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_actions);
}


/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkflowDefinitionCopyWith<_WorkflowDefinition> get copyWith => __$WorkflowDefinitionCopyWithImpl<_WorkflowDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkflowDefinition&&(identical(other.workflowId, workflowId) || other.workflowId == workflowId)&&(identical(other.menuOrder, menuOrder) || other.menuOrder == menuOrder)&&(identical(other.menuLabel, menuLabel) || other.menuLabel == menuLabel)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.rootRouteId, rootRouteId) || other.rootRouteId == rootRouteId)&&(identical(other.step1, step1) || other.step1 == step1)&&(identical(other.step2, step2) || other.step2 == step2)&&const DeepCollectionEquality().equals(other.actions, _actions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,workflowId,menuOrder,menuLabel,iconKey,rootRouteId,step1,step2,const DeepCollectionEquality().hash(_actions));
}

@override
String toString() {
    return 'WorkflowDefinition(workflowId: $workflowId, menuOrder: $menuOrder, menuLabel: $menuLabel, iconKey: $iconKey, rootRouteId: $rootRouteId, step1: $step1, step2: $step2, actions: $actions)';
}


}

/// @nodoc
abstract mixin class _$WorkflowDefinitionCopyWith<$Res> implements $WorkflowDefinitionCopyWith<$Res> {
  factory _$WorkflowDefinitionCopyWith(_WorkflowDefinition value, $Res Function(_WorkflowDefinition) _then) = __$WorkflowDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String workflowId, int menuOrder, LocalizedText menuLabel, String iconKey, String rootRouteId, ListStepDefinition step1, ListStepDefinition step2, List<WorkflowActionDefinition> actions
});


@override $LocalizedTextCopyWith<$Res> get menuLabel;@override $ListStepDefinitionCopyWith<$Res> get step1;@override $ListStepDefinitionCopyWith<$Res> get step2;

}
/// @nodoc
class __$WorkflowDefinitionCopyWithImpl<$Res>
    implements _$WorkflowDefinitionCopyWith<$Res> {
  __$WorkflowDefinitionCopyWithImpl(this._self, this._then);

  final _WorkflowDefinition _self;
  final $Res Function(_WorkflowDefinition) _then;

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workflowId = null,Object? menuOrder = null,Object? menuLabel = null,Object? iconKey = null,Object? rootRouteId = null,Object? step1 = null,Object? step2 = null,Object? actions = null,}) {
  return _then(_WorkflowDefinition(
workflowId: null == workflowId ? _self.workflowId : workflowId // ignore: cast_nullable_to_non_nullable
as String,menuOrder: null == menuOrder ? _self.menuOrder : menuOrder // ignore: cast_nullable_to_non_nullable
as int,menuLabel: null == menuLabel ? _self.menuLabel : menuLabel // ignore: cast_nullable_to_non_nullable
as LocalizedText,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,rootRouteId: null == rootRouteId ? _self.rootRouteId : rootRouteId // ignore: cast_nullable_to_non_nullable
as String,step1: null == step1 ? _self.step1 : step1 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,step2: null == step2 ? _self.step2 : step2 // ignore: cast_nullable_to_non_nullable
as ListStepDefinition,actions: null == actions ? _self._actions : actions // ignore: cast_nullable_to_non_nullable
as List<WorkflowActionDefinition>,
  ));
}

/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedTextCopyWith<$Res> get menuLabel {
  
  return $LocalizedTextCopyWith<$Res>(_self.menuLabel, (value) {
    return _then(_self.copyWith(menuLabel: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step1 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step1, (value) {
    return _then(_self.copyWith(step1: value));
  });
}/// Create a copy of WorkflowDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<$Res> get step2 {
  
  return $ListStepDefinitionCopyWith<$Res>(_self.step2, (value) {
    return _then(_self.copyWith(step2: value));
  });
}
}

/// @nodoc
mixin _$RouteDefinition {

 String get routeId; String get screenId; String get path; RoutePresentation get presentation; RouteScope get scope; String? get parentRouteId;
/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RouteDefinitionCopyWith<RouteDefinition> get copyWith => _$RouteDefinitionCopyWithImpl<RouteDefinition>(this as RouteDefinition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RouteDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RouteDefinition&&(identical(other.routeId, _this.routeId) || other.routeId == _this.routeId)&&(identical(other.screenId, _this.screenId) || other.screenId == _this.screenId)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.presentation, _this.presentation) || other.presentation == _this.presentation)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.parentRouteId, _this.parentRouteId) || other.parentRouteId == _this.parentRouteId));
}


@override
int get hashCode {
  final _this = this as RouteDefinition;
  return Object.hash(runtimeType,_this.routeId,_this.screenId,_this.path,_this.presentation,_this.scope,_this.parentRouteId);
}

@override
String toString() {
  final _this = this as RouteDefinition;
  return 'RouteDefinition(routeId: ${_this.routeId}, screenId: ${_this.screenId}, path: ${_this.path}, presentation: ${_this.presentation}, scope: ${_this.scope}, parentRouteId: ${_this.parentRouteId})';
}


}

/// @nodoc
abstract mixin class $RouteDefinitionCopyWith<$Res>  {
  factory $RouteDefinitionCopyWith(RouteDefinition value, $Res Function(RouteDefinition) _then) = _$RouteDefinitionCopyWithImpl;
@useResult
$Res call({
 String routeId, String screenId, String path, RoutePresentation presentation, RouteScope scope, String? parentRouteId
});




}
/// @nodoc
class _$RouteDefinitionCopyWithImpl<$Res>
    implements $RouteDefinitionCopyWith<$Res> {
  _$RouteDefinitionCopyWithImpl(this._self, this._then);

  final RouteDefinition _self;
  final $Res Function(RouteDefinition) _then;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? routeId = null,Object? screenId = null,Object? path = null,Object? presentation = null,Object? scope = null,Object? parentRouteId = freezed,}) {
  return _then(RouteDefinition(
routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as String,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,presentation: null == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as RoutePresentation,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RouteScope,parentRouteId: freezed == parentRouteId ? _self.parentRouteId : parentRouteId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RouteDefinition].
extension RouteDefinitionPatterns on RouteDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RouteDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RouteDefinition value)  $default,){
final _that = this;
switch (_that) {
case _RouteDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RouteDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String routeId,  String screenId,  String path,  RoutePresentation presentation,  RouteScope scope,  String? parentRouteId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
return $default(_that.routeId,_that.screenId,_that.path,_that.presentation,_that.scope,_that.parentRouteId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String routeId,  String screenId,  String path,  RoutePresentation presentation,  RouteScope scope,  String? parentRouteId)  $default,) {final _that = this;
switch (_that) {
case _RouteDefinition():
return $default(_that.routeId,_that.screenId,_that.path,_that.presentation,_that.scope,_that.parentRouteId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String routeId,  String screenId,  String path,  RoutePresentation presentation,  RouteScope scope,  String? parentRouteId)?  $default,) {final _that = this;
switch (_that) {
case _RouteDefinition() when $default != null:
return $default(_that.routeId,_that.screenId,_that.path,_that.presentation,_that.scope,_that.parentRouteId);case _:
  return null;

}
}

}

/// @nodoc


class _RouteDefinition implements RouteDefinition {
  const _RouteDefinition({required this.routeId, required this.screenId, required this.path, required this.presentation, required this.scope, this.parentRouteId});
  

@override final  String routeId;
@override final  String screenId;
@override final  String path;
@override final  RoutePresentation presentation;
@override final  RouteScope scope;
@override final  String? parentRouteId;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RouteDefinitionCopyWith<_RouteDefinition> get copyWith => __$RouteDefinitionCopyWithImpl<_RouteDefinition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RouteDefinition&&(identical(other.routeId, routeId) || other.routeId == routeId)&&(identical(other.screenId, screenId) || other.screenId == screenId)&&(identical(other.path, path) || other.path == path)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.parentRouteId, parentRouteId) || other.parentRouteId == parentRouteId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,routeId,screenId,path,presentation,scope,parentRouteId);
}

@override
String toString() {
    return 'RouteDefinition(routeId: $routeId, screenId: $screenId, path: $path, presentation: $presentation, scope: $scope, parentRouteId: $parentRouteId)';
}


}

/// @nodoc
abstract mixin class _$RouteDefinitionCopyWith<$Res> implements $RouteDefinitionCopyWith<$Res> {
  factory _$RouteDefinitionCopyWith(_RouteDefinition value, $Res Function(_RouteDefinition) _then) = __$RouteDefinitionCopyWithImpl;
@override @useResult
$Res call({
 String routeId, String screenId, String path, RoutePresentation presentation, RouteScope scope, String? parentRouteId
});




}
/// @nodoc
class __$RouteDefinitionCopyWithImpl<$Res>
    implements _$RouteDefinitionCopyWith<$Res> {
  __$RouteDefinitionCopyWithImpl(this._self, this._then);

  final _RouteDefinition _self;
  final $Res Function(_RouteDefinition) _then;

/// Create a copy of RouteDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? routeId = null,Object? screenId = null,Object? path = null,Object? presentation = null,Object? scope = null,Object? parentRouteId = freezed,}) {
  return _then(_RouteDefinition(
routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as String,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,presentation: null == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as RoutePresentation,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as RouteScope,parentRouteId: freezed == parentRouteId ? _self.parentRouteId : parentRouteId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$SessionConfiguration {

 int get schemaVersion; String get configurationVersion; CurrentUser get currentUser; List<WorkflowDefinition> get workflows; List<RouteDefinition> get routes;
/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionConfigurationCopyWith<SessionConfiguration> get copyWith => _$SessionConfigurationCopyWithImpl<SessionConfiguration>(this as SessionConfiguration, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SessionConfiguration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionConfiguration&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.configurationVersion, _this.configurationVersion) || other.configurationVersion == _this.configurationVersion)&&(identical(other.currentUser, _this.currentUser) || other.currentUser == _this.currentUser)&&const DeepCollectionEquality().equals(other.workflows, _this.workflows)&&const DeepCollectionEquality().equals(other.routes, _this.routes));
}


@override
int get hashCode {
  final _this = this as SessionConfiguration;
  return Object.hash(runtimeType,_this.schemaVersion,_this.configurationVersion,_this.currentUser,const DeepCollectionEquality().hash(_this.workflows),const DeepCollectionEquality().hash(_this.routes));
}

@override
String toString() {
  final _this = this as SessionConfiguration;
  return 'SessionConfiguration(schemaVersion: ${_this.schemaVersion}, configurationVersion: ${_this.configurationVersion}, currentUser: ${_this.currentUser}, workflows: ${_this.workflows}, routes: ${_this.routes})';
}


}

/// @nodoc
abstract mixin class $SessionConfigurationCopyWith<$Res>  {
  factory $SessionConfigurationCopyWith(SessionConfiguration value, $Res Function(SessionConfiguration) _then) = _$SessionConfigurationCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, String configurationVersion, CurrentUser currentUser, List<WorkflowDefinition> workflows, List<RouteDefinition> routes
});


$CurrentUserCopyWith<$Res> get currentUser;

}
/// @nodoc
class _$SessionConfigurationCopyWithImpl<$Res>
    implements $SessionConfigurationCopyWith<$Res> {
  _$SessionConfigurationCopyWithImpl(this._self, this._then);

  final SessionConfiguration _self;
  final $Res Function(SessionConfiguration) _then;

/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? configurationVersion = null,Object? currentUser = null,Object? workflows = null,Object? routes = null,}) {
  return _then(SessionConfiguration(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,currentUser: null == currentUser ? _self.currentUser : currentUser // ignore: cast_nullable_to_non_nullable
as CurrentUser,workflows: null == workflows ? _self.workflows : workflows // ignore: cast_nullable_to_non_nullable
as List<WorkflowDefinition>,routes: null == routes ? _self.routes : routes // ignore: cast_nullable_to_non_nullable
as List<RouteDefinition>,
  ));
}
/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentUserCopyWith<$Res> get currentUser {
  
  return $CurrentUserCopyWith<$Res>(_self.currentUser, (value) {
    return _then(_self.copyWith(currentUser: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionConfiguration].
extension SessionConfigurationPatterns on SessionConfiguration {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionConfiguration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionConfiguration value)  $default,){
final _that = this;
switch (_that) {
case _SessionConfiguration():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionConfiguration value)?  $default,){
final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  String configurationVersion,  CurrentUser currentUser,  List<WorkflowDefinition> workflows,  List<RouteDefinition> routes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
return $default(_that.schemaVersion,_that.configurationVersion,_that.currentUser,_that.workflows,_that.routes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  String configurationVersion,  CurrentUser currentUser,  List<WorkflowDefinition> workflows,  List<RouteDefinition> routes)  $default,) {final _that = this;
switch (_that) {
case _SessionConfiguration():
return $default(_that.schemaVersion,_that.configurationVersion,_that.currentUser,_that.workflows,_that.routes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  String configurationVersion,  CurrentUser currentUser,  List<WorkflowDefinition> workflows,  List<RouteDefinition> routes)?  $default,) {final _that = this;
switch (_that) {
case _SessionConfiguration() when $default != null:
return $default(_that.schemaVersion,_that.configurationVersion,_that.currentUser,_that.workflows,_that.routes);case _:
  return null;

}
}

}

/// @nodoc


class _SessionConfiguration extends SessionConfiguration {
  const _SessionConfiguration({required this.schemaVersion, required this.configurationVersion, required this.currentUser, required  List<WorkflowDefinition> workflows, required  List<RouteDefinition> routes}): _workflows = workflows,_routes = routes,super._();
  

@override final  int schemaVersion;
@override final  String configurationVersion;
@override final  CurrentUser currentUser;
 final  List<WorkflowDefinition> _workflows;
@override List<WorkflowDefinition> get workflows {
  if (_workflows is EqualUnmodifiableListView) return _workflows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workflows);
}

 final  List<RouteDefinition> _routes;
@override List<RouteDefinition> get routes {
  if (_routes is EqualUnmodifiableListView) return _routes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_routes);
}


/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionConfigurationCopyWith<_SessionConfiguration> get copyWith => __$SessionConfigurationCopyWithImpl<_SessionConfiguration>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionConfiguration&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.configurationVersion, configurationVersion) || other.configurationVersion == configurationVersion)&&(identical(other.currentUser, currentUser) || other.currentUser == currentUser)&&const DeepCollectionEquality().equals(other.workflows, _workflows)&&const DeepCollectionEquality().equals(other.routes, _routes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,configurationVersion,currentUser,const DeepCollectionEquality().hash(_workflows),const DeepCollectionEquality().hash(_routes));
}

@override
String toString() {
    return 'SessionConfiguration(schemaVersion: $schemaVersion, configurationVersion: $configurationVersion, currentUser: $currentUser, workflows: $workflows, routes: $routes)';
}


}

/// @nodoc
abstract mixin class _$SessionConfigurationCopyWith<$Res> implements $SessionConfigurationCopyWith<$Res> {
  factory _$SessionConfigurationCopyWith(_SessionConfiguration value, $Res Function(_SessionConfiguration) _then) = __$SessionConfigurationCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, String configurationVersion, CurrentUser currentUser, List<WorkflowDefinition> workflows, List<RouteDefinition> routes
});


@override $CurrentUserCopyWith<$Res> get currentUser;

}
/// @nodoc
class __$SessionConfigurationCopyWithImpl<$Res>
    implements _$SessionConfigurationCopyWith<$Res> {
  __$SessionConfigurationCopyWithImpl(this._self, this._then);

  final _SessionConfiguration _self;
  final $Res Function(_SessionConfiguration) _then;

/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? configurationVersion = null,Object? currentUser = null,Object? workflows = null,Object? routes = null,}) {
  return _then(_SessionConfiguration(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,configurationVersion: null == configurationVersion ? _self.configurationVersion : configurationVersion // ignore: cast_nullable_to_non_nullable
as String,currentUser: null == currentUser ? _self.currentUser : currentUser // ignore: cast_nullable_to_non_nullable
as CurrentUser,workflows: null == workflows ? _self._workflows : workflows // ignore: cast_nullable_to_non_nullable
as List<WorkflowDefinition>,routes: null == routes ? _self._routes : routes // ignore: cast_nullable_to_non_nullable
as List<RouteDefinition>,
  ));
}

/// Create a copy of SessionConfiguration
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CurrentUserCopyWith<$Res> get currentUser {
  
  return $CurrentUserCopyWith<$Res>(_self.currentUser, (value) {
    return _then(_self.copyWith(currentUser: value));
  });
}
}

/// @nodoc
mixin _$Step1Item {

 String get itemId; String get title; String get subtitle; String get status;
/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Step1ItemCopyWith<Step1Item> get copyWith => _$Step1ItemCopyWithImpl<Step1Item>(this as Step1Item, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Step1Item;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Step1Item&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as Step1Item;
  return Object.hash(runtimeType,_this.itemId,_this.title,_this.subtitle,_this.status);
}

@override
String toString() {
  final _this = this as Step1Item;
  return 'Step1Item(itemId: ${_this.itemId}, title: ${_this.title}, subtitle: ${_this.subtitle}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $Step1ItemCopyWith<$Res>  {
  factory $Step1ItemCopyWith(Step1Item value, $Res Function(Step1Item) _then) = _$Step1ItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String title, String subtitle, String status
});




}
/// @nodoc
class _$Step1ItemCopyWithImpl<$Res>
    implements $Step1ItemCopyWith<$Res> {
  _$Step1ItemCopyWithImpl(this._self, this._then);

  final Step1Item _self;
  final $Res Function(Step1Item) _then;

/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? title = null,Object? subtitle = null,Object? status = null,}) {
  return _then(Step1Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Step1Item].
extension Step1ItemPatterns on Step1Item {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Step1Item value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Step1Item value)  $default,){
final _that = this;
switch (_that) {
case _Step1Item():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Step1Item value)?  $default,){
final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String title,  String subtitle,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
return $default(_that.itemId,_that.title,_that.subtitle,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String title,  String subtitle,  String status)  $default,) {final _that = this;
switch (_that) {
case _Step1Item():
return $default(_that.itemId,_that.title,_that.subtitle,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String title,  String subtitle,  String status)?  $default,) {final _that = this;
switch (_that) {
case _Step1Item() when $default != null:
return $default(_that.itemId,_that.title,_that.subtitle,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _Step1Item implements Step1Item {
  const _Step1Item({required this.itemId, required this.title, required this.subtitle, required this.status});
  

@override final  String itemId;
@override final  String title;
@override final  String subtitle;
@override final  String status;

/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Step1ItemCopyWith<_Step1Item> get copyWith => __$Step1ItemCopyWithImpl<_Step1Item>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Step1Item&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemId,title,subtitle,status);
}

@override
String toString() {
    return 'Step1Item(itemId: $itemId, title: $title, subtitle: $subtitle, status: $status)';
}


}

/// @nodoc
abstract mixin class _$Step1ItemCopyWith<$Res> implements $Step1ItemCopyWith<$Res> {
  factory _$Step1ItemCopyWith(_Step1Item value, $Res Function(_Step1Item) _then) = __$Step1ItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String title, String subtitle, String status
});




}
/// @nodoc
class __$Step1ItemCopyWithImpl<$Res>
    implements _$Step1ItemCopyWith<$Res> {
  __$Step1ItemCopyWithImpl(this._self, this._then);

  final _Step1Item _self;
  final $Res Function(_Step1Item) _then;

/// Create a copy of Step1Item
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? title = null,Object? subtitle = null,Object? status = null,}) {
  return _then(_Step1Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Step2Item {

 String get itemId; String get title; String get subtitle; num get quantity; String get unit; String get status;
/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Step2ItemCopyWith<Step2Item> get copyWith => _$Step2ItemCopyWithImpl<Step2Item>(this as Step2Item, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Step2Item;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Step2Item&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as Step2Item;
  return Object.hash(runtimeType,_this.itemId,_this.title,_this.subtitle,_this.quantity,_this.unit,_this.status);
}

@override
String toString() {
  final _this = this as Step2Item;
  return 'Step2Item(itemId: ${_this.itemId}, title: ${_this.title}, subtitle: ${_this.subtitle}, quantity: ${_this.quantity}, unit: ${_this.unit}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $Step2ItemCopyWith<$Res>  {
  factory $Step2ItemCopyWith(Step2Item value, $Res Function(Step2Item) _then) = _$Step2ItemCopyWithImpl;
@useResult
$Res call({
 String itemId, String title, String subtitle, num quantity, String unit, String status
});




}
/// @nodoc
class _$Step2ItemCopyWithImpl<$Res>
    implements $Step2ItemCopyWith<$Res> {
  _$Step2ItemCopyWithImpl(this._self, this._then);

  final Step2Item _self;
  final $Res Function(Step2Item) _then;

/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? itemId = null,Object? title = null,Object? subtitle = null,Object? quantity = null,Object? unit = null,Object? status = null,}) {
  return _then(Step2Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Step2Item].
extension Step2ItemPatterns on Step2Item {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Step2Item value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Step2Item value)  $default,){
final _that = this;
switch (_that) {
case _Step2Item():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Step2Item value)?  $default,){
final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String itemId,  String title,  String subtitle,  num quantity,  String unit,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
return $default(_that.itemId,_that.title,_that.subtitle,_that.quantity,_that.unit,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String itemId,  String title,  String subtitle,  num quantity,  String unit,  String status)  $default,) {final _that = this;
switch (_that) {
case _Step2Item():
return $default(_that.itemId,_that.title,_that.subtitle,_that.quantity,_that.unit,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String itemId,  String title,  String subtitle,  num quantity,  String unit,  String status)?  $default,) {final _that = this;
switch (_that) {
case _Step2Item() when $default != null:
return $default(_that.itemId,_that.title,_that.subtitle,_that.quantity,_that.unit,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _Step2Item implements Step2Item {
  const _Step2Item({required this.itemId, required this.title, required this.subtitle, required this.quantity, required this.unit, required this.status});
  

@override final  String itemId;
@override final  String title;
@override final  String subtitle;
@override final  num quantity;
@override final  String unit;
@override final  String status;

/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$Step2ItemCopyWith<_Step2Item> get copyWith => __$Step2ItemCopyWithImpl<_Step2Item>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Step2Item&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,itemId,title,subtitle,quantity,unit,status);
}

@override
String toString() {
    return 'Step2Item(itemId: $itemId, title: $title, subtitle: $subtitle, quantity: $quantity, unit: $unit, status: $status)';
}


}

/// @nodoc
abstract mixin class _$Step2ItemCopyWith<$Res> implements $Step2ItemCopyWith<$Res> {
  factory _$Step2ItemCopyWith(_Step2Item value, $Res Function(_Step2Item) _then) = __$Step2ItemCopyWithImpl;
@override @useResult
$Res call({
 String itemId, String title, String subtitle, num quantity, String unit, String status
});




}
/// @nodoc
class __$Step2ItemCopyWithImpl<$Res>
    implements _$Step2ItemCopyWith<$Res> {
  __$Step2ItemCopyWithImpl(this._self, this._then);

  final _Step2Item _self;
  final $Res Function(_Step2Item) _then;

/// Create a copy of Step2Item
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? itemId = null,Object? title = null,Object? subtitle = null,Object? quantity = null,Object? unit = null,Object? status = null,}) {
  return _then(_Step2Item(
itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as num,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
