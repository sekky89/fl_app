// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_execution_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ActionExecutionResultStateEnum _$actionExecutionResultStateEnum_completed =
    const ActionExecutionResultStateEnum._('completed');
const ActionExecutionResultStateEnum _$actionExecutionResultStateEnum_failed = const ActionExecutionResultStateEnum._(
  'failed',
);

ActionExecutionResultStateEnum _$actionExecutionResultStateEnumValueOf(String name) {
  switch (name) {
    case 'completed':
      return _$actionExecutionResultStateEnum_completed;
    case 'failed':
      return _$actionExecutionResultStateEnum_failed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ActionExecutionResultStateEnum> _$actionExecutionResultStateEnumValues =
    BuiltSet<ActionExecutionResultStateEnum>(const <ActionExecutionResultStateEnum>[
      _$actionExecutionResultStateEnum_completed,
      _$actionExecutionResultStateEnum_failed,
    ]);

Serializer<ActionExecutionResultStateEnum> _$actionExecutionResultStateEnumSerializer =
    _$ActionExecutionResultStateEnumSerializer();

class _$ActionExecutionResultStateEnumSerializer implements PrimitiveSerializer<ActionExecutionResultStateEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'completed': 'completed', 'failed': 'failed'};
  static const Map<Object, String> _fromWire = const <Object, String>{'completed': 'completed', 'failed': 'failed'};

  @override
  final Iterable<Type> types = const <Type>[ActionExecutionResultStateEnum];
  @override
  final String wireName = 'ActionExecutionResultStateEnum';

  @override
  Object serialize(
    Serializers serializers,
    ActionExecutionResultStateEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ActionExecutionResultStateEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ActionExecutionResultStateEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ActionExecutionResult extends ActionExecutionResult {
  @override
  final String operationId;
  @override
  final String clientOperationId;
  @override
  final ActionExecutionResultStateEnum state;
  @override
  final DateTime completedAt;
  @override
  final BuiltList<ActionItemResult> itemResults;

  factory _$ActionExecutionResult([void Function(ActionExecutionResultBuilder)? updates]) =>
      (ActionExecutionResultBuilder()..update(updates))._build();

  _$ActionExecutionResult._({
    required this.operationId,
    required this.clientOperationId,
    required this.state,
    required this.completedAt,
    required this.itemResults,
  }) : super._();
  @override
  ActionExecutionResult rebuild(void Function(ActionExecutionResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActionExecutionResultBuilder toBuilder() => ActionExecutionResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionExecutionResult &&
        operationId == other.operationId &&
        clientOperationId == other.clientOperationId &&
        state == other.state &&
        completedAt == other.completedAt &&
        itemResults == other.itemResults;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, operationId.hashCode);
    _$hash = $jc(_$hash, clientOperationId.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, completedAt.hashCode);
    _$hash = $jc(_$hash, itemResults.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionExecutionResult')
          ..add('operationId', operationId)
          ..add('clientOperationId', clientOperationId)
          ..add('state', state)
          ..add('completedAt', completedAt)
          ..add('itemResults', itemResults))
        .toString();
  }
}

class ActionExecutionResultBuilder implements Builder<ActionExecutionResult, ActionExecutionResultBuilder> {
  _$ActionExecutionResult? _$v;

  String? _operationId;
  String? get operationId => _$this._operationId;
  set operationId(String? operationId) => _$this._operationId = operationId;

  String? _clientOperationId;
  String? get clientOperationId => _$this._clientOperationId;
  set clientOperationId(String? clientOperationId) => _$this._clientOperationId = clientOperationId;

  ActionExecutionResultStateEnum? _state;
  ActionExecutionResultStateEnum? get state => _$this._state;
  set state(ActionExecutionResultStateEnum? state) => _$this._state = state;

  DateTime? _completedAt;
  DateTime? get completedAt => _$this._completedAt;
  set completedAt(DateTime? completedAt) => _$this._completedAt = completedAt;

  ListBuilder<ActionItemResult>? _itemResults;
  ListBuilder<ActionItemResult> get itemResults => _$this._itemResults ??= ListBuilder<ActionItemResult>();
  set itemResults(ListBuilder<ActionItemResult>? itemResults) => _$this._itemResults = itemResults;

  ActionExecutionResultBuilder() {
    ActionExecutionResult._defaults(this);
  }

  ActionExecutionResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _operationId = $v.operationId;
      _clientOperationId = $v.clientOperationId;
      _state = $v.state;
      _completedAt = $v.completedAt;
      _itemResults = $v.itemResults.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionExecutionResult other) {
    _$v = other as _$ActionExecutionResult;
  }

  @override
  void update(void Function(ActionExecutionResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionExecutionResult build() => _build();

  _$ActionExecutionResult _build() {
    _$ActionExecutionResult _$result;
    try {
      _$result =
          _$v ??
          _$ActionExecutionResult._(
            operationId: BuiltValueNullFieldError.checkNotNull(operationId, r'ActionExecutionResult', 'operationId'),
            clientOperationId: BuiltValueNullFieldError.checkNotNull(
              clientOperationId,
              r'ActionExecutionResult',
              'clientOperationId',
            ),
            state: BuiltValueNullFieldError.checkNotNull(state, r'ActionExecutionResult', 'state'),
            completedAt: BuiltValueNullFieldError.checkNotNull(completedAt, r'ActionExecutionResult', 'completedAt'),
            itemResults: itemResults.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'itemResults';
        itemResults.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ActionExecutionResult', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
