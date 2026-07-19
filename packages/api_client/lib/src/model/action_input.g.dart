// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_input.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActionInput extends ActionInput {
  @override
  final String fieldId;
  @override
  final ActionInputValue value;

  factory _$ActionInput([void Function(ActionInputBuilder)? updates]) =>
      (ActionInputBuilder()..update(updates))._build();

  _$ActionInput._({required this.fieldId, required this.value}) : super._();
  @override
  ActionInput rebuild(void Function(ActionInputBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ActionInputBuilder toBuilder() => ActionInputBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionInput && fieldId == other.fieldId && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fieldId.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionInput')
          ..add('fieldId', fieldId)
          ..add('value', value))
        .toString();
  }
}

class ActionInputBuilder implements Builder<ActionInput, ActionInputBuilder> {
  _$ActionInput? _$v;

  String? _fieldId;
  String? get fieldId => _$this._fieldId;
  set fieldId(String? fieldId) => _$this._fieldId = fieldId;

  ActionInputValueBuilder? _value;
  ActionInputValueBuilder get value => _$this._value ??= ActionInputValueBuilder();
  set value(ActionInputValueBuilder? value) => _$this._value = value;

  ActionInputBuilder() {
    ActionInput._defaults(this);
  }

  ActionInputBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fieldId = $v.fieldId;
      _value = $v.value.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionInput other) {
    _$v = other as _$ActionInput;
  }

  @override
  void update(void Function(ActionInputBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionInput build() => _build();

  _$ActionInput _build() {
    _$ActionInput _$result;
    try {
      _$result =
          _$v ??
          _$ActionInput._(
            fieldId: BuiltValueNullFieldError.checkNotNull(fieldId, r'ActionInput', 'fieldId'),
            value: value.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'value';
        value.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ActionInput', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
