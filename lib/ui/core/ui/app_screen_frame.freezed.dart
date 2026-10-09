// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_screen_frame.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppScreenLoading {

 ds.SemanticId get semanticId; String? get semanticsLabel;



@override
bool operator ==(Object other) {
  final _this = this as AppScreenLoading;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppScreenLoading&&(identical(other.semanticId, _this.semanticId) || other.semanticId == _this.semanticId)&&(identical(other.semanticsLabel, _this.semanticsLabel) || other.semanticsLabel == _this.semanticsLabel));
}


@override
int get hashCode {
  final _this = this as AppScreenLoading;
  return Object.hash(runtimeType,_this.semanticId,_this.semanticsLabel);
}

@override
String toString() {
  final _this = this as AppScreenLoading;
  return 'AppScreenLoading(semanticId: ${_this.semanticId}, semanticsLabel: ${_this.semanticsLabel})';
}


}




/// Adds pattern-matching-related methods to [AppScreenLoading].
extension AppScreenLoadingPatterns on AppScreenLoading {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppScreenLoading value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppScreenLoading() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppScreenLoading value)  $default,){
final _that = this;
switch (_that) {
case _AppScreenLoading():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppScreenLoading value)?  $default,){
final _that = this;
switch (_that) {
case _AppScreenLoading() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ds.SemanticId semanticId,  String? semanticsLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppScreenLoading() when $default != null:
return $default(_that.semanticId,_that.semanticsLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ds.SemanticId semanticId,  String? semanticsLabel)  $default,) {final _that = this;
switch (_that) {
case _AppScreenLoading():
return $default(_that.semanticId,_that.semanticsLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ds.SemanticId semanticId,  String? semanticsLabel)?  $default,) {final _that = this;
switch (_that) {
case _AppScreenLoading() when $default != null:
return $default(_that.semanticId,_that.semanticsLabel);case _:
  return null;

}
}

}

/// @nodoc


class _AppScreenLoading implements AppScreenLoading {
  const _AppScreenLoading({required this.semanticId, this.semanticsLabel});
  

@override final  ds.SemanticId semanticId;
@override final  String? semanticsLabel;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppScreenLoading&&(identical(other.semanticId, semanticId) || other.semanticId == semanticId)&&(identical(other.semanticsLabel, semanticsLabel) || other.semanticsLabel == semanticsLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,semanticId,semanticsLabel);
}

@override
String toString() {
    return 'AppScreenLoading(semanticId: $semanticId, semanticsLabel: $semanticsLabel)';
}


}




// dart format on
