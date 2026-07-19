// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ErrorResponse extends ErrorResponse {
  @override
  final String errorId;
  @override
  final String code;
  @override
  final BuiltList<ErrorParameter> parameters;
  @override
  final bool retryable;

  factory _$ErrorResponse([void Function(ErrorResponseBuilder)? updates]) =>
      (ErrorResponseBuilder()..update(updates))._build();

  _$ErrorResponse._({required this.errorId, required this.code, required this.parameters, required this.retryable})
    : super._();
  @override
  ErrorResponse rebuild(void Function(ErrorResponseBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ErrorResponseBuilder toBuilder() => ErrorResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ErrorResponse &&
        errorId == other.errorId &&
        code == other.code &&
        parameters == other.parameters &&
        retryable == other.retryable;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, errorId.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, parameters.hashCode);
    _$hash = $jc(_$hash, retryable.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ErrorResponse')
          ..add('errorId', errorId)
          ..add('code', code)
          ..add('parameters', parameters)
          ..add('retryable', retryable))
        .toString();
  }
}

class ErrorResponseBuilder implements Builder<ErrorResponse, ErrorResponseBuilder> {
  _$ErrorResponse? _$v;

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

  ErrorResponseBuilder() {
    ErrorResponse._defaults(this);
  }

  ErrorResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _errorId = $v.errorId;
      _code = $v.code;
      _parameters = $v.parameters.toBuilder();
      _retryable = $v.retryable;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ErrorResponse other) {
    _$v = other as _$ErrorResponse;
  }

  @override
  void update(void Function(ErrorResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ErrorResponse build() => _build();

  _$ErrorResponse _build() {
    _$ErrorResponse _$result;
    try {
      _$result =
          _$v ??
          _$ErrorResponse._(
            errorId: BuiltValueNullFieldError.checkNotNull(errorId, r'ErrorResponse', 'errorId'),
            code: BuiltValueNullFieldError.checkNotNull(code, r'ErrorResponse', 'code'),
            parameters: parameters.build(),
            retryable: BuiltValueNullFieldError.checkNotNull(retryable, r'ErrorResponse', 'retryable'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'parameters';
        parameters.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ErrorResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
