// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_accepted.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ActionAcceptedStateEnum _$actionAcceptedStateEnum_accepted = const ActionAcceptedStateEnum._('accepted');
const ActionAcceptedStateEnum _$actionAcceptedStateEnum_processing = const ActionAcceptedStateEnum._('processing');

ActionAcceptedStateEnum _$actionAcceptedStateEnumValueOf(String name) {
  switch (name) {
    case 'accepted':
      return _$actionAcceptedStateEnum_accepted;
    case 'processing':
      return _$actionAcceptedStateEnum_processing;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ActionAcceptedStateEnum> _$actionAcceptedStateEnumValues = BuiltSet<ActionAcceptedStateEnum>(
  const <ActionAcceptedStateEnum>[_$actionAcceptedStateEnum_accepted, _$actionAcceptedStateEnum_processing],
);

Serializer<ActionAcceptedStateEnum> _$actionAcceptedStateEnumSerializer = _$ActionAcceptedStateEnumSerializer();

class _$ActionAcceptedStateEnumSerializer implements PrimitiveSerializer<ActionAcceptedStateEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'accepted': 'accepted', 'processing': 'processing'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    'accepted': 'accepted',
    'processing': 'processing',
  };

  @override
  final Iterable<Type> types = const <Type>[ActionAcceptedStateEnum];
  @override
  final String wireName = 'ActionAcceptedStateEnum';

  @override
  Object serialize(
    Serializers serializers,
    ActionAcceptedStateEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ActionAcceptedStateEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ActionAcceptedStateEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ActionAccepted extends ActionAccepted {
  @override
  final String operationId;
  @override
  final String clientOperationId;
  @override
  final ActionAcceptedStateEnum state;
  @override
  final DateTime acceptedAt;

  factory _$ActionAccepted([void Function(ActionAcceptedBuilder)? updates]) =>
      (ActionAcceptedBuilder()..update(updates))._build();

  _$ActionAccepted._({
    required this.operationId,
    required this.clientOperationId,
    required this.state,
    required this.acceptedAt,
  }) : super._();
  @override
  ActionAccepted rebuild(void Function(ActionAcceptedBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ActionAcceptedBuilder toBuilder() => ActionAcceptedBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionAccepted &&
        operationId == other.operationId &&
        clientOperationId == other.clientOperationId &&
        state == other.state &&
        acceptedAt == other.acceptedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, operationId.hashCode);
    _$hash = $jc(_$hash, clientOperationId.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, acceptedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionAccepted')
          ..add('operationId', operationId)
          ..add('clientOperationId', clientOperationId)
          ..add('state', state)
          ..add('acceptedAt', acceptedAt))
        .toString();
  }
}

class ActionAcceptedBuilder implements Builder<ActionAccepted, ActionAcceptedBuilder> {
  _$ActionAccepted? _$v;

  String? _operationId;
  String? get operationId => _$this._operationId;
  set operationId(String? operationId) => _$this._operationId = operationId;

  String? _clientOperationId;
  String? get clientOperationId => _$this._clientOperationId;
  set clientOperationId(String? clientOperationId) => _$this._clientOperationId = clientOperationId;

  ActionAcceptedStateEnum? _state;
  ActionAcceptedStateEnum? get state => _$this._state;
  set state(ActionAcceptedStateEnum? state) => _$this._state = state;

  DateTime? _acceptedAt;
  DateTime? get acceptedAt => _$this._acceptedAt;
  set acceptedAt(DateTime? acceptedAt) => _$this._acceptedAt = acceptedAt;

  ActionAcceptedBuilder() {
    ActionAccepted._defaults(this);
  }

  ActionAcceptedBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _operationId = $v.operationId;
      _clientOperationId = $v.clientOperationId;
      _state = $v.state;
      _acceptedAt = $v.acceptedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionAccepted other) {
    _$v = other as _$ActionAccepted;
  }

  @override
  void update(void Function(ActionAcceptedBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionAccepted build() => _build();

  _$ActionAccepted _build() {
    final _$result =
        _$v ??
        _$ActionAccepted._(
          operationId: BuiltValueNullFieldError.checkNotNull(operationId, r'ActionAccepted', 'operationId'),
          clientOperationId: BuiltValueNullFieldError.checkNotNull(
            clientOperationId,
            r'ActionAccepted',
            'clientOperationId',
          ),
          state: BuiltValueNullFieldError.checkNotNull(state, r'ActionAccepted', 'state'),
          acceptedAt: BuiltValueNullFieldError.checkNotNull(acceptedAt, r'ActionAccepted', 'acceptedAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
