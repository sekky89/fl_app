// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_step_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListStepDefinition {

 ListStepDefinitionStepId get stepId; TechnicalId get screenId; TechnicalId get routeId; LocalizedText get title; List<TechnicalId>? get filterIds;
/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListStepDefinitionCopyWith<ListStepDefinition> get copyWith => _$ListStepDefinitionCopyWithImpl<ListStepDefinition>(this as ListStepDefinition, _$identity);

  /// Serializes this ListStepDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListStepDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListStepDefinition&&(identical(other.stepId, _this.stepId) || other.stepId == _this.stepId)&&(identical(other.screenId, _this.screenId) || other.screenId == _this.screenId)&&(identical(other.routeId, _this.routeId) || other.routeId == _this.routeId)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.filterIds, _this.filterIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListStepDefinition;
  return Object.hash(runtimeType,_this.stepId,_this.screenId,_this.routeId,_this.title,const DeepCollectionEquality().hash(_this.filterIds));
}

@override
String toString() {
  final _this = this as ListStepDefinition;
  return 'ListStepDefinition(stepId: ${_this.stepId}, screenId: ${_this.screenId}, routeId: ${_this.routeId}, title: ${_this.title}, filterIds: ${_this.filterIds})';
}


}

/// @nodoc
abstract mixin class $ListStepDefinitionCopyWith<$Res>  {
  factory $ListStepDefinitionCopyWith(ListStepDefinition value, $Res Function(ListStepDefinition) _then) = _$ListStepDefinitionCopyWithImpl;
@useResult
$Res call({
 ListStepDefinitionStepId stepId, TechnicalId screenId, TechnicalId routeId, LocalizedText title, List<TechnicalId>? filterIds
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
@pragma('vm:prefer-inline') @override $Res call({Object? stepId = null,Object? screenId = null,Object? routeId = null,Object? title = null,Object? filterIds = freezed,}) {
  return _then(ListStepDefinition(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as ListStepDefinitionStepId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,filterIds: freezed == filterIds ? _self.filterIds : filterIds // ignore: cast_nullable_to_non_nullable
as List<TechnicalId>?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ListStepDefinitionStepId stepId,  TechnicalId screenId,  TechnicalId routeId,  LocalizedText title,  List<TechnicalId>? filterIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListStepDefinition() when $default != null:
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title,_that.filterIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ListStepDefinitionStepId stepId,  TechnicalId screenId,  TechnicalId routeId,  LocalizedText title,  List<TechnicalId>? filterIds)  $default,) {final _that = this;
switch (_that) {
case _ListStepDefinition():
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title,_that.filterIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ListStepDefinitionStepId stepId,  TechnicalId screenId,  TechnicalId routeId,  LocalizedText title,  List<TechnicalId>? filterIds)?  $default,) {final _that = this;
switch (_that) {
case _ListStepDefinition() when $default != null:
return $default(_that.stepId,_that.screenId,_that.routeId,_that.title,_that.filterIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListStepDefinition implements ListStepDefinition {
  const _ListStepDefinition({required this.stepId, required this.screenId, required this.routeId, required this.title,  List<TechnicalId>? filterIds}): _filterIds = filterIds;
  factory _ListStepDefinition.fromJson(Map<String, dynamic> json) => _$ListStepDefinitionFromJson(json);

@override final  ListStepDefinitionStepId stepId;
@override final  TechnicalId screenId;
@override final  TechnicalId routeId;
@override final  LocalizedText title;
 final  List<TechnicalId>? _filterIds;
@override List<TechnicalId>? get filterIds {
  final value = _filterIds;
  if (value == null) return null;
  if (_filterIds is EqualUnmodifiableListView) return _filterIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ListStepDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListStepDefinitionCopyWith<_ListStepDefinition> get copyWith => __$ListStepDefinitionCopyWithImpl<_ListStepDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListStepDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListStepDefinition&&(identical(other.stepId, stepId) || other.stepId == stepId)&&(identical(other.screenId, screenId) || other.screenId == screenId)&&(identical(other.routeId, routeId) || other.routeId == routeId)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.filterIds, _filterIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,stepId,screenId,routeId,title,const DeepCollectionEquality().hash(_filterIds));
}

@override
String toString() {
    return 'ListStepDefinition(stepId: $stepId, screenId: $screenId, routeId: $routeId, title: $title, filterIds: $filterIds)';
}


}

/// @nodoc
abstract mixin class _$ListStepDefinitionCopyWith<$Res> implements $ListStepDefinitionCopyWith<$Res> {
  factory _$ListStepDefinitionCopyWith(_ListStepDefinition value, $Res Function(_ListStepDefinition) _then) = __$ListStepDefinitionCopyWithImpl;
@override @useResult
$Res call({
 ListStepDefinitionStepId stepId, TechnicalId screenId, TechnicalId routeId, LocalizedText title, List<TechnicalId>? filterIds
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
@override @pragma('vm:prefer-inline') $Res call({Object? stepId = null,Object? screenId = null,Object? routeId = null,Object? title = null,Object? filterIds = freezed,}) {
  return _then(_ListStepDefinition(
stepId: null == stepId ? _self.stepId : stepId // ignore: cast_nullable_to_non_nullable
as ListStepDefinitionStepId,screenId: null == screenId ? _self.screenId : screenId // ignore: cast_nullable_to_non_nullable
as TechnicalId,routeId: null == routeId ? _self.routeId : routeId // ignore: cast_nullable_to_non_nullable
as TechnicalId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as LocalizedText,filterIds: freezed == filterIds ? _self._filterIds : filterIds // ignore: cast_nullable_to_non_nullable
as List<TechnicalId>?,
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

// dart format on
