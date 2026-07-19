// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step2_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Step2Item extends Step2Item {
  @override
  final String itemId;
  @override
  final String version;
  @override
  final String title;
  @override
  final String? subtitle;
  @override
  final String status;
  @override
  final BuiltList<DisplayValue> displayValues;
  @override
  final BuiltSet<String> availableActionIds;

  factory _$Step2Item([void Function(Step2ItemBuilder)? updates]) => (Step2ItemBuilder()..update(updates))._build();

  _$Step2Item._({
    required this.itemId,
    required this.version,
    required this.title,
    this.subtitle,
    required this.status,
    required this.displayValues,
    required this.availableActionIds,
  }) : super._();
  @override
  Step2Item rebuild(void Function(Step2ItemBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  Step2ItemBuilder toBuilder() => Step2ItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Step2Item &&
        itemId == other.itemId &&
        version == other.version &&
        title == other.title &&
        subtitle == other.subtitle &&
        status == other.status &&
        displayValues == other.displayValues &&
        availableActionIds == other.availableActionIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, itemId.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, subtitle.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, displayValues.hashCode);
    _$hash = $jc(_$hash, availableActionIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Step2Item')
          ..add('itemId', itemId)
          ..add('version', version)
          ..add('title', title)
          ..add('subtitle', subtitle)
          ..add('status', status)
          ..add('displayValues', displayValues)
          ..add('availableActionIds', availableActionIds))
        .toString();
  }
}

class Step2ItemBuilder implements Builder<Step2Item, Step2ItemBuilder> {
  _$Step2Item? _$v;

  String? _itemId;
  String? get itemId => _$this._itemId;
  set itemId(String? itemId) => _$this._itemId = itemId;

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _subtitle;
  String? get subtitle => _$this._subtitle;
  set subtitle(String? subtitle) => _$this._subtitle = subtitle;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  ListBuilder<DisplayValue>? _displayValues;
  ListBuilder<DisplayValue> get displayValues => _$this._displayValues ??= ListBuilder<DisplayValue>();
  set displayValues(ListBuilder<DisplayValue>? displayValues) => _$this._displayValues = displayValues;

  SetBuilder<String>? _availableActionIds;
  SetBuilder<String> get availableActionIds => _$this._availableActionIds ??= SetBuilder<String>();
  set availableActionIds(SetBuilder<String>? availableActionIds) => _$this._availableActionIds = availableActionIds;

  Step2ItemBuilder() {
    Step2Item._defaults(this);
  }

  Step2ItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _itemId = $v.itemId;
      _version = $v.version;
      _title = $v.title;
      _subtitle = $v.subtitle;
      _status = $v.status;
      _displayValues = $v.displayValues.toBuilder();
      _availableActionIds = $v.availableActionIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Step2Item other) {
    _$v = other as _$Step2Item;
  }

  @override
  void update(void Function(Step2ItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Step2Item build() => _build();

  _$Step2Item _build() {
    _$Step2Item _$result;
    try {
      _$result =
          _$v ??
          _$Step2Item._(
            itemId: BuiltValueNullFieldError.checkNotNull(itemId, r'Step2Item', 'itemId'),
            version: BuiltValueNullFieldError.checkNotNull(version, r'Step2Item', 'version'),
            title: BuiltValueNullFieldError.checkNotNull(title, r'Step2Item', 'title'),
            subtitle: subtitle,
            status: BuiltValueNullFieldError.checkNotNull(status, r'Step2Item', 'status'),
            displayValues: displayValues.build(),
            availableActionIds: availableActionIds.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'displayValues';
        displayValues.build();
        _$failedField = 'availableActionIds';
        availableActionIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Step2Item', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
