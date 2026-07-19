// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operation_status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OperationStatusStateEnum _$operationStatusStateEnum_accepted = const OperationStatusStateEnum._('accepted');
const OperationStatusStateEnum _$operationStatusStateEnum_processing = const OperationStatusStateEnum._('processing');
const OperationStatusStateEnum _$operationStatusStateEnum_completed = const OperationStatusStateEnum._('completed');
const OperationStatusStateEnum _$operationStatusStateEnum_failed = const OperationStatusStateEnum._('failed');

OperationStatusStateEnum _$operationStatusStateEnumValueOf(String name) {
  switch (name) {
    case 'accepted':
      return _$operationStatusStateEnum_accepted;
    case 'processing':
      return _$operationStatusStateEnum_processing;
    case 'completed':
      return _$operationStatusStateEnum_completed;
    case 'failed':
      return _$operationStatusStateEnum_failed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OperationStatusStateEnum> _$operationStatusStateEnumValues =
    BuiltSet<OperationStatusStateEnum>(const <OperationStatusStateEnum>[
      _$operationStatusStateEnum_accepted,
      _$operationStatusStateEnum_processing,
      _$operationStatusStateEnum_completed,
      _$operationStatusStateEnum_failed,
    ]);

Serializer<OperationStatusStateEnum> _$operationStatusStateEnumSerializer = _$OperationStatusStateEnumSerializer();

class _$OperationStatusStateEnumSerializer implements PrimitiveSerializer<OperationStatusStateEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'accepted': 'accepted',
    'processing': 'processing',
    'completed': 'completed',
    'failed': 'failed',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'accepted': 'accepted',
    'processing': 'processing',
    'completed': 'completed',
    'failed': 'failed',
  };

  @override
  final Iterable<Type> types = const <Type>[OperationStatusStateEnum];
  @override
  final String wireName = 'OperationStatusStateEnum';

  @override
  Object serialize(
    Serializers serializers,
    OperationStatusStateEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OperationStatusStateEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OperationStatusStateEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$OperationStatus extends OperationStatus {
  @override
  final String operationId;
  @override
  final String clientOperationId;
  @override
  final OperationStatusStateEnum state;
  @override
  final DateTime updatedAt;
  @override
  final ActionExecutionResult? result;
  @override
  final ErrorResponse? error;

  factory _$OperationStatus([void Function(OperationStatusBuilder)? updates]) =>
      (OperationStatusBuilder()..update(updates))._build();

  _$OperationStatus._({
    required this.operationId,
    required this.clientOperationId,
    required this.state,
    required this.updatedAt,
    this.result,
    this.error,
  }) : super._();
  @override
  OperationStatus rebuild(void Function(OperationStatusBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  OperationStatusBuilder toBuilder() => OperationStatusBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OperationStatus &&
        operationId == other.operationId &&
        clientOperationId == other.clientOperationId &&
        state == other.state &&
        updatedAt == other.updatedAt &&
        result == other.result &&
        error == other.error;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, operationId.hashCode);
    _$hash = $jc(_$hash, clientOperationId.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, result.hashCode);
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OperationStatus')
          ..add('operationId', operationId)
          ..add('clientOperationId', clientOperationId)
          ..add('state', state)
          ..add('updatedAt', updatedAt)
          ..add('result', result)
          ..add('error', error))
        .toString();
  }
}

class OperationStatusBuilder implements Builder<OperationStatus, OperationStatusBuilder> {
  _$OperationStatus? _$v;

  String? _operationId;
  String? get operationId => _$this._operationId;
  set operationId(String? operationId) => _$this._operationId = operationId;

  String? _clientOperationId;
  String? get clientOperationId => _$this._clientOperationId;
  set clientOperationId(String? clientOperationId) => _$this._clientOperationId = clientOperationId;

  OperationStatusStateEnum? _state;
  OperationStatusStateEnum? get state => _$this._state;
  set state(OperationStatusStateEnum? state) => _$this._state = state;

  DateTime? _updatedAt;
  DateTime? get updatedAt => _$this._updatedAt;
  set updatedAt(DateTime? updatedAt) => _$this._updatedAt = updatedAt;

  ActionExecutionResultBuilder? _result;
  ActionExecutionResultBuilder get result => _$this._result ??= ActionExecutionResultBuilder();
  set result(ActionExecutionResultBuilder? result) => _$this._result = result;

  ErrorResponseBuilder? _error;
  ErrorResponseBuilder get error => _$this._error ??= ErrorResponseBuilder();
  set error(ErrorResponseBuilder? error) => _$this._error = error;

  OperationStatusBuilder() {
    OperationStatus._defaults(this);
  }

  OperationStatusBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _operationId = $v.operationId;
      _clientOperationId = $v.clientOperationId;
      _state = $v.state;
      _updatedAt = $v.updatedAt;
      _result = $v.result?.toBuilder();
      _error = $v.error?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OperationStatus other) {
    _$v = other as _$OperationStatus;
  }

  @override
  void update(void Function(OperationStatusBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OperationStatus build() => _build();

  _$OperationStatus _build() {
    _$OperationStatus _$result;
    try {
      _$result =
          _$v ??
          _$OperationStatus._(
            operationId: BuiltValueNullFieldError.checkNotNull(operationId, r'OperationStatus', 'operationId'),
            clientOperationId: BuiltValueNullFieldError.checkNotNull(
              clientOperationId,
              r'OperationStatus',
              'clientOperationId',
            ),
            state: BuiltValueNullFieldError.checkNotNull(state, r'OperationStatus', 'state'),
            updatedAt: BuiltValueNullFieldError.checkNotNull(updatedAt, r'OperationStatus', 'updatedAt'),
            result: _result?.build(),
            error: _error?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'result';
        _result?.build();
        _$failedField = 'error';
        _error?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'OperationStatus', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
