// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_reference.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ItemReference extends ItemReference {
  @override
  final String itemId;
  @override
  final String version;
  @override
  final String title;

  factory _$ItemReference([void Function(ItemReferenceBuilder)? updates]) =>
      (ItemReferenceBuilder()..update(updates))._build();

  _$ItemReference._({required this.itemId, required this.version, required this.title}) : super._();
  @override
  ItemReference rebuild(void Function(ItemReferenceBuilder) updates) => (toBuilder()..update(updates)).build();

  @override
  ItemReferenceBuilder toBuilder() => ItemReferenceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ItemReference && itemId == other.itemId && version == other.version && title == other.title;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, itemId.hashCode);
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ItemReference')
          ..add('itemId', itemId)
          ..add('version', version)
          ..add('title', title))
        .toString();
  }
}

class ItemReferenceBuilder implements Builder<ItemReference, ItemReferenceBuilder> {
  _$ItemReference? _$v;

  String? _itemId;
  String? get itemId => _$this._itemId;
  set itemId(String? itemId) => _$this._itemId = itemId;

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  ItemReferenceBuilder() {
    ItemReference._defaults(this);
  }

  ItemReferenceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _itemId = $v.itemId;
      _version = $v.version;
      _title = $v.title;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ItemReference other) {
    _$v = other as _$ItemReference;
  }

  @override
  void update(void Function(ItemReferenceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ItemReference build() => _build();

  _$ItemReference _build() {
    final _$result =
        _$v ??
        _$ItemReference._(
          itemId: BuiltValueNullFieldError.checkNotNull(itemId, r'ItemReference', 'itemId'),
          version: BuiltValueNullFieldError.checkNotNull(version, r'ItemReference', 'version'),
          title: BuiltValueNullFieldError.checkNotNull(title, r'ItemReference', 'title'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
