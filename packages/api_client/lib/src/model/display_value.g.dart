// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'display_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DisplayValue extends DisplayValue {
  @override
  final String fieldId;
  @override
  final LocalizedText label;
  @override
  final String value;

  factory _$DisplayValue([void Function(DisplayValueBuilder)? updates]) =>
      (DisplayValueBuilder()..update(updates))._build();

  _$DisplayValue._({required this.fieldId, required this.label, required this.value}) : super._();
  @override
  DisplayValue rebuild(void Function(DisplayValueBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  DisplayValueBuilder toBuilder() => DisplayValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DisplayValue && fieldId == other.fieldId && label == other.label && value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fieldId.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DisplayValue')
          ..add('fieldId', fieldId)
          ..add('label', label)
          ..add('value', value))
        .toString();
  }
}

class DisplayValueBuilder implements Builder<DisplayValue, DisplayValueBuilder> {
  _$DisplayValue? _$v;

  String? _fieldId;
  String? get fieldId => _$this._fieldId;
  set fieldId(String? fieldId) => _$this._fieldId = fieldId;

  LocalizedTextBuilder? _label;
  LocalizedTextBuilder get label => _$this._label ??= LocalizedTextBuilder();
  set label(LocalizedTextBuilder? label) => _$this._label = label;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  DisplayValueBuilder() {
    DisplayValue._defaults(this);
  }

  DisplayValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fieldId = $v.fieldId;
      _label = $v.label.toBuilder();
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DisplayValue other) {
    _$v = other as _$DisplayValue;
  }

  @override
  void update(void Function(DisplayValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DisplayValue build() => _build();

  _$DisplayValue _build() {
    _$DisplayValue _$result;
    try {
      _$result =
          _$v ??
          _$DisplayValue._(
            fieldId: BuiltValueNullFieldError.checkNotNull(fieldId, r'DisplayValue', 'fieldId'),
            label: label.build(),
            value: BuiltValueNullFieldError.checkNotNull(value, r'DisplayValue', 'value'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'label';
        label.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'DisplayValue', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
