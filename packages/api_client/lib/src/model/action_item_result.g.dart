// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_item_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ActionItemResultStateEnum _$actionItemResultStateEnum_completed = const ActionItemResultStateEnum._('completed');
const ActionItemResultStateEnum _$actionItemResultStateEnum_failed = const ActionItemResultStateEnum._('failed');

ActionItemResultStateEnum _$actionItemResultStateEnumValueOf(String name) {
  switch (name) {
    case 'completed':
      return _$actionItemResultStateEnum_completed;
    case 'failed':
      return _$actionItemResultStateEnum_failed;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ActionItemResultStateEnum> _$actionItemResultStateEnumValues = BuiltSet<ActionItemResultStateEnum>(
  const <ActionItemResultStateEnum>[_$actionItemResultStateEnum_completed, _$actionItemResultStateEnum_failed],
);

Serializer<ActionItemResultStateEnum> _$actionItemResultStateEnumSerializer = _$ActionItemResultStateEnumSerializer();

class _$ActionItemResultStateEnumSerializer implements PrimitiveSerializer<ActionItemResultStateEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'completed': 'completed', 'failed': 'failed'};
  static const Map<Object, String> _fromWire = const <Object, String>{'completed': 'completed', 'failed': 'failed'};

  @override
  final Iterable<Type> types = const <Type>[ActionItemResultStateEnum];
  @override
  final String wireName = 'ActionItemResultStateEnum';

  @override
  Object serialize(
    Serializers serializers,
    ActionItemResultStateEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ActionItemResultStateEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ActionItemResultStateEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ActionItemResult extends ActionItemResult {
  @override
  final String itemId;
  @override
  final ActionItemResultStateEnum state;
  @override
  final String? newVersion;
  @override
  final String? errorCode;

  factory _$ActionItemResult([void Function(ActionItemResultBuilder)? updates]) =>
      (ActionItemResultBuilder()..update(updates))._build();

  _$ActionItemResult._({required this.itemId, required this.state, this.newVersion, this.errorCode}) : super._();
  @override
  ActionItemResult rebuild(void Function(ActionItemResultBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ActionItemResultBuilder toBuilder() => ActionItemResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionItemResult &&
        itemId == other.itemId &&
        state == other.state &&
        newVersion == other.newVersion &&
        errorCode == other.errorCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, itemId.hashCode);
    _$hash = $jc(_$hash, state.hashCode);
    _$hash = $jc(_$hash, newVersion.hashCode);
    _$hash = $jc(_$hash, errorCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionItemResult')
          ..add('itemId', itemId)
          ..add('state', state)
          ..add('newVersion', newVersion)
          ..add('errorCode', errorCode))
        .toString();
  }
}

class ActionItemResultBuilder implements Builder<ActionItemResult, ActionItemResultBuilder> {
  _$ActionItemResult? _$v;

  String? _itemId;
  String? get itemId => _$this._itemId;
  set itemId(String? itemId) => _$this._itemId = itemId;

  ActionItemResultStateEnum? _state;
  ActionItemResultStateEnum? get state => _$this._state;
  set state(ActionItemResultStateEnum? state) => _$this._state = state;

  String? _newVersion;
  String? get newVersion => _$this._newVersion;
  set newVersion(String? newVersion) => _$this._newVersion = newVersion;

  String? _errorCode;
  String? get errorCode => _$this._errorCode;
  set errorCode(String? errorCode) => _$this._errorCode = errorCode;

  ActionItemResultBuilder() {
    ActionItemResult._defaults(this);
  }

  ActionItemResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _itemId = $v.itemId;
      _state = $v.state;
      _newVersion = $v.newVersion;
      _errorCode = $v.errorCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionItemResult other) {
    _$v = other as _$ActionItemResult;
  }

  @override
  void update(void Function(ActionItemResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionItemResult build() => _build();

  _$ActionItemResult _build() {
    final _$result =
        _$v ??
        _$ActionItemResult._(
          itemId: BuiltValueNullFieldError.checkNotNull(itemId, r'ActionItemResult', 'itemId'),
          state: BuiltValueNullFieldError.checkNotNull(state, r'ActionItemResult', 'state'),
          newVersion: newVersion,
          errorCode: errorCode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
