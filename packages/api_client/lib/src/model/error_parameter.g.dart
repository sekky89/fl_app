// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_parameter.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ErrorParameter extends ErrorParameter {
  @override
  final String name;
  @override
  final String value;

  factory _$ErrorParameter([void Function(ErrorParameterBuilder)? updates]) =>
      (ErrorParameterBuilder()..update(updates))._build();

  _$ErrorParameter._({required this.name, required this.value}) : super._();
  @override
  ErrorParameter rebuild(void Function(ErrorParameterBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ErrorParameterBuilder toBuilder() => ErrorParameterBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ErrorParameter && name == other.name && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ErrorParameter')
          ..add('name', name)
          ..add('value', value))
        .toString();
  }
}

class ErrorParameterBuilder implements Builder<ErrorParameter, ErrorParameterBuilder> {
  _$ErrorParameter? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  ErrorParameterBuilder() {
    ErrorParameter._defaults(this);
  }

  ErrorParameterBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ErrorParameter other) {
    _$v = other as _$ErrorParameter;
  }

  @override
  void update(void Function(ErrorParameterBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ErrorParameter build() => _build();

  _$ErrorParameter _build() {
    final _$result =
        _$v ??
        _$ErrorParameter._(
          name: BuiltValueNullFieldError.checkNotNull(name, r'ErrorParameter', 'name'),
          value: BuiltValueNullFieldError.checkNotNull(value, r'ErrorParameter', 'value'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
