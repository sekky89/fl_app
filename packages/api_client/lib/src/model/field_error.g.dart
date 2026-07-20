// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'field_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FieldError extends FieldError {
  @override
  final String? targetItemId;
  @override
  final String fieldId;
  @override
  final String code;
  @override
  final BuiltList<ErrorParameter> parameters;

  factory _$FieldError([void Function(FieldErrorBuilder)? updates]) => (FieldErrorBuilder()..update(updates))._build();

  _$FieldError._({this.targetItemId, required this.fieldId, required this.code, required this.parameters}) : super._();
  @override
  FieldError rebuild(void Function(FieldErrorBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  FieldErrorBuilder toBuilder() => FieldErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FieldError &&
        targetItemId == other.targetItemId &&
        fieldId == other.fieldId &&
        code == other.code &&
        parameters == other.parameters;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, targetItemId.hashCode);
    _$hash = $jc(_$hash, fieldId.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, parameters.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FieldError')
          ..add('targetItemId', targetItemId)
          ..add('fieldId', fieldId)
          ..add('code', code)
          ..add('parameters', parameters))
        .toString();
  }
}

class FieldErrorBuilder implements Builder<FieldError, FieldErrorBuilder> {
  _$FieldError? _$v;

  String? _targetItemId;
  String? get targetItemId => _$this._targetItemId;
  set targetItemId(String? targetItemId) => _$this._targetItemId = targetItemId;

  String? _fieldId;
  String? get fieldId => _$this._fieldId;
  set fieldId(String? fieldId) => _$this._fieldId = fieldId;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  ListBuilder<ErrorParameter>? _parameters;
  ListBuilder<ErrorParameter> get parameters => _$this._parameters ??= ListBuilder<ErrorParameter>();
  set parameters(ListBuilder<ErrorParameter>? parameters) => _$this._parameters = parameters;

  FieldErrorBuilder() {
    FieldError._defaults(this);
  }

  FieldErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _targetItemId = $v.targetItemId;
      _fieldId = $v.fieldId;
      _code = $v.code;
      _parameters = $v.parameters.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FieldError other) {
    _$v = other as _$FieldError;
  }

  @override
  void update(void Function(FieldErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FieldError build() => _build();

  _$FieldError _build() {
    _$FieldError _$result;
    try {
      _$result =
          _$v ??
          _$FieldError._(
            targetItemId: targetItemId,
            fieldId: BuiltValueNullFieldError.checkNotNull(fieldId, r'FieldError', 'fieldId'),
            code: BuiltValueNullFieldError.checkNotNull(code, r'FieldError', 'code'),
            parameters: parameters.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'parameters';
        parameters.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'FieldError', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
