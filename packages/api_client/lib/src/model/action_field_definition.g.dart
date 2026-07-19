// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'action_field_definition.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ActionFieldDefinitionValueTypeEnum _$actionFieldDefinitionValueTypeEnum_string =
    const ActionFieldDefinitionValueTypeEnum._('string');
const ActionFieldDefinitionValueTypeEnum _$actionFieldDefinitionValueTypeEnum_integer =
    const ActionFieldDefinitionValueTypeEnum._('integer');
const ActionFieldDefinitionValueTypeEnum _$actionFieldDefinitionValueTypeEnum_decimal =
    const ActionFieldDefinitionValueTypeEnum._('decimal');
const ActionFieldDefinitionValueTypeEnum _$actionFieldDefinitionValueTypeEnum_boolean =
    const ActionFieldDefinitionValueTypeEnum._('boolean');
const ActionFieldDefinitionValueTypeEnum _$actionFieldDefinitionValueTypeEnum_date =
    const ActionFieldDefinitionValueTypeEnum._('date');
const ActionFieldDefinitionValueTypeEnum _$actionFieldDefinitionValueTypeEnum_dateTime =
    const ActionFieldDefinitionValueTypeEnum._('dateTime');

ActionFieldDefinitionValueTypeEnum _$actionFieldDefinitionValueTypeEnumValueOf(String name) {
  switch (name) {
    case 'string':
      return _$actionFieldDefinitionValueTypeEnum_string;
    case 'integer':
      return _$actionFieldDefinitionValueTypeEnum_integer;
    case 'decimal':
      return _$actionFieldDefinitionValueTypeEnum_decimal;
    case 'boolean':
      return _$actionFieldDefinitionValueTypeEnum_boolean;
    case 'date':
      return _$actionFieldDefinitionValueTypeEnum_date;
    case 'dateTime':
      return _$actionFieldDefinitionValueTypeEnum_dateTime;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ActionFieldDefinitionValueTypeEnum> _$actionFieldDefinitionValueTypeEnumValues =
    BuiltSet<ActionFieldDefinitionValueTypeEnum>(const <ActionFieldDefinitionValueTypeEnum>[
      _$actionFieldDefinitionValueTypeEnum_string,
      _$actionFieldDefinitionValueTypeEnum_integer,
      _$actionFieldDefinitionValueTypeEnum_decimal,
      _$actionFieldDefinitionValueTypeEnum_boolean,
      _$actionFieldDefinitionValueTypeEnum_date,
      _$actionFieldDefinitionValueTypeEnum_dateTime,
    ]);

Serializer<ActionFieldDefinitionValueTypeEnum> _$actionFieldDefinitionValueTypeEnumSerializer =
    _$ActionFieldDefinitionValueTypeEnumSerializer();

class _$ActionFieldDefinitionValueTypeEnumSerializer
    implements PrimitiveSerializer<ActionFieldDefinitionValueTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'string': 'string',
    'integer': 'integer',
    'decimal': 'decimal',
    'boolean': 'boolean',
    'date': 'date',
    'dateTime': 'date_time',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'string': 'string',
    'integer': 'integer',
    'decimal': 'decimal',
    'boolean': 'boolean',
    'date': 'date',
    'date_time': 'dateTime',
  };

  @override
  final Iterable<Type> types = const <Type>[ActionFieldDefinitionValueTypeEnum];
  @override
  final String wireName = 'ActionFieldDefinitionValueTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    ActionFieldDefinitionValueTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ActionFieldDefinitionValueTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ActionFieldDefinitionValueTypeEnum.valueOf(_fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ActionFieldDefinition extends ActionFieldDefinition {
  @override
  final String fieldId;
  @override
  final LocalizedText label;
  @override
  final ActionFieldDefinitionValueTypeEnum valueType;
  @override
  final bool required_;
  @override
  final int? maxLength;
  @override
  final num? minimum;
  @override
  final num? maximum;

  factory _$ActionFieldDefinition([void Function(ActionFieldDefinitionBuilder)? updates]) =>
      (ActionFieldDefinitionBuilder()..update(updates))._build();

  _$ActionFieldDefinition._({
    required this.fieldId,
    required this.label,
    required this.valueType,
    required this.required_,
    this.maxLength,
    this.minimum,
    this.maximum,
  }) : super._();
  @override
  ActionFieldDefinition rebuild(void Function(ActionFieldDefinitionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActionFieldDefinitionBuilder toBuilder() => ActionFieldDefinitionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActionFieldDefinition &&
        fieldId == other.fieldId &&
        label == other.label &&
        valueType == other.valueType &&
        required_ == other.required_ &&
        maxLength == other.maxLength &&
        minimum == other.minimum &&
        maximum == other.maximum;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, fieldId.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, valueType.hashCode);
    _$hash = $jc(_$hash, required_.hashCode);
    _$hash = $jc(_$hash, maxLength.hashCode);
    _$hash = $jc(_$hash, minimum.hashCode);
    _$hash = $jc(_$hash, maximum.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActionFieldDefinition')
          ..add('fieldId', fieldId)
          ..add('label', label)
          ..add('valueType', valueType)
          ..add('required_', required_)
          ..add('maxLength', maxLength)
          ..add('minimum', minimum)
          ..add('maximum', maximum))
        .toString();
  }
}

