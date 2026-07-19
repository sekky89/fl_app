// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'validation_error_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ValidationErrorResponse extends ValidationErrorResponse {
  @override
  final String errorId;
  @override
  final String code;
  @override
  final BuiltList<ErrorParameter> parameters;
  @override
  final bool retryable;
  @override
  final BuiltList<FieldError> fieldErrors;

  factory _$ValidationErrorResponse([void Function(ValidationErrorResponseBuilder)? updates]) =>
      (ValidationErrorResponseBuilder()..update(updates))._build();

  _$ValidationErrorResponse._({
    required this.errorId,
    required this.code,
    required this.parameters,
    required this.retryable,
    required this.fieldErrors,
  }) : super._();
  @override
  ValidationErrorResponse rebuild(void Function(ValidationErrorResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ValidationErrorResponseBuilder toBuilder() => ValidationErrorResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ValidationErrorResponse &&
        errorId == other.errorId &&
        code == other.code &&
        parameters == other.parameters &&
        retryable == other.retryable &&
        fieldErrors == other.fieldErrors;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, errorId.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, parameters.hashCode);
    _$hash = $jc(_$hash, retryable.hashCode);
    _$hash = $jc(_$hash, fieldErrors.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ValidationErrorResponse')
          ..add('errorId', errorId)
          ..add('code', code)
          ..add('parameters', parameters)
          ..add('retryable', retryable)
          ..add('fieldErrors', fieldErrors))
        .toString();
  }
}

class ValidationErrorResponseBuilder implements Builder<ValidationErrorResponse, ValidationErrorResponseBuilder> {
  _$ValidationErrorResponse? _$v;

  String? _errorId;
  String? get errorId => _$this._errorId;
  set errorId(String? errorId) => _$this._errorId = errorId;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  ListBuilder<ErrorParameter>? _parameters;
  ListBuilder<ErrorParameter> get parameters => _$this._parameters ??= ListBuilder<ErrorParameter>();
  set parameters(ListBuilder<ErrorParameter>? parameters) => _$this._parameters = parameters;

  bool? _retryable;
  bool? get retryable => _$this._retryable;
  set retryable(bool? retryable) => _$this._retryable = retryable;

  ListBuilder<FieldError>? _fieldErrors;
  ListBuilder<FieldError> get fieldErrors => _$this._fieldErrors ??= ListBuilder<FieldError>();
  set fieldErrors(ListBuilder<FieldError>? fieldErrors) => _$this._fieldErrors = fieldErrors;

  ValidationErrorResponseBuilder() {
    ValidationErrorResponse._defaults(this);
  }

  ValidationErrorResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _errorId = $v.errorId;
      _code = $v.code;
      _parameters = $v.parameters.toBuilder();
      _retryable = $v.retryable;
      _fieldErrors = $v.fieldErrors.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ValidationErrorResponse other) {
    _$v = other as _$ValidationErrorResponse;
  }

  @override
  void update(void Function(ValidationErrorResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ValidationErrorResponse build() => _build();

  _$ValidationErrorResponse _build() {
    _$ValidationErrorResponse _$result;
    try {
      _$result =
          _$v ??
          _$ValidationErrorResponse._(
            errorId: BuiltValueNullFieldError.checkNotNull(errorId, r'ValidationErrorResponse', 'errorId'),
            code: BuiltValueNullFieldError.checkNotNull(code, r'ValidationErrorResponse', 'code'),
            parameters: parameters.build(),
            retryable: BuiltValueNullFieldError.checkNotNull(retryable, r'ValidationErrorResponse', 'retryable'),
            fieldErrors: fieldErrors.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'parameters';
        parameters.build();

        _$failedField = 'fieldErrors';
        fieldErrors.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ValidationErrorResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
