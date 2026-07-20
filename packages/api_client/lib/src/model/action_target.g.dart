// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_target.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActionTarget extends ActionTarget {
  @override
  final String itemId;
  @override
  final String expectedVersion;
  @override
  final BuiltList<ActionInput> inputs;

  factory _$ActionTarget([void Function(ActionTargetBuilder)? updates]) =>
      (ActionTargetBuilder()..update(updates))._build();

  _$ActionTarget._({required this.itemId, required this.expectedVersion, required this.inputs}) : super._();
  @override
  ActionTarget rebuild(void Function(ActionTargetBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ActionTargetBuilder toBuilder() => ActionTargetBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionTarget &&
        itemId == other.itemId &&
        expectedVersion == other.expectedVersion &&
        inputs == other.inputs;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, itemId.hashCode);
    _$hash = $jc(_$hash, expectedVersion.hashCode);
    _$hash = $jc(_$hash, inputs.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionTarget')
          ..add('itemId', itemId)
          ..add('expectedVersion', expectedVersion)
          ..add('inputs', inputs))
        .toString();
  }
}

class ActionTargetBuilder implements Builder<ActionTarget, ActionTargetBuilder> {
  _$ActionTarget? _$v;

  String? _itemId;
  String? get itemId => _$this._itemId;
  set itemId(String? itemId) => _$this._itemId = itemId;

  String? _expectedVersion;
  String? get expectedVersion => _$this._expectedVersion;
  set expectedVersion(String? expectedVersion) => _$this._expectedVersion = expectedVersion;

  ListBuilder<ActionInput>? _inputs;
  ListBuilder<ActionInput> get inputs => _$this._inputs ??= ListBuilder<ActionInput>();
  set inputs(ListBuilder<ActionInput>? inputs) => _$this._inputs = inputs;

  ActionTargetBuilder() {
    ActionTarget._defaults(this);
  }

  ActionTargetBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _itemId = $v.itemId;
      _expectedVersion = $v.expectedVersion;
      _inputs = $v.inputs.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionTarget other) {
    _$v = other as _$ActionTarget;
  }

  @override
  void update(void Function(ActionTargetBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionTarget build() => _build();

  _$ActionTarget _build() {
    _$ActionTarget _$result;
    try {
      _$result =
          _$v ??
          _$ActionTarget._(
            itemId: BuiltValueNullFieldError.checkNotNull(itemId, r'ActionTarget', 'itemId'),
            expectedVersion: BuiltValueNullFieldError.checkNotNull(expectedVersion, r'ActionTarget', 'expectedVersion'),
            inputs: inputs.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'inputs';
        inputs.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ActionTarget', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
