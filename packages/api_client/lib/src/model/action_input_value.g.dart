// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_input_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActionInputValue extends ActionInputValue {
  @override
  final OneOf oneOf;

  factory _$ActionInputValue([void Function(ActionInputValueBuilder)? updates]) =>
      (ActionInputValueBuilder()..update(updates))._build();

  _$ActionInputValue._({required this.oneOf}) : super._();
  @override
  ActionInputValue rebuild(void Function(ActionInputValueBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ActionInputValueBuilder toBuilder() => ActionInputValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionInputValue && oneOf == other.oneOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, oneOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionInputValue')..add('oneOf', oneOf)).toString();
  }
}

class ActionInputValueBuilder implements Builder<ActionInputValue, ActionInputValueBuilder> {
  _$ActionInputValue? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  ActionInputValueBuilder() {
    ActionInputValue._defaults(this);
  }

  ActionInputValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionInputValue other) {
    _$v = other as _$ActionInputValue;
  }

  @override
  void update(void Function(ActionInputValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionInputValue build() => _build();

  _$ActionInputValue _build() {
    final _$result =
        _$v ?? _$ActionInputValue._(oneOf: BuiltValueNullFieldError.checkNotNull(oneOf, r'ActionInputValue', 'oneOf'));
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
