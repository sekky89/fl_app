// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_step_definition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ListStepDefinitionStepIdEnum _$listStepDefinitionStepIdEnum_step1 = const ListStepDefinitionStepIdEnum._('step1');
const ListStepDefinitionStepIdEnum _$listStepDefinitionStepIdEnum_step2 = const ListStepDefinitionStepIdEnum._('step2');

ListStepDefinitionStepIdEnum _$listStepDefinitionStepIdEnumValueOf(String name) {
  switch (name) {
    case 'step1':
      return _$listStepDefinitionStepIdEnum_step1;
    case 'step2':
      return _$listStepDefinitionStepIdEnum_step2;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ListStepDefinitionStepIdEnum> _$listStepDefinitionStepIdEnumValues =
    BuiltSet<ListStepDefinitionStepIdEnum>(const <ListStepDefinitionStepIdEnum>[
      _$listStepDefinitionStepIdEnum_step1,
      _$listStepDefinitionStepIdEnum_step2,
    ]);

Serializer<ListStepDefinitionStepIdEnum> _$listStepDefinitionStepIdEnumSerializer =
    _$ListStepDefinitionStepIdEnumSerializer();

class _$ListStepDefinitionStepIdEnumSerializer implements PrimitiveSerializer<ListStepDefinitionStepIdEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'step1': 'step1', 'step2': 'step2'};
  static const Map<Object, String> _fromWire = const <Object, String>{'step1': 'step1', 'step2': 'step2'};

  @override
  final Iterable<Type> types = const <Type>[ListStepDefinitionStepIdEnum];
  @override
  final String wireName = 'ListStepDefinitionStepIdEnum';

  @override
  Object serialize(
    Serializers serializers,
    ListStepDefinitionStepIdEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ListStepDefinitionStepIdEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ListStepDefinitionStepIdEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ListStepDefinition extends ListStepDefinition {
  @override
  final ListStepDefinitionStepIdEnum stepId;
  @override
  final String screenId;
  @override
  final String routeId;
  @override
  final LocalizedText title;
  @override
  final BuiltSet<String>? filterIds;

  factory _$ListStepDefinition([void Function(ListStepDefinitionBuilder)? updates]) =>
      (ListStepDefinitionBuilder()..update(updates))._build();

  _$ListStepDefinition._({
    required this.stepId,
    required this.screenId,
    required this.routeId,
    required this.title,
    this.filterIds,
  }) : super._();
  @override
  ListStepDefinition rebuild(void Function(ListStepDefinitionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ListStepDefinitionBuilder toBuilder() => ListStepDefinitionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ListStepDefinition &&
        stepId == other.stepId &&
        screenId == other.screenId &&
        routeId == other.routeId &&
        title == other.title &&
        filterIds == other.filterIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, stepId.hashCode);
    _$hash = $jc(_$hash, screenId.hashCode);
    _$hash = $jc(_$hash, routeId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, filterIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ListStepDefinition')
          ..add('stepId', stepId)
          ..add('screenId', screenId)
          ..add('routeId', routeId)
          ..add('title', title)
          ..add('filterIds', filterIds))
        .toString();
  }
}

class ListStepDefinitionBuilder implements Builder<ListStepDefinition, ListStepDefinitionBuilder> {
  _$ListStepDefinition? _$v;

  ListStepDefinitionStepIdEnum? _stepId;
  ListStepDefinitionStepIdEnum? get stepId => _$this._stepId;
  set stepId(ListStepDefinitionStepIdEnum? stepId) => _$this._stepId = stepId;

  String? _screenId;
  String? get screenId => _$this._screenId;
  set screenId(String? screenId) => _$this._screenId = screenId;

  String? _routeId;
  String? get routeId => _$this._routeId;
  set routeId(String? routeId) => _$this._routeId = routeId;

  LocalizedTextBuilder? _title;
  LocalizedTextBuilder get title => _$this._title ??= LocalizedTextBuilder();
  set title(LocalizedTextBuilder? title) => _$this._title = title;

  SetBuilder<String>? _filterIds;
  SetBuilder<String> get filterIds => _$this._filterIds ??= SetBuilder<String>();
  set filterIds(SetBuilder<String>? filterIds) => _$this._filterIds = filterIds;

  ListStepDefinitionBuilder() {
    ListStepDefinition._defaults(this);
  }

  ListStepDefinitionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _stepId = $v.stepId;
      _screenId = $v.screenId;
      _routeId = $v.routeId;
      _title = $v.title.toBuilder();
      _filterIds = $v.filterIds?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ListStepDefinition other) {
    _$v = other as _$ListStepDefinition;
  }

  @override
  void update(void Function(ListStepDefinitionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ListStepDefinition build() => _build();

  _$ListStepDefinition _build() {
    _$ListStepDefinition _$result;
    try {
      _$result =
          _$v ??
          _$ListStepDefinition._(
            stepId: BuiltValueNullFieldError.checkNotNull(stepId, r'ListStepDefinition', 'stepId'),
            screenId: BuiltValueNullFieldError.checkNotNull(screenId, r'ListStepDefinition', 'screenId'),
            routeId: BuiltValueNullFieldError.checkNotNull(routeId, r'ListStepDefinition', 'routeId'),
            title: title.build(),
            filterIds: _filterIds?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'title';
        title.build();
        _$failedField = 'filterIds';
        _filterIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ListStepDefinition', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
