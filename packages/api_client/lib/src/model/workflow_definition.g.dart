// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workflow_definition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WorkflowDefinition extends WorkflowDefinition {
  @override
  final String workflowId;
  @override
  final int menuOrder;
  @override
  final LocalizedText menuLabel;
  @override
  final String iconKey;
  @override
  final String rootRouteId;
  @override
  final ListStepDefinition step1;
  @override
  final ListStepDefinition step2;
  @override
  final BuiltList<ActionDefinition> actions;

  factory _$WorkflowDefinition([void Function(WorkflowDefinitionBuilder)? updates]) =>
      (WorkflowDefinitionBuilder()..update(updates))._build();

  _$WorkflowDefinition._({
    required this.workflowId,
    required this.menuOrder,
    required this.menuLabel,
    required this.iconKey,
    required this.rootRouteId,
    required this.step1,
    required this.step2,
    required this.actions,
  }) : super._();
  @override
  WorkflowDefinition rebuild(void Function(WorkflowDefinitionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WorkflowDefinitionBuilder toBuilder() => WorkflowDefinitionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WorkflowDefinition &&
        workflowId == other.workflowId &&
        menuOrder == other.menuOrder &&
        menuLabel == other.menuLabel &&
        iconKey == other.iconKey &&
        rootRouteId == other.rootRouteId &&
        step1 == other.step1 &&
        step2 == other.step2 &&
        actions == other.actions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, workflowId.hashCode);
    _$hash = $jc(_$hash, menuOrder.hashCode);
    _$hash = $jc(_$hash, menuLabel.hashCode);
    _$hash = $jc(_$hash, iconKey.hashCode);
    _$hash = $jc(_$hash, rootRouteId.hashCode);
    _$hash = $jc(_$hash, step1.hashCode);
    _$hash = $jc(_$hash, step2.hashCode);
    _$hash = $jc(_$hash, actions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WorkflowDefinition')
          ..add('workflowId', workflowId)
          ..add('menuOrder', menuOrder)
          ..add('menuLabel', menuLabel)
          ..add('iconKey', iconKey)
          ..add('rootRouteId', rootRouteId)
          ..add('step1', step1)
          ..add('step2', step2)
          ..add('actions', actions))
        .toString();
  }
}

class WorkflowDefinitionBuilder implements Builder<WorkflowDefinition, WorkflowDefinitionBuilder> {
  _$WorkflowDefinition? _$v;

  String? _workflowId;
  String? get workflowId => _$this._workflowId;
  set workflowId(String? workflowId) => _$this._workflowId = workflowId;

  int? _menuOrder;
  int? get menuOrder => _$this._menuOrder;
  set menuOrder(int? menuOrder) => _$this._menuOrder = menuOrder;

  LocalizedTextBuilder? _menuLabel;
  LocalizedTextBuilder get menuLabel => _$this._menuLabel ??= LocalizedTextBuilder();
  set menuLabel(LocalizedTextBuilder? menuLabel) => _$this._menuLabel = menuLabel;

  String? _iconKey;
  String? get iconKey => _$this._iconKey;
  set iconKey(String? iconKey) => _$this._iconKey = iconKey;

  String? _rootRouteId;
  String? get rootRouteId => _$this._rootRouteId;
  set rootRouteId(String? rootRouteId) => _$this._rootRouteId = rootRouteId;

  ListStepDefinitionBuilder? _step1;
  ListStepDefinitionBuilder get step1 => _$this._step1 ??= ListStepDefinitionBuilder();
  set step1(ListStepDefinitionBuilder? step1) => _$this._step1 = step1;

  ListStepDefinitionBuilder? _step2;
  ListStepDefinitionBuilder get step2 => _$this._step2 ??= ListStepDefinitionBuilder();
  set step2(ListStepDefinitionBuilder? step2) => _$this._step2 = step2;

  ListBuilder<ActionDefinition>? _actions;
  ListBuilder<ActionDefinition> get actions => _$this._actions ??= ListBuilder<ActionDefinition>();
  set actions(ListBuilder<ActionDefinition>? actions) => _$this._actions = actions;

  WorkflowDefinitionBuilder() {
    WorkflowDefinition._defaults(this);
  }

  WorkflowDefinitionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _workflowId = $v.workflowId;
      _menuOrder = $v.menuOrder;
      _menuLabel = $v.menuLabel.toBuilder();
      _iconKey = $v.iconKey;
      _rootRouteId = $v.rootRouteId;
      _step1 = $v.step1.toBuilder();
      _step2 = $v.step2.toBuilder();
      _actions = $v.actions.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WorkflowDefinition other) {
    _$v = other as _$WorkflowDefinition;
  }

  @override
  void update(void Function(WorkflowDefinitionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WorkflowDefinition build() => _build();

  _$WorkflowDefinition _build() {
    _$WorkflowDefinition _$result;
    try {
      _$result =
          _$v ??
          _$WorkflowDefinition._(
            workflowId: BuiltValueNullFieldError.checkNotNull(workflowId, r'WorkflowDefinition', 'workflowId'),
            menuOrder: BuiltValueNullFieldError.checkNotNull(menuOrder, r'WorkflowDefinition', 'menuOrder'),
            menuLabel: menuLabel.build(),
            iconKey: BuiltValueNullFieldError.checkNotNull(iconKey, r'WorkflowDefinition', 'iconKey'),
            rootRouteId: BuiltValueNullFieldError.checkNotNull(rootRouteId, r'WorkflowDefinition', 'rootRouteId'),
            step1: step1.build(),
            step2: step2.build(),
            actions: actions.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'menuLabel';
        menuLabel.build();

        _$failedField = 'step1';
        step1.build();
        _$failedField = 'step2';
        step2.build();
        _$failedField = 'actions';
        actions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'WorkflowDefinition', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