class ActionFieldDefinitionBuilder implements Builder<ActionFieldDefinition, ActionFieldDefinitionBuilder> {
  _$ActionFieldDefinition? _$v;

  String? _fieldId;
  String? get fieldId => _$this._fieldId;
  set fieldId(String? fieldId) => _$this._fieldId = fieldId;

  LocalizedTextBuilder? _label;
  LocalizedTextBuilder get label => _$this._label ??= LocalizedTextBuilder();
  set label(LocalizedTextBuilder? label) => _$this._label = label;

  ActionFieldDefinitionValueTypeEnum? _valueType;
  ActionFieldDefinitionValueTypeEnum? get valueType => _$this._valueType;
  set valueType(ActionFieldDefinitionValueTypeEnum? valueType) => _$this._valueType = valueType;

  bool? _required_;
  bool? get required_ => _$this._required_;
  set required_(bool? required_) => _$this._required_ = required_;

  int? _maxLength;
  int? get maxLength => _$this._maxLength;
  set maxLength(int? maxLength) => _$this._maxLength = maxLength;

  num? _minimum;
  num? get minimum => _$this._minimum;
  set minimum(num? minimum) => _$this._minimum = minimum;

  num? _maximum;
  num? get maximum => _$this._maximum;
  set maximum(num? maximum) => _$this._maximum = maximum;

  ActionFieldDefinitionBuilder() {
    ActionFieldDefinition._defaults(this);
  }

  ActionFieldDefinitionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _fieldId = $v.fieldId;
      _label = $v.label.toBuilder();
      _valueType = $v.valueType;
      _required_ = $v.required_;
      _maxLength = $v.maxLength;
      _minimum = $v.minimum;
      _maximum = $v.maximum;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActionFieldDefinition other) {
    _$v = other as _$ActionFieldDefinition;
  }

  @override
  void update(void Function(ActionFieldDefinitionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActionFieldDefinition build() => _build();

  _$ActionFieldDefinition _build() {
    _$ActionFieldDefinition _$result;
    try {
      _$result =
          _$v ??
          _$ActionFieldDefinition._(
            fieldId: BuiltValueNullFieldError.checkNotNull(fieldId, r'ActionFieldDefinition', 'fieldId'),
            label: label.build(),
            valueType: BuiltValueNullFieldError.checkNotNull(valueType, r'ActionFieldDefinition', 'valueType'),
            required_: BuiltValueNullFieldError.checkNotNull(required_, r'ActionFieldDefinition', 'required_'),
            maxLength: maxLength,
            minimum: minimum,
            maximum: maximum,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'label';
        label.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'ActionFieldDefinition', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
