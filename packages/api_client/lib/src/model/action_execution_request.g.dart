// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_execution_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActionExecutionRequest extends ActionExecutionRequest {
  @override
  final String clientOperationId;
  @override
  final String step1ItemId;
  @override
  final BuiltList<ActionTarget> targets;
  @override
  final BuiltList<ActionInput> inputs;

  factory _$ActionExecutionRequest([void Function(ActionExecutionRequestBuilder)? updates]) =>
      (ActionExecutionRequestBuilder()..update(updates))._build();

  _$ActionExecutionRequest._({
    required this.clientOperationId,
    required this.step1ItemId,
    required this.targets,
    required this.inputs,
  }) : super._();
  @override
  ActionExecutionRequest rebuild(void Function(ActionExecutionRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActionExecutionRequestBuilder toBuilder() => ActionExecutionRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionExecutionRequest &&
        clientOperationId == other.clientOperationId &&
        step1ItemId == other.step1ItemId &&
        targets == other.targets &&
        inputs == other.inputs;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, clientOperationId.hashCode);
    _$hash = $jc(_$hash, step1ItemId.hashCode);
    _$hash = $jc(_$hash, targets.hashCode);
    _$hash = $jc(_$hash, inputs.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionExecutionRequest')
          ..add('clientOperationId', clientOperationId)
          ..add('step1ItemId', step1ItemId)
          ..add('targets', targets)
          ..add('inputs', inputs))
        .toString();
  }
}

class ActionExecutionRequestBuilder implements Builder<ActionExecutionRequest, ActionExecutionRequestBuilder> {
  _$ActionExecutionRequest? _$v;

  String? _clientOperationId;
  String? get clientOperationId => _$this._clientOperationId;
  set clientOperationId(String? clientOperationId) => _$this._clientOperationId = clientOperationId;

  String? _step1ItemId;
  String? get step1ItemId => _$this._step1ItemId;
  set step1ItemId(String? step1ItemId) => _$this._step1ItemId = step1ItemId;

  ListBuilder<ActionTarget>? _targets;
  ListBuilder<ActionTarget> get targets => _$this._targets ??= ListBuilder<ActionTarget>();
  set targets(ListBuilder<ActionTarget>? targets) => _$this._targets = targets;

  ListBuilder<ActionInput>? _inputs;
  ListBuilder<ActionInput> get inputs => _$this._inputs ??= ListBuilder<ActionInput>();
  set inputs(ListBuilder<ActionInput>? inputs) => _$this._inputs = inputs;

  ActionExecutionRequestBuilder() {
    ActionExecutionRequest._defaults(this);
  }

  ActionExecutionRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _clientOperationId = $v.clientOperationId;
      _step1ItemId = $v.step1ItemId;
      _targets = $v.targets.toBuilder();
      _inputs = $v.inputs.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionExecutionRequest other) {
    _$v = other as _$ActionExecutionRequest;
  }

  @override
  void update(void Function(ActionExecutionRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionExecutionRequest build() => _build();

  _$ActionExecutionRequest _build() {
    _$ActionExecutionRequest _$result;
    try {
      _$result =
          _$v ??
          _$ActionExecutionRequest._(
            clientOperationId: BuiltValueNullFieldError.checkNotNull(
              clientOperationId,
              r'ActionExecutionRequest',
              'clientOperationId',
            ),
            step1ItemId: BuiltValueNullFieldError.checkNotNull(step1ItemId, r'ActionExecutionRequest', 'step1ItemId'),
            targets: targets.build(),
            inputs: inputs.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'targets';
        targets.build();
        _$failedField = 'inputs';
        inputs.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ActionExecutionRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
