// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logistics_masters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogisticsMasters {


/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogisticsMastersCopyWith<LogisticsMasters> get copyWith => _$LogisticsMastersCopyWithImpl<LogisticsMasters>(this as LogisticsMasters, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogisticsMasters;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogisticsMasters&&const DeepCollectionEquality().equals(other.organizations, _this.organizations)&&const DeepCollectionEquality().equals(other.offices, _this.offices)&&const DeepCollectionEquality().equals(other.itemVariants, _this.itemVariants)&&const DeepCollectionEquality().equals(other.locations, _this.locations)&&const DeepCollectionEquality().equals(other.lots, _this.lots)&&const DeepCollectionEquality().equals(other.stockStatuses, _this.stockStatuses));
}


@override
int get hashCode {
  final _this = this as LogisticsMasters;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.organizations),const DeepCollectionEquality().hash(_this.offices),const DeepCollectionEquality().hash(_this.itemVariants),const DeepCollectionEquality().hash(_this.locations),const DeepCollectionEquality().hash(_this.lots),const DeepCollectionEquality().hash(_this.stockStatuses));
}

@override
String toString() {
  final _this = this as LogisticsMasters;
  return 'LogisticsMasters(organizations: ${_this.organizations}, offices: ${_this.offices}, itemVariants: ${_this.itemVariants}, locations: ${_this.locations}, lots: ${_this.lots}, stockStatuses: ${_this.stockStatuses})';
}


}

/// @nodoc
abstract mixin class $LogisticsMastersCopyWith<$Res>  {
  factory $LogisticsMastersCopyWith(LogisticsMasters value, $Res Function(LogisticsMasters) _then) = _$LogisticsMastersCopyWithImpl;
@useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<LogisticsOrganization> organizations,@JsonKey(required: true, disallowNullValue: true) List<LogisticsOffice> offices,@JsonKey(required: true, disallowNullValue: true) List<LogisticsItemVariant> itemVariants,@JsonKey(required: true, disallowNullValue: true) List<LogisticsNamedReference> locations,@JsonKey(required: true, disallowNullValue: true) List<LogisticsNamedReference> lots,@JsonKey(required: true, disallowNullValue: true) List<LogisticsStockStatus> stockStatuses
});




}
/// @nodoc
class _$LogisticsMastersCopyWithImpl<$Res>
    implements $LogisticsMastersCopyWith<$Res> {
  _$LogisticsMastersCopyWithImpl(this._self, this._then);

  final LogisticsMasters _self;
  final $Res Function(LogisticsMasters) _then;

/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? organizations = null,Object? offices = null,Object? itemVariants = null,Object? locations = null,Object? lots = null,Object? stockStatuses = null,}) {
  return _then(LogisticsMasters(
organizations: null == organizations ? _self.organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<LogisticsOrganization>,offices: null == offices ? _self.offices : offices // ignore: cast_nullable_to_non_nullable
as List<LogisticsOffice>,itemVariants: null == itemVariants ? _self.itemVariants : itemVariants // ignore: cast_nullable_to_non_nullable
as List<LogisticsItemVariant>,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<LogisticsNamedReference>,lots: null == lots ? _self.lots : lots // ignore: cast_nullable_to_non_nullable
as List<LogisticsNamedReference>,stockStatuses: null == stockStatuses ? _self.stockStatuses : stockStatuses // ignore: cast_nullable_to_non_nullable
as List<LogisticsStockStatus>,
  ));
}

}


/// Adds pattern-matching-related methods to [LogisticsMasters].
extension LogisticsMastersPatterns on LogisticsMasters {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogisticsMasters value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogisticsMasters value)  $default,){
final _that = this;
switch (_that) {
case _LogisticsMasters():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogisticsMasters value)?  $default,){
final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsOrganization> organizations, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsOffice> offices, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsItemVariant> itemVariants, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsNamedReference> locations, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsNamedReference> lots, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsStockStatus> stockStatuses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
return $default(_that.organizations,_that.offices,_that.itemVariants,_that.locations,_that.lots,_that.stockStatuses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsOrganization> organizations, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsOffice> offices, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsItemVariant> itemVariants, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsNamedReference> locations, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsNamedReference> lots, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsStockStatus> stockStatuses)  $default,) {final _that = this;
switch (_that) {
case _LogisticsMasters():
return $default(_that.organizations,_that.offices,_that.itemVariants,_that.locations,_that.lots,_that.stockStatuses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(required: true, disallowNullValue: true)  List<LogisticsOrganization> organizations, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsOffice> offices, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsItemVariant> itemVariants, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsNamedReference> locations, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsNamedReference> lots, @JsonKey(required: true, disallowNullValue: true)  List<LogisticsStockStatus> stockStatuses)?  $default,) {final _that = this;
switch (_that) {
case _LogisticsMasters() when $default != null:
return $default(_that.organizations,_that.offices,_that.itemVariants,_that.locations,_that.lots,_that.stockStatuses);case _:
  return null;

}
}

}

/// @nodoc


