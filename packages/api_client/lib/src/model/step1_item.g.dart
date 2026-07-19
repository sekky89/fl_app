// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step1_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Step1Item extends Step1Item {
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

  factory _$Step1Item([void Function(Step1ItemBuilder)? updates]) => (Step1ItemBuilder()..update(updates))._build();

  _$Step1Item._({
    required this.itemId,
    required this.version,
    required this.title,
    this.subtitle,
    required this.status,
    required this.displayValues,
  }) : super._();
  @override
  Step1Item rebuild(void Function(Step1ItemBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  Step1ItemBuilder toBuilder() => Step1ItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Step1Item &&
        itemId == other.itemId &&
        version == other.version &&
        title == other.title &&
        subtitle == other.subtitle &&
        status == other.status &&
        displayValues == other.displayValues;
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
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Step1Item')
          ..add('itemId', itemId)
          ..add('version', version)
          ..add('title', title)
          ..add('subtitle', subtitle)
          ..add('status', status)
          ..add('displayValues', displayValues))
        .toString();
  }
}

class Step1ItemBuilder implements Builder<Step1Item, Step1ItemBuilder> {
  _$Step1Item? _$v;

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

  Step1ItemBuilder() {
    Step1Item._defaults(this);
  }

  Step1ItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _itemId = $v.itemId;
      _version = $v.version;
      _title = $v.title;
      _subtitle = $v.subtitle;
      _status = $v.status;
      _displayValues = $v.displayValues.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Step1Item other) {
    _$v = other as _$Step1Item;
  }

  @override
  void update(void Function(Step1ItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Step1Item build() => _build();

  _$Step1Item _build() {
    _$Step1Item _$result;
    try {
      _$result =
          _$v ??
          _$Step1Item._(
            itemId: BuiltValueNullFieldError.checkNotNull(itemId, r'Step1Item', 'itemId'),
            version: BuiltValueNullFieldError.checkNotNull(version, r'Step1Item', 'version'),
            title: BuiltValueNullFieldError.checkNotNull(title, r'Step1Item', 'title'),
            subtitle: subtitle,
            status: BuiltValueNullFieldError.checkNotNull(status, r'Step1Item', 'status'),
            displayValues: displayValues.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'displayValues';
        displayValues.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(r'Step1Item', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
