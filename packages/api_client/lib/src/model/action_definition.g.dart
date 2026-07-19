// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_definition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ActionDefinitionTargetEnum _$actionDefinitionTargetEnum_singleItem = const ActionDefinitionTargetEnum._(
  'singleItem',
);
const ActionDefinitionTargetEnum _$actionDefinitionTargetEnum_selectedItems = const ActionDefinitionTargetEnum._(
  'selectedItems',
);
const ActionDefinitionTargetEnum _$actionDefinitionTargetEnum_entireStep = const ActionDefinitionTargetEnum._(
  'entireStep',
);

ActionDefinitionTargetEnum _$actionDefinitionTargetEnumValueOf(String name) {
  switch (name) {
    case 'singleItem':
      return _$actionDefinitionTargetEnum_singleItem;
    case 'selectedItems':
      return _$actionDefinitionTargetEnum_selectedItems;
    case 'entireStep':
      return _$actionDefinitionTargetEnum_entireStep;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ActionDefinitionTargetEnum> _$actionDefinitionTargetEnumValues =
    BuiltSet<ActionDefinitionTargetEnum>(const <ActionDefinitionTargetEnum>[
      _$actionDefinitionTargetEnum_singleItem,
      _$actionDefinitionTargetEnum_selectedItems,
      _$actionDefinitionTargetEnum_entireStep,
    ]);

Serializer<ActionDefinitionTargetEnum> _$actionDefinitionTargetEnumSerializer =
    _$ActionDefinitionTargetEnumSerializer();

class _$ActionDefinitionTargetEnumSerializer implements PrimitiveSerializer<ActionDefinitionTargetEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'singleItem': 'single_item',
    'selectedItems': 'selected_items',
    'entireStep': 'entire_step',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'single_item': 'singleItem',
    'selected_items': 'selectedItems',
    'entire_step': 'entireStep',
  };

  @override
  final Iterable<Type> types = const <Type>[ActionDefinitionTargetEnum];
  @override
  final String wireName = 'ActionDefinitionTargetEnum';

  @override
  Object serialize(
    Serializers serializers,
    ActionDefinitionTargetEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ActionDefinitionTargetEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ActionDefinitionTargetEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ActionDefinition extends ActionDefinition {
  @override
  final String actionId;
  @override
  final LocalizedText label;
  @override
  final ActionDefinitionTargetEnum target;
  @override
  final bool? requiresConfirmation;
  @override
  final BuiltList<ActionFieldDefinition> inputFields;

  factory _$ActionDefinition([void Function(ActionDefinitionBuilder)? updates]) =>
      (ActionDefinitionBuilder()..update(updates))._build();

  _$ActionDefinition._({
    required this.actionId,
    required this.label,
    required this.target,
    this.requiresConfirmation,
    required this.inputFields,
  }) : super._();
  @override
  ActionDefinition rebuild(void Function(ActionDefinitionBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ActionDefinitionBuilder toBuilder() => ActionDefinitionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionDefinition &&
        actionId == other.actionId &&
        label == other.label &&
        target == other.target &&
        requiresConfirmation == other.requiresConfirmation &&
        inputFields == other.inputFields;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actionId.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, target.hashCode);
    _$hash = $jc(_$hash, requiresConfirmation.hashCode);
    _$hash = $jc(_$hash, inputFields.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionDefinition')
          ..add('actionId', actionId)
          ..add('label', label)
          ..add('target', target)
          ..add('requiresConfirmation', requiresConfirmation)
          ..add('inputFields', inputFields))
        .toString();
  }
}

class ActionDefinitionBuilder implements Builder<ActionDefinition, ActionDefinitionBuilder> {
  _$ActionDefinition? _$v;

  String? _actionId;
  String? get actionId => _$this._actionId;
  set actionId(String? actionId) => _$this._actionId = actionId;

  LocalizedTextBuilder? _label;
  LocalizedTextBuilder get label => _$this._label ??= LocalizedTextBuilder();
  set label(LocalizedTextBuilder? label) => _$this._label = label;

  ActionDefinitionTargetEnum? _target;
  ActionDefinitionTargetEnum? get target => _$this._target;
  set target(ActionDefinitionTargetEnum? target) => _$this._target = target;

  bool? _requiresConfirmation;
  bool? get requiresConfirmation => _$this._requiresConfirmation;
  set requiresConfirmation(bool? requiresConfirmation) => _$this._requiresConfirmation = requiresConfirmation;

  ListBuilder<ActionFieldDefinition>? _inputFields;
  ListBuilder<ActionFieldDefinition> get inputFields => _$this._inputFields ??= ListBuilder<ActionFieldDefinition>();
  set inputFields(ListBuilder<ActionFieldDefinition>? inputFields) => _$this._inputFields = inputFields;

  ActionDefinitionBuilder() {
    ActionDefinition._defaults(this);
  }

  ActionDefinitionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actionId = $v.actionId;
      _label = $v.label.toBuilder();
      _target = $v.target;
      _requiresConfirmation = $v.requiresConfirmation;
      _inputFields = $v.inputFields.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionDefinition other) {
    _$v = other as _$ActionDefinition;
  }

  @override
  void update(void Function(ActionDefinitionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionDefinition build() => _build();

  _$ActionDefinition _build() {
    _$ActionDefinition _$result;
    try {
      _$result =
          _$v ??
          _$ActionDefinition._(
            actionId: BuiltValueNullFieldError.checkNotNull(actionId, r'ActionDefinition', 'actionId'),
            label: label.build(),
            target: BuiltValueNullFieldError.checkNotNull(target, r'ActionDefinition', 'target'),
            requiresConfirmation: requiresConfirmation,
            inputFields: inputFields.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'label';
        label.build();

        _$failedField = 'inputFields';
        inputFields.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ActionDefinition', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