class _LogisticsMasters extends LogisticsMasters {
  const _LogisticsMasters({@JsonKey(required: true, disallowNullValue: true) required  List<LogisticsOrganization> organizations, @JsonKey(required: true, disallowNullValue: true) required  List<LogisticsOffice> offices, @JsonKey(required: true, disallowNullValue: true) required  List<LogisticsItemVariant> itemVariants, @JsonKey(required: true, disallowNullValue: true) required  List<LogisticsNamedReference> locations, @JsonKey(required: true, disallowNullValue: true) required  List<LogisticsNamedReference> lots, @JsonKey(required: true, disallowNullValue: true) required  List<LogisticsStockStatus> stockStatuses}): _organizations = organizations,_offices = offices,_itemVariants = itemVariants,_locations = locations,_lots = lots,_stockStatuses = stockStatuses,super(organizations: organizations, offices: offices, itemVariants: itemVariants, locations: locations, lots: lots, stockStatuses: stockStatuses);
  

 final  List<LogisticsOrganization> _organizations;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsOrganization> get organizations {
  if (_organizations is EqualUnmodifiableListView) return _organizations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_organizations);
}

 final  List<LogisticsOffice> _offices;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsOffice> get offices {
  if (_offices is EqualUnmodifiableListView) return _offices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offices);
}

 final  List<LogisticsItemVariant> _itemVariants;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsItemVariant> get itemVariants {
  if (_itemVariants is EqualUnmodifiableListView) return _itemVariants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemVariants);
}

 final  List<LogisticsNamedReference> _locations;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsNamedReference> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}

 final  List<LogisticsNamedReference> _lots;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsNamedReference> get lots {
  if (_lots is EqualUnmodifiableListView) return _lots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lots);
}

 final  List<LogisticsStockStatus> _stockStatuses;
@override@JsonKey(required: true, disallowNullValue: true) List<LogisticsStockStatus> get stockStatuses {
  if (_stockStatuses is EqualUnmodifiableListView) return _stockStatuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stockStatuses);
}


/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogisticsMastersCopyWith<_LogisticsMasters> get copyWith => __$LogisticsMastersCopyWithImpl<_LogisticsMasters>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogisticsMasters&&const DeepCollectionEquality().equals(other.organizations, _organizations)&&const DeepCollectionEquality().equals(other.offices, _offices)&&const DeepCollectionEquality().equals(other.itemVariants, _itemVariants)&&const DeepCollectionEquality().equals(other.locations, _locations)&&const DeepCollectionEquality().equals(other.lots, _lots)&&const DeepCollectionEquality().equals(other.stockStatuses, _stockStatuses));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_organizations),const DeepCollectionEquality().hash(_offices),const DeepCollectionEquality().hash(_itemVariants),const DeepCollectionEquality().hash(_locations),const DeepCollectionEquality().hash(_lots),const DeepCollectionEquality().hash(_stockStatuses));
}

@override
String toString() {
    return 'LogisticsMasters(organizations: $organizations, offices: $offices, itemVariants: $itemVariants, locations: $locations, lots: $lots, stockStatuses: $stockStatuses)';
}


}

/// @nodoc
abstract mixin class _$LogisticsMastersCopyWith<$Res> implements $LogisticsMastersCopyWith<$Res> {
  factory _$LogisticsMastersCopyWith(_LogisticsMasters value, $Res Function(_LogisticsMasters) _then) = __$LogisticsMastersCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(required: true, disallowNullValue: true) List<LogisticsOrganization> organizations,@JsonKey(required: true, disallowNullValue: true) List<LogisticsOffice> offices,@JsonKey(required: true, disallowNullValue: true) List<LogisticsItemVariant> itemVariants,@JsonKey(required: true, disallowNullValue: true) List<LogisticsNamedReference> locations,@JsonKey(required: true, disallowNullValue: true) List<LogisticsNamedReference> lots,@JsonKey(required: true, disallowNullValue: true) List<LogisticsStockStatus> stockStatuses
});




}
/// @nodoc
class __$LogisticsMastersCopyWithImpl<$Res>
    implements _$LogisticsMastersCopyWith<$Res> {
  __$LogisticsMastersCopyWithImpl(this._self, this._then);

  final _LogisticsMasters _self;
  final $Res Function(_LogisticsMasters) _then;

/// Create a copy of LogisticsMasters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? organizations = null,Object? offices = null,Object? itemVariants = null,Object? locations = null,Object? lots = null,Object? stockStatuses = null,}) {
  return _then(_LogisticsMasters(
organizations: null == organizations ? _self._organizations : organizations // ignore: cast_nullable_to_non_nullable
as List<LogisticsOrganization>,offices: null == offices ? _self._offices : offices // ignore: cast_nullable_to_non_nullable
as List<LogisticsOffice>,itemVariants: null == itemVariants ? _self._itemVariants : itemVariants // ignore: cast_nullable_to_non_nullable
as List<LogisticsItemVariant>,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<LogisticsNamedReference>,lots: null == lots ? _self._lots : lots // ignore: cast_nullable_to_non_nullable
as List<LogisticsNamedReference>,stockStatuses: null == stockStatuses ? _self._stockStatuses : stockStatuses // ignore: cast_nullable_to_non_nullable
as List<LogisticsStockStatus>,
  ));
}


}

// dart format on
